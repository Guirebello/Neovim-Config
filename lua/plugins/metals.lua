return {
  {
    "scalameta/nvim-metals",
    ft = { "scala", "sbt", "java" },
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      local metals_config = require("metals").bare_config()

      -- 🧠 Enable better hover info
      metals_config.settings = {
        showImplicitArguments = true,
        showInferredType = true,
        showTypeLiterals = true,
      }
    end,
  },
}
