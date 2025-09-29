require 'GridElementModel'

TextGridElementModel = {}
local class = TextGridElementModel

TextGridElementModel.typesCount = 6

function TextGridElementModel:new(view)
    local public, protected = GridElementModel.new(self, view)

    function public.getType()
        return protected._type
    end

    function public.setType(type)
        protected._type = type
        view.setColor(type)
    end

    return public
end