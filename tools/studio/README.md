# Editing a scene in IAQ

Open **IAQ310.ccs** in Cocos Studio 3.10. Start with **dialog/GameScene.csd** for the board layout. Keep the original widget names, types and parent paths. The C++ code looks up named children such as `top_bar/TargetNodeBox`. Code can override positions or graphics after loading a scene.

The Studio project has 259 editable CSD files, 3,097 nodes and 20,993 keyframes. These were recovered from the supplied compiled files. Original Studio GUIDs and timeline highlight colors were absent from the binary data and have been regenerated. The original runtime files are under **Resources**. Keep them separate from the editable files and Studio preview textures in **cocosstudio**.

## Publish one change

1. Save the edited scene in Studio. Use **Publish Project** with **csb File (Binary)** and the supplied **studio-publish/** destination. Alternatively, compile the saved file with the included command below. Both routes stage new files outside Resources.
2. Check the staged file, apply it, then rebuild the game. Run these commands at the IAQ project root with Python 3.9 or newer.

```bat
python tools\studio\publish.py dialog/GameScene.csd
python tools\studio\import_scene.py dialog/GameScene.csb
python tools\studio\import_scene.py dialog/GameScene.csb --apply
```

Skip the first command when Studio has already published the CSB. The optional command-line publisher uses the installed Cocos2d-x 3.10 serializer and the Visual C++ 2015 toolchain. It expects **C:\Cocos\Cocos2d-x\cocos2d-x-3.10**. Set `COCOS310_ROOT` if you installed the engine elsewhere. The serializer needs the full SDK with **prebuilt/win32**. Use a short ASCII-only path for the legacy tools.

The importer checks existing node names, hierarchy, classes, animation names and referenced resources. It only updates the selected CSB when given `--apply`. Each replacement saves the prior file under **studio-backups** with a timestamp. To undo an import, restore that file to the same relative path in **Resources** and rebuild. For a new image, add it to the matching path in both the editor and runtime folders first. Import edited nested nodes separately.

The game's WebP atlases have lossless PNG preview copies for Studio, with the same atlas keys. Keep the runtime WebP atlases intact. Two optional files, **pets/puzzle/puzzle_0.csd** and **pets/puzzle/puzzle_1.csd**, reference seventeen missing keys in the supplied **pets/img_puzzle.plist**. The importer skips these two by design. Their supplied CSBs are preserved.

## Check the original conversion

Run these checks before making changes. They compare the shipped components only. The second command compiles all saved CSDs in a separate staging folder. The last command compares the decoded binary data including node properties, timelines, atlas references and animation names. Floating-point tolerance is 0.00001.

```bat
python tools\studio\audit.py
python tools\studio\publish.py --output studio-roundtrip
python tools\studio\audit.py --roundtrip studio-roundtrip
```

## Regenerate a clean project from supplied CSBs

The conversion utility uses **schema.json**, a field map from the Cocos2d-x 3.10 CSParseBinary_generated.h schema. Run from the project root. Only use a fresh destination. The conversion builds PNG preview copies from the supplied atlas textures and preserves the original source files.

```bat
mkdir studio-tools-build
pushd studio-tools-build
call ..\tools\studio\build-atlas.cmd
popd
python tools\studio\recover.py --atlas studio-tools-build\atlas.exe --output studio-recovered
```

Review the recovered project before moving any changes into your edited project. A full C++ rebuild is separate from Studio publication. The Studio simulator alone does not test game behavior.
