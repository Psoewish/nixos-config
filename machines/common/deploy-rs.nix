{
  den.aspects.common.deploy-rs.nixos = {inputs', ...}: {
    environment.systemPackages = [inputs'.deploy-rs.packages.deploy-rs];
  };
}
