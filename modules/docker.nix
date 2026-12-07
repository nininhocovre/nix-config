{
  flake.modules.nixos.docker = {
    virtualisation = {
      docker = {
        enable = true;
        storageDriver = "btrfs";
        daemon.settings = {
          log-driver = "json-file";
          log-opts = {
            max-size = "10m";
            max-file = "5";
          };
        };
      };
      oci-containers = {
        backend = "docker";

        containers = {
          arcane = {
            image = "ghcr.io/getarcaneapp/manager:latest";
            ports = [ "3552:3552" ];
            volumes = [
              "/var/run/docker.sock:/var/run/docker.sock"
              "/home/nininho/docker/arcane:/app/data"
              "/home/nininho/docker/projects:/home/nininho/docker/projects"
              "/home/nininho/docker/builds:/builds"
            ];
            environment = {
              ARCANE_APP_URL = "http://localhost:3552";
              PUID = "1000";
              PGID = "100";
              ARCANE_PROJECTS_DIRECTORY = "/home/nininho/docker/projects";
              ARCANE_ENCRYPTION_KEY = "4790d75b02e050759d3a803f6826a5716a10b6bb1c320b2a54c8d8f5e1ca7d86";
              ARCANE_LOG_LEVEL = "info";
              ARCANE_LOG_JSON = "false";
              ARCANE_OIDC_ENABLED = "false";
              ARCANE_DATABASE_URL = "file:data/arcane.db?_pragma=journal_mode(WAL)&_pragma=busy_timeout(2500)&_txlock=immediate";
            };
            extraOptions = [
              # "--restart=unless-stopped"
              "--net=compose-network"
            ];
            pull = "always";
          };
        };
      };
    };

    networking.firewall.allowedTCPPorts = [ ];
  };
}
