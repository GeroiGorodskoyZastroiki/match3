RootClass = {}
local class = RootClass

function RootClass:new()
    if not canCreateAbstract(self, class) then return end

    local public = {}
    local protected = {}

    return getReturnValues(self, class, public, protected)
    -- return public
end