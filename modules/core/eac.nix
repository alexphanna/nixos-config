{ lib, pkgs, username, inputs, ... }:

let
  easyanticheat-eos = pkgs.stdenv.mkDerivation {
    pname = "easyanticheat-eos";
    version = "2.0";

    src = pkgs.fetchurl {
      url = "https://modules-cdn.eac-prod.on.epicgames.com/service/linux_x64/easyanticheat_eos_setup";
      sha256 = "032qskl1ngkhhcy8a9pdb7c523riajp1n157v1z1k24v315idjpp";
    };

    dontUnpack = true;

    nativeBuildInputs = [ pkgs.autoPatchelfHook ];
    buildInputs = [
      pkgs.systemdLibs
      pkgs.stdenv.cc.cc.lib
    ];

    installPhase = ''
      runHook preInstall
      install -Dm755 "$src" "$out/bin/easyanticheat_eos"
      ln -s easyanticheat_eos "$out/bin/easyanticheat_eos_setup"
      runHook postInstall
    '';
  };
in
{
  imports = [
    inputs.eacnix.nixosModules.default
  ];

  eacnix = {
    enable = true;
    vendor = "bazzite";
    nvidia.enable = true;

    boot = {
      install = true;
      addToBootOrder = true;
    };
  };

  # Epic's live EAC v2 check requires sysctl.kernel.kexec_load_disabled=1 on /proc/cmdline,
  # whereas upstream eacnix only sets it via post-boot sysctl.
  specialisation.eac.configuration = {
    boot.kernelParams = [
      "sysctl.kernel.kexec_load_disabled=1"
    ];
  };

  environment.systemPackages = [
    easyanticheat-eos
    pkgs.sbctl
  ];

  systemd.sockets.easyanticheat_eos = {
    description = "Easy Anti-Cheat (Epic Online Services) - starts the anti-cheat service when a protected game launches";
    documentation = [ "https://easy.ac" ];
    wantedBy = [ "sockets.target" ];
    socketConfig = {
      ListenSequentialPacket = "@easyanticheat_eos";
    };
  };

  systemd.services.easyanticheat_eos = {
    description = "Easy Anti-Cheat (Epic Online Services)";
    documentation = [ "https://easy.ac" ];
    requires = [ "easyanticheat_eos.socket" ];
    unitConfig = {
      StartLimitIntervalSec = 10;
      StartLimitBurst = 20;
    };
    environment.EAC_MODE_SERVICE = "1";
    serviceConfig = {
      ExecStart = "${easyanticheat-eos}/bin/easyanticheat_eos";
      Type = "notify";
      NotifyAccess = "main";
      NonBlocking = true;
      TimeoutStartSec = 10;
    };
  };

  system.activationScripts.easyanticheat-eos-auth = {
    deps = [ "users" ];
    text = ''
      install -d -m 0755 /var/lib/easyanticheat_eos /var/lib/easyanticheat_eos/authorizedusers
      uid="$(${pkgs.coreutils}/bin/id -u ${lib.escapeShellArg username})"
      : > "/var/lib/easyanticheat_eos/authorizedusers/$uid"
      chmod 0644 "/var/lib/easyanticheat_eos/authorizedusers/$uid"
    '';
  };

  nixpkgs.config.nvidia.acceptLicense = true;
}