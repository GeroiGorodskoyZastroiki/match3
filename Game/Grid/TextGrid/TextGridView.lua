require 'GridView'

TextGridView = {}
local class = TextGridView

function TextGridView:new()
    local public = GridView.new(self)

    function public.dump(grid)
        local rows = #grid
        local cols = #grid[1]

        io.write("    ")
        for j = 0, cols - 1 do
            io.write(j .. " ")
        end
        print()
        
        io.write("  ")
        io.write("--")
        for j = 0, cols - 1 do
            io.write("--")
        end
        print()

        for i = 0, rows - 1 do
            io.write(i .. " | ")
            for j = 1, cols do
                local element = grid[i + 1][j]
                local value
                if element == nil then
                    value = "-"
                else
                    value = element:getColor()
                end
                io.write(value .. " ")
            end
            print()
        end
    end

    return public
end