_:
{
  name = "rex-server";
  label = "Rex server";
  groups = [ ];
  config = {
    services.rex.enable = true;
    programs.ssh.enable = true;
  };
}
