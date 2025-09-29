require 'GridController'
require 'TextGridElement'

TextGridController = {}
local class = TextGridController

function TextGridController:new(view, model)
    local public, protected = GridController.new(self, view, model)

    function protected.init()
        local rows = model.getRows()
        local cols = model.getCols()
        local grid = {}

        for i = 1, rows do
            grid[i] = {}
            for j = 1, cols do
                grid[i][j] = TextGridElement:new()
            end
        end

        model.setGrid(grid)

        if not protected.hasPossibleMoves() then
            protected.mix()
        end

        protected._model.updView()
    end

    protected.init()

    return public
end