{
  den.aspects.nausicaa.nixos = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [pipeweaver headsetcontrol];
    # systemd.user = {
    #   timers."output-switch" = {
    #     wantedBy = ["timers.target"];
    #     timerConfig = {
    #       OnBootSec = "2s";
    #       OnUnitActiveSec = "2s";
    #       AccuracySec = "1s";
    #     };
    #   };
    #   services."output-switch".script = ''
    #     state_file="$HOME/.local/state/output-switch-state"
    #     current_state=$(${pkgs.headsetcontrol}/bin/headsetcontrol --connected) || exit 1
    #     mkdir -p "$(dirname "$state_file")"

    #     if [[ "$current_state" == "$(cat "$state_file" 2>/dev/null)" ]]; then
    #       exit 0
    #     fi

    #     if [[ "$current_state" == "true" ]]; then
    #       ${pkgs.pipeweaver}/bin/pipeweaver-client node edit Monitor set-target-mute-state muted
    #     else
    #       ${pkgs.pipeweaver}/bin/pipeweaver-client node edit Monitor set-target-mute-state unmuted
    #     fi

    #     echo "$current_state" > "$state_file"
    #   '';
    # };
    security.rtkit.enable = true;
    services = {
      pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        extraConfig.pipewire = {
          low-latency.context.properties = {
            default.clock = {
              rate = 48000;
              allowed-rates = [48000];
              quantum = 800;
              min-quantum = 512;
              max-quantum = 1024;
            };
          };
        };
        wireplumber = {
          enable = true;
          extraConfig."disable-suspend"."monitor.alsa.rules" = [
            {
              matches = [
                {node.name = "~alsa_input.*";}
                {node.name = "~alsa_output.*";}
              ];
              actions.update-props = {
                session.suspend-timeout-seconds = 0;
                node.always-process = true;
                dither.method = "wannamaker3";
                dither.noise = 1;
              };
            }
          ];
        };
      };
    };
  };
}
