require 'GridElementController'

TextGridElementController = {}
local class = TextGridElementController

function TextGridElementController:new(view, model)
    local protected = GridElementController.new(self, view, model)

    protected._model.setType(math.random(1, TextGridElementModel.typesCount))
    protected._view.setColor(protected._model.getType())

    local public = {}

    function public.getType()
        return protected._model.getType()
    end

    function public.getColor()
        return protected._view.getColor()
    end

    return public
end