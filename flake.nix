{
  description = "A very basic flake";

  inputs = { nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable"; };

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      packages.${system}.default = pkgs.stdenv.mkDerivation (finalAttrs: {
	name = "tari-suite";
	version = "5.0.0-rc.0";

	src = pkgs.fetchzip {
	  url = "https://github.com/tari-project/tari/releases/download/v5.0.0-rc.0/tari_suite-5.0.0-rc.0-mainnet-1ac62e1-linux-x86_64.zip";
	  hash = "sha256-IlvnnBO3KD8cAEbQVB0HVsrR3BbVvWrfdVuKYb0sPO8=";
	  stripRoot = false;
	};

	nativeBuildInputs = with pkgs; [
	  autoPatchelfHook
	];

	buildInputs = with pkgs; [
	  stdenv.cc.cc.lib
	  stdenv.cc
	  udev
	  stdenv.cc.libc
	  libgcc
	];

	installPhase = ''
	  mkdir -p $out/bin
	  cp $src/{minotari_console_wallet,minotari_merge_mining_proxy,minotari_miner,minotari_node,minotari_node-metrics} $out/bin
	'';
      });
    };
}
