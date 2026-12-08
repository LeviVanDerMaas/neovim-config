--- This is a semi-internal value that which-key uses to iterate over all registers.
--- I've changed its ordering so that my preferred registers appear higher up in the popup.
---@diagnostic disable-next-line: inject-field
require("which-key.plugins.registers").registers = '+"0-123456789*abcdefghijklmnopqrstuvwxyz/%#=:._'

require("which-key").setup {}
