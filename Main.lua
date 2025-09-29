package.path = package.path .. ";?.lua;./FlatOOP/?.lua;./Game/?.lua;./Game/Grid/!Common/?.lua;./Game/Grid/TextGrid/?.lua;./Game/GridElement/!Common/?.lua;./Game/GridElement/TextGridElement/?.lua;"

require 'OOPUtils'
require 'TextGameController'

print("Match 3")
print("Commands: 'm x y d' (move) or 'q' (quit)")
TextGameController:startGame()