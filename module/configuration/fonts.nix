{ pkgs, ... }: {
  fonts = {
    packages = with pkgs; [
      dejavu_fonts
      nerd-fonts.fira-code
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      unifont
      unifont_upper
    ];

    fontconfig.defaultFonts = {
      sansSerif = [
        "DejaVu Sans"
        "Noto Sans"
        "FiraCode Nerd Font"
      ];
      serif = [
        "DejaVu Serif"
        "Noto Serif"
        "FiraCode Nerd Font"
      ];
      monospace = [
        "DejaVu Sans Mono"
        "FiraCode Nerd Font Mono"
        "Noto Sans Mono"
      ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
