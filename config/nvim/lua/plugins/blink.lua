return {
  "saghen/blink.cmp",
  dependencies = { "L3MON4D3/LuaSnip", version = "v2.*" },

  -- use a release tag to download pre-built binaries
  version = "1.*",

  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    -- C-space: Open menu or open docs if already open
    -- C-n/C-p or Up/Down: Select next/previous item
    -- C-e: Hide menu
    -- C-k: Toggle signature help (if signature.enabled = true)
    --
    -- See :h blink-cmp-config-keymap for defining your own keymap
    keymap = {
      preset = "super-tab",
    },
    completion = {
      trigger = {
        show_in_snippet = false,
      },
    },

    snippets = { preset = "luasnip" },
    -- Default list of enabled providers defined so that you can extend it
    -- elsewhere in your config, without redefining it, due to `opts_extend`
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
      providers = {
        -- Rank language keywords (e.g. Python's `def`) below snippets,
        -- while leaving LSP identifiers (modules, classes, functions) on top
        lsp = {
          transform_items = function(_, items)
            local Kind = require("blink.cmp.types").CompletionItemKind
            for _, item in ipairs(items) do
              if item.kind == Kind.Keyword then
                item.score_offset = (item.score_offset or 0) - 10
              end
            end
            return items
          end,
        },
      },
    },
    fuzzy = { implementation = "prefer_rust_with_warning" },
  },
  opts_extend = { "sources.default" },
}
