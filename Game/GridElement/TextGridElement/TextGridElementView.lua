require 'GridElementView'

TextGridElementView = {}
local class = TextGridElementView

TextGridElementModel.colors = {"A", "B", "C", "D", "E", "F"}

function TextGridElementView:new()
    local public = GridElementView.new(self)
    local color

    function public.setColor(type)
        color = TextGridElementModel.colors[type]
    end

    function public.getColor()
        return color
    end

    return public
end