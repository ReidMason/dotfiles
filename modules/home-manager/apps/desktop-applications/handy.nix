{
  lib,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  name = "handy";
  label = "Handy";
  groups = [ "desktop-applications" ];
  config = {
    home.packages = [ pkgs-unstable.handy ];
    # copyApps can replace Handy.app under a running Handy, which then needs a restart
    home.activation = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
      restartHandy = lib.hm.dag.entryAfter [ "copyApps" ] ''
        if /usr/bin/pgrep -x handy >/dev/null; then
          run /usr/bin/pkill -x handy || true
          for _ in {1..50}; do
            /usr/bin/pgrep -x handy >/dev/null || break
            /bin/sleep 0.1
          done
          run /usr/bin/open "$HOME/Applications/Home Manager Apps/Handy.app" \
            || warnEcho "Could not reopen Handy"
        fi
      '';
    };
  };
}
