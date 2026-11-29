{ config, lib, ... }:
{
  services.hydra-builder = {
    enable = true;

    # Address of the queue-runner gRPC endpoint on the Hydra Master node
    queueRunnerAddr = "https://queue-runner.hydra.xinux.uz";

    # Authentication token (if using sops-nix)
    # you can generate token via openssl rand -hex 32
    # do not forget give token to admin
    authorizationFile = "/home/bahrom/.config/xinux-cache-builder.txt";

    settings = {
      # Supported target architectures
      systems = [ "x86_64-linux" ];

      # Supported system features (e.g., kvm for VM tests, big-parallel for heavy builds)
      supportedFeatures = [
        "nixos-test"
        "benchmark"
        "big-parallel"
        "kvm"
      ];

      # Maximum number of concurrent builds on this PC.
      # Only respected when `machineFreeFn = "DynamicWithMaxJobLimit"` is set on the Master node.
      maxJobs = 2;

      # Number of CPU cores allocated per single build (NIX_BUILD_CORES).
      # Recommendation: maxJobs * buildCores <= total CPU threads.
      buildCores = 4;

      # Relative speed factor (1 is baseline; higher values give this machine higher priority)
      speedFactor = 1;
    };
  };

  # Prevent hydra-builder from starting automatically on boot (start it manually when needed)
  systemd.services.hydra-builder = {
    wantedBy = lib.mkForce [ ];
  };
}
