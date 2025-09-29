require 'TextGridModel'
require 'TextGridController'
require 'TextGridView'

TextGrid = {}
local class = TextGrid

function TextGrid:new(rows, cols)
    local textGridView = TextGridView.new(self)
    local textGridModel = TextGridModel.new(self, rows, cols, textGridView)
    local textGridController = TextGridController.new(self, textGridView, textGridModel)

    return textGridController
end