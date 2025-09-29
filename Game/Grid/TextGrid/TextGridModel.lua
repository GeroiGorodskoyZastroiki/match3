require 'GridModel'

TextGridModel = {}
local class = TextGridModel

function TextGridModel:new(rows, cols, view)
    local public = GridModel.new(self, rows, cols, view)

    return public
end