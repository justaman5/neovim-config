 --[[
		todo-comments: highlights and makes prettier the todo, fixme comments an such

		TODO: ADD SOMETHING
		HACK: very little dirty trick
		PERF: PERFORMANT
		OPTIMIZE: OPTIMIZED
		OPTIM: optim bro
		WARNING: WATCH OUT
		WARN: WATCH OUT
		NOTE: note on something 
		INFO: info on something
		TEST: smt
		TESTING: 
		PASSED: passed test!
		FAILED: failed test :(
		
 --]]

return {
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {
    -- your configuration comes here
    -- or leave it empty to use the default settings
    -- refer to the configuration section below
  }
}
