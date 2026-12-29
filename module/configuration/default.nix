{ pkgs, ... }: {
  imports = [
    ./agenix.nix
    ./bootloader.nix
    ./dconf.nix
    ./direnv.nix
    ./dynamiclinking.nix
    ./experimental.nix
    ./firewall.nix
    ./fish.nix
    ./fonts.nix
    ./kernel.nix
    ./keymap.nix
    ./nitrokey.nix
    ./overlays.nix
    ./pamsshd.nix
    ./rtkit.nix
    ./ssh.nix
    ./stateversion.nix
    ./timezone.nix
    ./tor.nix
    ./trezord.nix
    ./unfree.nix
    ./user.nix
    ./vim.nix
    ./zoxide.nix
  ];
}
