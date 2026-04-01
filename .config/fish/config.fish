# Disable fish greeting
set fish_greeting
fish_vi_key_bindings

set --export STARSHIP_CONFIG ~/.config/fish/starship-noctalia.toml

if status is-interactive
  function starship_transient_prompt_fune
    starship module character
  end
  starship init fish | source
  enable_transience
end


# Alias and functions
source ~/.config/fish/conf.d/aliases.fish

# Zoxide
zoxide init fish | source

if command -v fastfesh > /dev/null
  if status --is-interactive
    if test -d "$HOME/.local/share/fastfetch"
      set ffconfig ascii-art
      fastfetch --config "$ffconfig"
    else
      fastfetch end
    end
  end
end

