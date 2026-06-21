return {
  {
    "rcasia/neotest-java",
    ft = "java",
    dependencies = {
      "mfussenegger/nvim-jdtls",
      "mfussenegger/nvim-dap", -- for the debugger
      "rcarriga/nvim-dap-ui", -- recommended
      "theHamsta/nvim-dap-virtual-text", -- recommended
    },
  },
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    opts = {
      --   adapters = {
      --     ["neotest-java"] = {
      --       {
      --         incremental_build = true
      --       }
      --     },
      --   },
    },
    config = function()
      require("neotest").setup {
        log_level = vim.log.levels.DEBUG, -- Enable debug logging
        adapters = {
          require "neotest-java" {
            runner = "maven", -- Specify Maven as the runner
            incremental_build = true, -- Enable incremental build
          },
        },
      }
    end,
  },
}
