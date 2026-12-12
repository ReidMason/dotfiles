# Glossary

**App**:
A single toggleable unit of configuration (e.g. tmux, bat, git) with its own `enable` switch.
_Avoid_: tool, module (ambiguous with Nix modules)

**Group**:
A named collection of Apps (e.g. terminal, programming) that can be switched on together; each App in it can still be overridden individually.
_Avoid_: category, bundle

**Host**:
A machine's configuration, which chooses which Groups and Apps are enabled.

**Rex server**:
The Rex process on a Host that holds the sessions you connect to.
_Avoid_: Rex host (clashes with Host)
