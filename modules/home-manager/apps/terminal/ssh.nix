_:
{
  name = "ssh";
  label = "SSH";
  groups = [ ];
  config = {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      matchBlocks.fern = {
        hostname = "fern.internal";
        user = "root";
      };
      matchBlocks.ivy = {
        hostname = "ivy.internal";
        user = "root";
      };
    };
  };
}
