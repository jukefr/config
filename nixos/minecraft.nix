{
  pkgs,
  lib,
  config,
  ...
}:
{
  services.minecraft-server = {
    enable = true;
    eula = true; # set to true if you agree to Mojang's EULA: https://account.mojang.com/documents/minecraft_eula
    declarative = true;
    jvmOpts = "-Xms12000M -Xmx12000M -XX:+UseG1GC -XX:+CMSIncrementalPacing -XX:+CMSClassUnloadingEnabled -XX:ParallelGCThreads=2 -XX:MinHeapFreeRatio=5 -XX:MaxHeapFreeRatio=10";

    # see here for more info: https://minecraft.gamepedia.com/Server.properties#server.properties
    serverProperties = {
      server-port = 25565;
      gamemode = "survival";
      motd = "Juke Minecraft";
      max-players = 20;
      # enable-rcon = true;
      # This password can be used to administer your minecraft server.
      # Exact details as to how will be explained later. If you want
      # you can replace this with another password.
      # "rcon.password" = "hunter2";
      level-seed = "1312";
    };
  };
  networking.firewall.allowedTCPPorts = [ 25565 ];
}
