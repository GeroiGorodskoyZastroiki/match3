InputController = {}

function InputController.getUserInput()
    io.write("> ")
    local input = io.read()
    if input then
        local cleanedInput = input:match("^%s*(.-)%s*$")
        return cleanedInput
    end
    return ""
end