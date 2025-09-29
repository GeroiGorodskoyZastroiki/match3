require 'InputController'
require 'TextGrid'

TextGameController = {}

function TextGameController:startGame()
    math.randomseed(os.time())
    self.grid = TextGrid:new(10, 10)
    while true do
        self:processCommand()
    end
end

function TextGameController:processCommand()
    local command = InputController.getUserInput()

    if command == "q" then
        os.exit()
    end
    
    if command:sub(1, 1) == "m" then
        return TextGameController:processMoveCommand(command)
    end
end

function TextGameController:processMoveCommand(command)
    local args = {}
    for arg in command:gmatch("%S+") do
        table.insert(args, arg)
    end
    
    local x, y, dir = tonumber(args[2]), tonumber(args[3]), args[4]
    
    x = x + 1
    y = y + 1

    if x <= 0 or x > self.grid.getCols() or y <= 0 or y > self.grid.getRows() then
        print("Coordinates are out of range")
        return true
    end
    
    if not ({l=true, r=true, u=true, d=true})[dir] then
        print("Wrong direction. Use: l (left), r (right), u (up), d (down)")
        return true
    end

    local deltas = {
        l = {delx = -1, dely = 0},
        r = {delx = 1, dely = 0},
        u = {delx = 0, dely = -1},
        d = {delx = 0, dely = 1}
    }

    local delx = deltas[dir].delx
    local dely = deltas[dir].dely
    
    self.grid.move(x, y, delx, dely)
    self.grid.tick()
    
    return true
end

