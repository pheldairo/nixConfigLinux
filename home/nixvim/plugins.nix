{ pkgs, ... }:

{
  programs.nixvim = {
    extraPackages = with pkgs; [
      lazygit
      ripgrep
    ];

    plugins = {
      telescope = {
        enable = true;
        settings = {
          defaults = {
            vimgrep_arguments = [
              "rg"
              "--color=never"
              "--no-heading"
              "--with-filename"
              "--line-number"
              "--column"
              "--smart-case"
              "--hidden"
              "--glob"
              "!**/.git/*"
            ];
          };
          pickers = {
            find_files = {
              hidden = true;
              find_command = [
                "rg"
                "--files"
                "--hidden"
                "--glob"
                "!**/.git/*"
              ];
            };
          };
        };
      };
      neo-tree = {
        enable = true;
        settings = {
          filesystem = {
            filtered_items = {
              visible = true;
              hide_dotfiles = false;
              hide_gitignored = false;
              never_show = [ ".git" ];
            };
          };
        };
      };
      treesitter = {
        enable = true;
        grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
          nix
          rust
          go
          gomod
          gosum
          lua
          bash
          json
          yaml
          toml
          markdown
          python
          cpp
        ];
      };
      lualine.enable = true;
      gitsigns.enable = true;
      which-key.enable = true;
      comment.enable = true;
      snacks = {
        enable = true;
        settings = {
          terminal.enabled = true;
          notifier.enabled = true;
          lazygit.enabled = true;
          scratch.enabled = true;
          bufdelete.enabled = true;
        };
      };
      cord.enable = true;
      web-devicons.enable = true;
      blink-cmp = {
        enable = true;

        settings = {
          keymap.preset = "default";

          sources.default = [
            "lsp"
            "path"
            "snippets"
            "buffer"
          ];

          completion = {
            documentation.auto_show = true;
            ghost_text.enabled = true;
          };

          signature.enabled = true;
        };
      };
    };
    colorschemes.catppuccin.enable = true;
  };
}
