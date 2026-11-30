set default-list

switch target="nausicaa":
    @deploy .#{{ target }}

clean:
    @nix-collect-garbage
