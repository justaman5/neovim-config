--[[
		nvim-autopairs: when typing smt like ( or [ it automatically writes the other matching pair like ) or ]
--]]

return {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
};


