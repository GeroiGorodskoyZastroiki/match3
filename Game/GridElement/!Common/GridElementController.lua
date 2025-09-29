GridElementController = {}
local class = GridElementController

function GridElementController:new(view, model)
    if not canCreateAbstract(self, class) then return end

    local public = {}
    local protected = {}

    protected._view = view
    protected._model = model

    return protected
end