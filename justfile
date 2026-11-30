set default-list

switch target="nausicaa":
    @if [ "{{ target }}" = "all" ]; then \
        deploy .; \
    else \
        deploy .#{{ target }}; \
    fi

update target="nausicaa":
    @nix flake update --commit-lock-file
    @just switch {{ target }}

clean:
    @nix-collect-garbage
