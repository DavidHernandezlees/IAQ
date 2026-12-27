// Lossless Studio-side PNG copies of the supplied WebP texture atlases.
// The game continues to use its original runtime textures and atlas metadata.
#include <string>
#include <vector>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <cstring>
#include <iterator>
#include "decode.h"
#include "png.h"

static void save(const std::string &file, const unsigned char *data, int w, int h) {
    png_image img;
    memset(&img, 0, sizeof(img));
    img.version = PNG_IMAGE_VERSION;
    img.width = w;
    img.height = h;
    img.format = PNG_FORMAT_RGBA;
    if (!png_image_write_to_file(&img, file.c_str(), 0, data, 0, nullptr))
        throw std::runtime_error(file + ": " + img.message);
}

int main(int argc,char** argv) {
    try {
        if (argc!=3) throw std::runtime_error("Specify atlas.webp and output.png");
        std::ifstream source(argv[1], std::ios::binary);
        std::vector<unsigned char> data((std::istreambuf_iterator<char>(source)), {});
        int w=0,h=0;
        if (!WebPGetInfo(data.data(), data.size(), &w, &h) || w<1 || h<1 || w>8192 || h>8192)
            throw std::runtime_error("Invalid WebP dimensions");
        std::vector<unsigned char> pixels(4*w*h);
        if (!WebPDecodeRGBAInto(data.data(), data.size(), pixels.data(), pixels.size(), 4*w))
            throw std::runtime_error("WebP decode failed");
        save(argv[2], pixels.data(), w, h);
        int x,y,fw,fh,rot,sw,sh,dx,dy;
        std::string file;
        while (std::cin>>x>>y>>fw>>fh>>rot>>sw>>sh>>dx>>dy) {
            std::getline(std::cin, file);
            file=file.substr(1);
            if (x<0 || y<0 || fw<1 || fh<1 || sw<1 || sh<1 || sw>8192 || sh>8192 ||
                x+(rot?fh:fw)>w || y+(rot?fw:fh)>h || dx<0 || dy<0 ||
                dx+fw>sw || dy+fh>sh) throw std::runtime_error("Bad frame: "+file);
            std::vector<unsigned char> frame(4*sw*sh, 0);
            for (int j=0;j<fh;++j)
                for (int i=0;i<fw;++i) {
                    int sx=x+(rot?fh-1-j:i), sy=y+(rot?i:j);
                    memcpy(&frame[4*((j+dy)*sw+i+dx)], &pixels[4*(sy*w+sx)], 4);
                }
            save(file,frame.data(),sw,sh);
        }
        return 0;
    } catch(const std::exception &e) {
        std::cerr<<e.what()<<"\n";
        return 1;
    }
}
