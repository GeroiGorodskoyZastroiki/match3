Grid = {}
local class = Grid

function Grid:new(model, controller, view)
    if not canCreateAbstract(self, class) then return end

    local _model = model
    local _controller = controller
    local _view = view

    return _controller
end