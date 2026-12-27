package com.iceadventurequest.game;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.BufferedInputStream;
import java.security.DigestInputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Properties;

/** Check the external archive against the small manifest in the signed APK. */
final class GameExpansion {
    private GameExpansion() {}

    private static String verify(File file, InputStream info) throws IOException {
        Properties expected = new Properties();
        expected.load(info);
        if (!file.isFile() || !file.getName().equals(expected.getProperty("name")) ||
                !Long.toString(file.length()).equals(expected.getProperty("size"))) {
            throw new IOException("Missing or mismatched expansion file");
        }
        MessageDigest hash = sha256();
        try (InputStream input = new FileInputStream(file)) {
            byte[] buffer = new byte[256 * 1024];
            int count;
            while ((count = input.read(buffer)) != -1) hash.update(buffer, 0, count);
        }
        String actual = hex(hash);
        if (!actual.equals(expected.getProperty("sha256"))) {
            throw new IOException("Expansion checksum mismatch");
        }
        return actual;
    }

    private static MessageDigest sha256() throws IOException {
        try {
            return MessageDigest.getInstance("SHA-256");
        } catch (NoSuchAlgorithmException e) {
            throw new IOException(e);
        }
    }

    private static String hex(MessageDigest hash) {
        StringBuilder actual = new StringBuilder(64);
        for (byte b : hash.digest()) {
            actual.append(Character.forDigit((b & 255) >>> 4, 16));
            actual.append(Character.forDigit(b & 15, 16));
        }
        return actual.toString();
    }

    // Cocos 3.10 reads APK assets or real files. Build one private resource
    // tree per signed OBB. Do not expose an interrupted or changed expansion.
    static synchronized File prepare(File file, InputStream info, File root) throws IOException {
        String digest = verify(file, info);
        File ready = new File(root, "data-" + digest);
        if (isReady(ready)) return ready;
        File pending = new File(root, "building");
        remove(pending);
        if (pending.exists()) throw new IOException("Cannot clear unfinished expansion");
        ensureDirectory(pending);
        try {
            unpack(file, pending, digest);
            if (!isReady(pending)) throw new IOException("Required game files are missing");
            if (ready.exists()) remove(ready);
            if (!pending.renameTo(ready)) throw new IOException("Cannot publish expansion");
        } finally {
            remove(pending);
        }
        // Only delete older expansions in the app's dedicated private directory.
        File[] old = root.listFiles();
        if (old != null) {
            for (File item : old) {
                if (!item.equals(ready) && item.getName().matches("data-[a-f0-9]{64}")) remove(item);
            }
        }
        return ready;
    }

    private static void unpack(File archive, File out, String expected) throws IOException {
        String prefix = out.getCanonicalPath() + File.separator;
        byte[] buffer = new byte[65536];
        long remaining = archive.length();
        MessageDigest digest = sha256();
        try (FileInputStream input = new FileInputStream(archive);
             DigestInputStream read = new DigestInputStream(new BufferedInputStream(input), digest);
             ZipInputStream zip = new ZipInputStream(read)) {
            for (ZipEntry entry; (entry = zip.getNextEntry()) != null; zip.closeEntry()) {
                String name = entry.getName();
                if (name.startsWith("/") || name.contains("\\") || name.contains("../")
                        || name.contains(":") || name.equals("..") || name.endsWith("/..")) {
                    throw new IOException("Invalid expansion path");
                }
                File target = new File(out, name);
                if (!target.getCanonicalPath().startsWith(prefix)) {
                    throw new IOException("Path outside expansion directory");
                }
                if (entry.isDirectory()) {
                    ensureDirectory(target);
                    continue;
                }
                if (entry.getMethod() != ZipEntry.STORED || entry.getSize() > remaining) {
                    throw new IOException("Unexpected expansion format");
                }
                ensureDirectory(target.getParentFile());
                if (!target.createNewFile()) throw new IOException("Duplicate expansion file");
                try (FileOutputStream output = new FileOutputStream(target)) {
                    for (int n; (n = zip.read(buffer)) != -1;) {
                        remaining -= n;
                        if (remaining < 0) throw new IOException("Expansion exceeds signed size");
                        output.write(buffer, 0, n);
                    }
                }
            }
            // Include the remainder of the ZIP central directory in the second checksum.
            while (read.read(buffer) != -1) { }
        }
        if (!expected.equals(hex(digest))) throw new IOException("Expansion changed during installation");
    }

    private static boolean isReady(File dir) {
        return new File(dir, "original-index.txt").isFile()
                && new File(dir, "dialog/SplashScene.csb").isFile()
                && new File(dir, "dialog/GameScene.csb").isFile();
    }

    private static void ensureDirectory(File dir) throws IOException {
        if (!dir.isDirectory() && !dir.mkdirs() && !dir.isDirectory()) {
            throw new IOException("Cannot create private game directory");
        }
    }

    private static void remove(File path) {
        File[] children = path.listFiles();
        if (children != null) for (File child : children) remove(child);
        if (path.exists()) path.delete();
    }
}
