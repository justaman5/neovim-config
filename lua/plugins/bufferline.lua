return {
	'akinsho/bufferline.nvim',
	version = "*",
	dependencies = 'nvim-tree/nvim-web-devicons',
	opts = {
		options = {
			indicator = {
				style = 'underline', -- 'icon' | 'underline' | 'none'
			},
            always_show_bufferline = true,
			separator_style	= "slope",
			--style_preset = bufferline.style_preset.italic,
        },
    }
}
