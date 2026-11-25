{den, ...}: {
  den.hosts.mononoke = {
    system = "x86_64-linux";
    role = "server";

    theme = "soft-server";
    users.psoewish = {};

    kernel = {
      package = "linuxPackages";
      modules = ["kvm-intel"];
    };
    networking.address = "192.168.1.50";
    includes = [den.aspects.common._];
  };

  den.aspects.mononoke.includes = with den.aspects; [
    dev.git
    dev.editors.helix
    shell.fish
    docker
  ];
}
