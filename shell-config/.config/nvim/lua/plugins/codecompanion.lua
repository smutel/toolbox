return {
  "olimorris/codecompanion.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  config = function()
    require("codecompanion").setup({
      adapters = {
        mistral = function()
          return require("codecompanion.adapters").extend("mistral", {
            env = {
              url = "https://codestral.mistral.ai",
              api_key = "MISTRAL_API_KEY",
            },
            schema = {
              model = {
                default = "devstral-2512",
              },
            },
          })
        end,
      },
      log_level = "ERROR", -- TRACE|DEBUG|ERROR|INFO
      strategies = {
        chat = {
          adapter = "mistral",
        },
        inline = {
          adapter = "mistral",
        },
      },
    })
  end,
}
