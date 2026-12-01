{den, ...}: {
  den.hosts.nausicaa = {
    system = "x86_64-linux";
    role = "workstation";
    users.psoewish = {};
    kernel = {
      package = "linuxPackages_zen";
      modules = ["kvm-amd"];
    };
    networking.address = "192.168.1.16";
    includes = [den.aspects.common._];
  };

  den.aspects.nausicaa.includes = with den.aspects; [
    browsers._
    dev.git
    dev.editors._
    gaming._
    input-devices._
    luciole
    media._
    noctalia
    noctalia-greeter
    shell.fish
    umbriel
    discord
    kitty
    theme
  ];
}
