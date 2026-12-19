{pkgs, inputs, ...}:

{

  services = {
    
    murmur = { enable = true; openFirewall = true; };


    taskchampion-sync-server = { enable = true;
      host = "0.0.0.0"; port = 10222; openFirewall = true;
      allowClientIds = ["cac09809-88c0-4f5b-9c7f-d59699ff3fa5"];
    };
    
    
    flatpak = {
      enable = true;
      uninstallUnmanaged = true;
      update.onActivation = true;
      remotes = [
        { name= "flathub"; location="https://dl.flathub.org/repo/flathub.flatpakrepo"; }
        { name="flatpark"; location="https://dl.flatpark.org/flatpark.flatpakrepo"; }
      ];
      packages = [
        "com.usebottles.bottles" "org.vinegarhq.Sober"
        {appId = "com.metrolist.desktop"; origin = "flatpark";}
      ];
    };

    ollama = {
      enable = true;
      package = pkgs.ollama-vulkan;
      environmentVariables = {
        OLLAMA_VULKAN = "1";
        OLLAMA_IGPU_ENABLE = "1";
        OLLAMA_FLASH_ATTENTION = "1";
        OLLAMA_NUM_PARALLEL = "1";
        OLLAMA_MAX_LOADED_MODELS = "1";
      };

    };
    
  };

  
  programs = {
    nix-ld.enable = true;
    fish = { enable = true; interactiveShellInit = ''set -g fish_greeting ""''; };
    throne = { enable = true; tunMode = { setuid = true; enable = true; }; };
    localsend = {enable = true;openFirewall = true;};
    firejail.enable = true;
    gamemode.enable = true;      
    steam.enable = true;
  };
  
  
  environment.systemPackages = with pkgs; [
    # cli
    helix nixd nixfmt git tmux ffmpeg-full
    wl-clipboard btop antimicrox fastfetch-unwrapped

    # GUI
    kitty obsidian ayugram-desktop onlyoffice-desktopeditors
    discord mumble audacity nautilus vscode tux-manager
    inputs.pinecone-mc.packages."${stdenv.hostPlatform.system}".default
    inputs.llm-agents.packages."${stdenv.hostPlatform.system}".chatgpt
    
    # browser
    (inputs.zen-browser.packages."${stdenv.hostPlatform.system}".default.override {
      extraPolicies = {
        DisableAppUpdate = true;
        DisableTelemetry = true;
      };
    })

    # JETBRAINSS
    clion pycharm rust-rover
  ];
}
