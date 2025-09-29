GridModel = {}
local class = GridModel

function GridModel:new(rows, cols, view)
    if not canCreateAbstract(self, class) then return end

    local public = {}
    local protected = {}

    protected._view = view
    
    protected._rows = rows
    protected._cols = cols
    protected._grid = {}

    function public.getRows()
        return protected._rows
    end

    function public.getCols()
        return protected._cols
    end

    function public.getElement(x, y)
        return protected._grid[y][x]
    end

    function public.setElement(x, y, element)
        protected._grid[y][x] = element
    end

    function public.updView()
        protected._view.dump(protected._grid)
    end

    function public.getGrid()
        return protected._grid
    end

    function public.setGrid(grid)
        protected._grid = grid
    end

    return getReturnValues(self, class, public, protected)
end