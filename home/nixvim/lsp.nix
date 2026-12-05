{
  programs.nixvim.plugins = {
    lsp = {
      enable = true;

      servers = {
        rust_analyzer = {
          enable = true;
          installCargo = false;
          installRustc = false;
        };
        nil_ls.enable = true;
        gopls.enable = true;
        clangd.enable = true;
        basedpyright.enable = true;
        ruff.enable = true;
        lua_ls = {
          enable = true;
          settings.Lua = {
            diagnostics.globals = [ "vim" ];
            telemetry.enable = false;
          };
        };
        bashls.enable = true;
        yamlls = {
          enable = true;
          settings.yaml = {
            validate = true;
            hover = true;
            completion = true;
            format.enable = true;
            schemaStore = {
              enable = true;
              url = "https://www.schemastore.org/api/json/catalog.json";
            };
          };
        };
        docker_compose_language_service.enable = true;
        helm_ls.enable = true;
        jsonls.enable = true;
        taplo.enable = true;
        marksman.enable = true;
        dockerls.enable = true;
      };
    };
  };
}
