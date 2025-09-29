require 'RootClass'

SubClass = {}
local class = SubClass

function SubClass:new()
    -- if not canCreateAbstract(self, RootClass) then return end

    local public, protected = RootClass.new(self)

    return getReturnValues(self, class, public, protected)
    -- return public
end