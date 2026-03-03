if status is-interactive
  # Commands to run in interactive sessions can go here
  set -U fish_greeting ""

  # ghostty fastfetch fix
  sleep 0.1

  fastfetch

  # Set up fzf key bindings
  fzf --fish | source

end
