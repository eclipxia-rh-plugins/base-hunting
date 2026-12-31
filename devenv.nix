{ pkgs, lib, ... }:
let
  jdkDir = pkgs.linkFarm "jdks" {
    "java/21" = pkgs.jdk21.home;
    "java/25" = pkgs.jdk25.home;
  };
  # Native libraries the Minecraft dev client (runClient) loads at runtime.
  clientLibs = with pkgs; [
    libGL vulkan-loader glfw openal libpulseaudio pipewire udev flite
    wayland libxkbcommon
    libx11 libxcursor libxext libxi libxrandr libxxf86vm
  ];
in
{
  packages = [  ];

  languages.java = {
    enable = true;
    jdk.package = pkgs.jdk25; # runs Gradle
  };

  env = {
    # Gradle toolchains auto-detect JDKs under $SDKMAN_CANDIDATES_DIR/java.
    SDKMAN_CANDIDATES_DIR = "${jdkDir}";
    LD_LIBRARY_PATH = lib.makeLibraryPath clientLibs;
  };
}
