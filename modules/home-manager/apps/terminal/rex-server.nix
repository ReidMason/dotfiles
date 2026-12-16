_:
{
  name = "rex-server";
  label = "Rex server";
  groups = [ ];
  config = {
    services.rex = {
      enable = true;
      tailscale = {
        enable = true;
        hostname = "vera-rex";
      };
    };
  };
}
