{
  description = "JUCE Plugin Development Template for NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        name = "juce-dev";

        packages = with pkgs; [
          juce
          cmake
          pkg-config
          gcc
          clang
          clang-tools
          gnumake
          ninja

          # System dependencies required by JUCE on Linux
          alsa-lib
          alsa-plugins
          freetype
          curl
          libglvnd
          webkitgtk_4_1
          ladspa-sdk
          libxkbcommon
          libxtst
          sqlite
          fontconfig
          libGL
          libx11
          libxcursor
          libxext
          libxinerama
          libxrandr
          dejavu_fonts

          # CLion IDE
          jetbrains.clion
          gdb
          libsecret
        ];

        shellHook = ''
          export CC=${pkgs.gcc}/bin/gcc
          export CXX=${pkgs.gcc}/bin/g++
          export LD_LIBRARY_PATH="${pkgs.libx11}/lib:${pkgs.libxext}/lib:${pkgs.libxcursor}/lib:${pkgs.libxinerama}/lib:${pkgs.libxrandr}/lib:$LD_LIBRARY_PATH"

          # Font configuration - direct path for JUCE, bypasses fontconfig issues on NixOS
          export JUCE_FONT_PATH="${pkgs.dejavu_fonts}/share/fonts/truetype"

          echo "JUCE Plugin Development Environment"
          echo "===================================="
          echo "JUCE version: $(juceaide version 2>/dev/null || echo 'available')"
          echo "CMake version: $(cmake --version | head -1)"
          echo "C++ compiler: $(g++ --version | head -1)"
          echo ""
          export PROJECT_ROOT="$PWD"

          echo "Launch CLion:"
          echo "  clion \"$PROJECT_ROOT\" &"
          echo ""
          echo "Quick start (Ninja - recommended):"
          echo "  cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Debug"
          echo "  cmake --build build"
          echo ""
          echo "Quick start (Make):"
          echo "  cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug"
          echo "  cmake --build build"
          echo ""
          echo "Run standalone plugin:"
          echo "  ./build/JucePluginTemplate_artefacts/Debug/Standalone/JucePluginTemplate"
          echo ""
        '';
      };
    };
}


