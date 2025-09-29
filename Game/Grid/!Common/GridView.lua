GridView = {}
local class = GridView

function GridView:new()
    if not canCreateAbstract(self, class) then return end

    local public = {}

    function public.dump(grid)
    end

    return public
end