#include <iostream>
#include <string>
#include "cocostudio/FlatBuffersSerialize.h"

// Compile saved CSD files to a separate staging directory with Cocos 3.10.
int main() {
    auto serializer = cocostudio::FlatBuffersSerialize::getInstance();
    std::string input, output;
    unsigned count = 0;
    while (std::getline(std::cin,input) && std::getline(std::cin,output)) {
        const auto error = serializer->serializeFlatBuffersWithXMLFile(input,output);
        if (!error.empty()) {
            std::cerr << input << ": " << error << std::endl;
            return 1;
        }
        ++count;
    }
    std::cout << "Compiled " << count << " scene(s) with Cocos2d-x 3.10." << std::endl;
    return count ? 0 : 1;
}
