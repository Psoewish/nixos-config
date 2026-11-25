{
  den.aspects.docker = {
    nixos = {
      virtualisation = {
        docker = {
          enable = true;
          daemon.settings = {
            "log-driver" = "local";
          };
        };
        containers.containersConf.settings = {
          network.dns_bind_port = 5335;
          containers.default_sysctls = ["net.ipv4.ip_local_port_range=1024 65535"];
        };
      };
    };
  };
}
