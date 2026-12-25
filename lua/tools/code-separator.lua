-- ==========| HELPER FUNCTIONS |==========================================


---returns the comments symbols sequence to add to trigger a comment for the current file type
---@return string
---@return string
local function get_comment_wrappers()
    local commentstring = vim.bo.commentstring
    local pre, post = string.match(commentstring, "^(.-)%%s(.-)$")
    return vim.trim(pre or ""), vim.trim(post or "")
end

---adds the comment symbols around the line son the list
---@param lines string[]
local function transform_lines(lines)
    local pre, post = get_comment_wrappers()
    for i = 1, #lines do
        lines[i] = pre .. (pre ~= "" and " " or "") .. lines[i] .. (post ~= "" and " " .. post or "")
    end
end

-- =========| MODULE |====================================================

local M = {}

---asks for a text input and adds a code line separator with the text from the user
M.line_separator = function()
	vim.ui.input({ prompt = "Enter line text: " }, function(input)
        if not input or input == "" then return end
        local text = "| " .. input .. " |"

        local hashesLeft = string.rep('=', 9)
        local hashesRight = string.rep('=', 60)

        local line = hashesLeft .. text .. hashesRight
        local lines = { line }

        transform_lines(lines)
		table.insert(lines, '')

        vim.api.nvim_put(lines, "l", true, true)
    end)
end

return M
