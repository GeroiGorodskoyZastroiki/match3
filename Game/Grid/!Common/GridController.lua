GridController = {}
local class = GridController

function GridController:new(view, model)
    if not canCreateAbstract(self, class) then return end

    local public = {}
    local protected = {}

    protected._view = view
    protected._model = model

    function protected.init()
    end

    function public.move(x, y, delx, dely)
        local from = { x = x, y = y }
        local to = { x = x + delx, y = y + dely }
        local fromElement = protected._model.getElement(x, y)
        local toElement = protected._model.getElement(x + delx, y + dely)
        protected._model.setElement(from.x, from.y, toElement)
        protected._model.setElement(to.x, to.y, fromElement)
        protected._model.updView()
    end

    local function deleteLines()
        local grid = protected._model.getGrid()
        local toRemove = {}
        local rows, cols = #grid, #grid[1]

        for i = 1, rows do
            for j = 1, cols - 2 do
                local type1 = grid[i][j] and grid[i][j].getType()
                local type2 = grid[i][j+1] and grid[i][j+1].getType()
                local type3 = grid[i][j+2] and grid[i][j+2].getType()
                
                if type1 and type1 == type2 and type2 == type3 then
                    local k = j + 3
                    while k <= cols and grid[i][k] and grid[i][k].getType() == type1 do
                        k = k + 1
                    end
                    for x = j, k - 1 do
                        toRemove[#toRemove + 1] = {i, x}
                    end
                end
            end
        end

        for j = 1, cols do
            for i = 1, rows - 2 do
                local type1 = grid[i][j] and grid[i][j].getType()
                local type2 = grid[i+1][j] and grid[i+1][j].getType()
                local type3 = grid[i+2][j] and grid[i+2][j].getType()
                
                if type1 and type1 == type2 and type2 == type3 then
                    local k = i + 3
                    while k <= rows and grid[k][j] and grid[k][j].getType() == type1 do
                        k = k + 1
                    end
                    for y = i, k - 1 do
                        toRemove[#toRemove + 1] = {y, j}
                    end
                end
            end
        end
        
        for _, pos in ipairs(toRemove) do
            grid[pos[1]][pos[2]] = nil
        end

        if #toRemove > 0 then
            print("Lines deleted")
        end

        return #toRemove > 0
    end

    function protected.hasPossibleMoves()
        local grid = protected._model.getGrid()
        local rows, cols = #grid, #grid[1]
        
        local function checkMatchAt(r, c)
            if not grid[r][c] then return false end
            
            local currentType = grid[r][c].getType()

            local left = c
            while left > 1 and grid[r][left-1] and grid[r][left-1].getType() == currentType do
                left = left - 1
            end
            
            local right = c
            while right < cols and grid[r][right+1] and grid[r][right+1].getType() == currentType do
                right = right + 1
            end
            
            if right - left + 1 >= 3 then
                return true
            end
            
            local top = r
            while top > 1 and grid[top-1][c] and grid[top-1][c].getType() == currentType do
                top = top - 1
            end
            
            local bottom = r
            while bottom < rows and grid[bottom+1][c] and grid[bottom+1][c].getType() == currentType do
                bottom = bottom + 1
            end
            
            return bottom - top + 1 >= 3
        end
        
        for i = 1, rows do
            for j = 1, cols do
                if j < cols then
                    grid[i][j], grid[i][j+1] = grid[i][j+1], grid[i][j]
                    if checkMatchAt(i, j) or checkMatchAt(i, j+1) then
                        grid[i][j], grid[i][j+1] = grid[i][j+1], grid[i][j]
                        return true
                    end
                    grid[i][j], grid[i][j+1] = grid[i][j+1], grid[i][j]
                end
                
                if i < rows then
                    grid[i][j], grid[i+1][j] = grid[i+1][j], grid[i][j]
                    if checkMatchAt(i, j) or checkMatchAt(i+1, j) then
                        grid[i][j], grid[i+1][j] = grid[i+1][j], grid[i][j]
                        return true
                    end
                    grid[i][j], grid[i+1][j] = grid[i+1][j], grid[i][j]
                end
            end
        end
        
        return false
    end

    local function hasLines()
        local grid = protected._model.getGrid()
        local rows, cols = #grid, #grid[1]

        for i = 1, rows do
            for j = 1, cols - 2 do
                local type1 = grid[i][j] and grid[i][j].getType()
                local type2 = grid[i][j+1] and grid[i][j+1].getType()
                local type3 = grid[i][j+2] and grid[i][j+2].getType()
                
                if type1 and type1 == type2 and type2 == type3 then
                    return true
                end
            end
        end

        for j = 1, cols do
            for i = 1, rows - 2 do
                local type1 = grid[i][j] and grid[i][j].getType()
                local type2 = grid[i+1][j] and grid[i+1][j].getType()
                local type3 = grid[i+2][j] and grid[i+2][j].getType()
                
                if type1 and type1 == type2 and type2 == type3 then
                    return true
                end
            end
        end
        
        return false
    end

    function protected.mix()
        local grid = protected._model.getGrid()
        local flatArray = {}

        for i = 1, #grid do
            for j = 1, #grid[i] do
                table.insert(flatArray, grid[i][j])
            end
        end

        for i = #flatArray, 2, -1 do
            local j = math.random(i)
            flatArray[i], flatArray[j] = flatArray[j], flatArray[i]
        end

        local index = 1
        for i = 1, #grid do
            for j = 1, #grid[i] do
                grid[i][j] = flatArray[index]
                index = index + 1
            end
        end

        protected._model.setGrid(grid)

        print("Mixed")
        if hasLines() then
            protected.mix()
        end
    end

    local function moveElementsDown()
        local grid = protected._model.getGrid()
        local rows, cols = #grid, #grid[1]
        
        for j = 1, cols do
            local newColumn = {}

            for i = rows, 1, -1 do
                if grid[i][j] ~= nil then
                    table.insert(newColumn, 1, grid[i][j])
                end
            end

            while #newColumn < rows do
                table.insert(newColumn, 1, nil)
            end

            for i = 1, rows do
                grid[i][j] = newColumn[i]
            end
        end
        print("Moved down")
    end

    local function fillEmptySpace()
        local grid = protected._model.getGrid()
        local rows, cols = #grid, #grid[1]
        
        for i = 1, rows do
            for j = 1, cols do
                if grid[i][j] == nil then
                    grid[i][j] = TextGridElement:new()
                end
            end
        end

        print("Emptys filled")
    end

    function public.tick()
        if deleteLines() then
            protected._model.updView()
            moveElementsDown()
            protected._model.updView()
            fillEmptySpace()
            protected._model.updView()

            if not protected.hasPossibleMoves() then
                protected.mix()
            end
            
            print("Result")
            protected._model.updView()
            public.tick()
        end
    end

    function public:getRows()
        return protected._model.getRows()
    end

    function public:getCols()
        return protected._model.getCols()
    end

    return getReturnValues(self, class, public, protected)
end