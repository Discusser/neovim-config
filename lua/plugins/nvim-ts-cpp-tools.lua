return {
  'Badhi/nvim-treesitter-cpp-tools',
  -- NOTE: We're still using an outdated version of Treesitter, so we fallback
  -- to the last commit that uses it
  commit = '0fb62a7',
  dependencies = { 'nvim-treesitter/nvim-treesitter' },
  opts = function()
    local options = {
      preview = {
        quit = 'q', -- optional keymapping for quit preview
        accept = '<tab>', -- optional keymapping for accept preview
      },
      header_extension = 'h', -- optional
      source_extension = 'cpp', -- optional
    }
    return options
  end,
  -- End configuration
  config = true,
  ft = 'cpp',
  keys = {
    { '<leader>lcd', ':TSCppDefineClassFunc<cr>', desc = '[L]SP [C]++ [D]efine Class Function', ft = 'cpp', mode = { 'n', 'v' } },
    { '<leader>lcc', '<cmd>TSCppMakeConcreteClass<cr>', desc = '[L]SP [C]++ Make [C]oncrete Class', ft = 'cpp' },
    { '<leader>lc3', '<cmd>TSCppRuleOf3<cr>', desc = '[L]SP [C]++ Rule of [3]', ft = 'cpp' },
    { '<leader>lc5', '<cmd>TSCppRuleOf5<cr>', desc = '[L]SP [C]++ Rule of [5]', ft = 'cpp' },
  },
}
