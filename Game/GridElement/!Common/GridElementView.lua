GridElementView = {}
local class = GridElementView 

function GridElementView:new()
    if not canCreateAbstract(self, class) then return end

    -- local private = {}
    local public = {}
    local protected = {}

    return getReturnValues(self, class, public, protected)
    -- return public
end