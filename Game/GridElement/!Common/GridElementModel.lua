GridElementModel = {}
local class = GridElementModel

function GridElementModel:new(view)
    if not canCreateAbstract(self, class) then return end

    local public = {}
    local protected = {}

    protected._view = view

    protected._type = nil
    protected._behaviours = {}

    function public.setType(type)
        protected._type = type
    end

    function public.getType()
        return protected._type
    end

    function public.getBehaviours()
        return protected._behaviours
    end

    function public.addBehaviour(newBehaviour)
        table.insert(protected._behaviours, newBehaviour)
    end

    return getReturnValues(self, class, public, protected)
    -- return public
end