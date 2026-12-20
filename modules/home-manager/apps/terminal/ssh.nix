_:
{
  name = "ssh";
  label = "SSH";
  groups = [ ];
  config = {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings.fern = {
        HostName = "fern.internal";
        User = "root";
      };
      settings.ivy = {
        HostName = "ivy.internal";
        User = "root";
      };
    };
  };
}
