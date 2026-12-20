{
  lib,
  nvf,
  pkgs,
  ...
}: {
  imports = [nvf];

  programs.nvf = let
    tabWidth = 4;
  in {
    enable = true;
    settings = {
      mnw = {
        enable = true;
        aliases = ["v"];
      };

      vim = {
        options = {
          number = true;
          relativenumber = true;

          tabstop = tabWidth;
          softtabstop = tabWidth;
          shiftwidth = tabWidth;
          expandtab = true;
          smartindent = false;
          wrap = false;

          swapfile = false;
          backup = false;
          undofile = true;

          signcolumn = "yes:1";
          cursorlineopt = "screenline";
          guicursor = "n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20,t:ver25";
          background = "dark";
          scrolloff = 8;
        };

        keymaps = [
          {
            mode = "i";
            key = "<C-BS>";
            action = "<C-W>";
            desc = "Delete word";
          }
          {
            mode = "n";
            key = "<leader>fr";
            action = "<cmd>Telescope oldfiles<CR>";
            desc = "Recent files [Telescope]";
          }
          {
            mode = "n";
            key = "<leader>o";
            action = "<cmd>Oil<CR>";
            desc = "Open file explorer [Oil]";
          }
          {
            mode = "n";
            key = "gd";
            action = "<cmd>Telescope lsp_definitions<CR>";
            desc = "Show LSP definitions";
          }
          {
            mode = "n";
            key = "gi";
            action = "<cmd>Telescope lsp_implementations<CR>";
            desc = "Show LSP implementations";
          }
          {
            mode = "n";
            key = "gt";
            action = "<cmd>Telescope lsp_type_definitions<CR>";
            desc = "Show LSP type definitions";
          }
          {
            mode = "n";
            key = "rn";
            action = "vim.lsp.buf.rename";
            desc = "Smart rename";
            lua = true;
          }
          {
            mode = "t";
            key = "<Esc>";
            action = "<C-\\><C-N><C-W>c";
          }
        ];

        autocmds = [
          {
            event = ["TextYankPost"];
            callback =
              lib.generators.mkLuaInline
              # lua
              ''
                function()
                    vim.hl.on_yank()
                end
              '';
          }
        ];

        preventJunkFiles = true;
        undoFile.enable = true;
        enableLuaLoader = true;

        clipboard =
          {
            enable = true;
            registers = "unnamedplus";
          }
          // lib.optionalAttrs (!pkgs.stdenv.hostPlatform.isDarwin) {
            providers.wl-copy.enable = true;
          };

        lsp = {
          enable = true;
          formatOnSave = true;
          trouble.enable = true;
          lspSignature.enable = true;
        };

        telescope = {
          enable = true;
          setupOpts.defaults = {
            layout_config.horizontal.prompt_position = "bottom";
            pickers = {
              oldfiles.cwd_only = true;
              buffers.cwd_only = true;
            };
            path_display = ["truncate"];
            sorting_strategy = "descending";
          };
        };

        utility = {
          undotree.enable = true;
          oil-nvim = {
            enable = true;
            setupOpts = {
              columns = [];
              default_file_explorer = true;
              view_options.show_hidden = true;
              skip_confirm_for_simple_edits = true;
            };
          };
          csvview.enable = true;
          auto-indent-nvim.enable = true;
          mkdir.enable = true;
          nix-develop.enable = true;
          smart-paste-nvim.enable = true;

          preview.glow.enable = true;
        };

        notes.todo-comments.enable = true;

        formatter.conform-nvim = {
          enable = true;
          setupOpts = {
            formatters = {
              prettier.args = [
                "--stdin-filepath"
                "$FILENAME"
                "--tab-width"
                (builtins.toString tabWidth)
                "--use-tabs"
                "false"
              ];
            };
          };
        };

        diagnostics = {
          enable = true;
          config = {
            virtual_lines.overflow = "wrap";
            underline = true;
            update_in_insert = true;
            float = {
              focusable = false;
              style = "minimal";
              border = "rounded";
              source = true;
            };
          };
        };

        autopairs.nvim-autopairs = {
          enable = true;
          setupOpts = {
            check_ts = true;
            ts_config = {
              lua = ["strings"];
              java = false;
            };
          };
        };

        autocomplete.nvim-cmp.enable = true;

        binds = {
          whichKey.enable = true;
          cheatsheet.enable = true;
        };

        visuals = {
          fidget-nvim.enable = true;
          cinnamon-nvim.enable = true;
          nvim-cursorline = {
            enable = true;
            setupOpts.cursorWord.enable = true;
          };
        };

        mini.comment.enable = true;

        presence.neocord.enable = true;

        ui = {
          colorizer.enable = true;
          borders.enable = true;
          ui2.enable = true;
        };

        git = {
          enable = true;
          gitsigns = {
            enable = true;
            codeActions.enable = false;
          };
        };

        snippets.luasnip.enable = true;

        terminal.toggleterm = {
          enable = true;
          mappings.open = "<leader>tt";
          setupOpts = {
            direction = "float";
            start_in_insert = true;
            persist_mode = false;
            shell = "fish";
            float_opts = {
              border = "curved";
              width = 120;
              height = 30;
            };
          };
        };

        theme = {
          enable = true;
          name = "gruvbox";
          style = "dark";
        };

        languages = {
          enableTreesitter = true;
          enableFormat = true;
          enableExtraDiagnostics = true;

          typescript = {
            enable = true;
            extensions.ts-error-translator.enable = true;
            extraDiagnostics.types = ["biomejs"];
            format.type = ["biome-check"];
          };
          html.enable = true;
          css.enable = true;

          rust.enable = true;
          clang.enable = true;
          zig.enable = true;

          markdown.enable = true;

          python = {
            lsp.servers = ["ty"];
            enable = true;
          };

          fish.enable = true;
          bash.enable = true;

          nix.enable = true;
          yaml.enable = true;
          json.enable = true;
          lua.enable = true;
          toml.enable = true;

          java = {
            enable = true;
            extensions.gradle-nvim.enable = true;
          };
        };
      };
    };
  };
}
