#pragma once

#if defined(__MINGW32__) && defined(__GNUC__) && __GNUC__ < 9

    #ifndef NOMINMAX
        #define NOMINMAX
    #endif

    #include "ghc/filesystem.hpp"

    namespace fs = ghc::filesystem;

#else

    #include <filesystem>
    #include <fstream>

    namespace fs
    {
        using namespace std::filesystem;
        using ifstream = std::ifstream;
        using ofstream = std::ofstream;
    }

#endif