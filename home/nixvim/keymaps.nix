{
  programs.nixvim.keymaps = [
    {
      mode = "n";
      key = "<leader>ff";
      action = "<cmd>Telescope find_files<CR>";
      options.desc = "Find files";
    }

    {
      mode = "n";
      key = "<leader>fg";
      action = "<cmd>Telescope live_grep<CR>";
      options.desc = "Live grep";
    }

    {
      mode = "n";
      key = "<leader>e";
      action = "<cmd>Neotree toggle<CR>";
      options.desc = "Toggle file explorer";
    }

    {
      mode = "n";
      key = "<leader>.";
      action = "<cmd>lua Snacks.scratch()<CR>";
      options.desc = "Toggle scratch buffer";
    }

    {
      mode = "n";
      key = "<leader>S";
      action = "<cmd>lua Snacks.scratch.select()<CR>";
      options.desc = "Select scratch buffer";
    }

    {
      mode = "n";
      key = "<leader>gg";
      action = "<cmd>lua Snacks.lazygit()<CR>";
      options.desc = "Open Lazygit";
    }

    {
      mode = "n";
      key = "<leader>n";
      action = "<cmd>lua Snacks.notifier.show_history()<CR>";
      options.desc = "Notification history";
    }

    {
      mode = "n";
      key = "<leader>bd";
      action = "<cmd>lua Snacks.bufdelete()<CR>";
      options.desc = "Delete buffer";
    }

    {
      mode = "n";
      key = "<leader>un";
      action = "<cmd>lua Snacks.notifier.hide()<CR>";
      options.desc = "Dismiss notifications";
    }

    {
      mode = "n";
      key = "<leader>tf";
      action = "<cmd>lua Snacks.terminal()<CR>";
      options.desc = "Toggle floating terminal";
    }

    {
      mode = "n";
      key = "<leader>th";
      action = "<cmd>lua Snacks.terminal(nil, {win = {position = 'bottom', height = 8}})<CR>";
      options.desc = "Toggle bottom terminal";
    }

    {
      mode = "n";
      key = "<leader>ve";
      action = "<cmd>lua vim.diagnostic.open_float()<CR>";
      options.desc = "Show line diagnostics";
    }

    {
      mode = "n";
      key = "<C-h>";
      action = "<C-w>h";
      options.desc = "Focus left window";
    }

    {
      mode = "n";
      key = "<C-j>";
      action = "<C-w>j";
      options.desc = "Focus lower window";
    }

    {
      mode = "n";
      key = "<C-k>";
      action = "<C-w>k";
      options.desc = "Focus upper window";
    }

    {
      mode = "n";
      key = "<C-l>";
      action = "<C-w>l";
      options.desc = "Focus right window";
    }
  ];
}
