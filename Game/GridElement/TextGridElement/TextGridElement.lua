require 'TextGridElementModel'
require 'TextGridElementController'
require 'TextGridElementView'

TextGridElement = {}
local class = TextGridElement

function TextGridElement:new()
    local textGridElementView = TextGridElementView.new(self)
    local textGridElementModel = TextGridElementModel.new(self, textGridElementView)
    local textGridElementController = TextGridElementController.new(self, textGridElementView, textGridElementModel)

    return textGridElementController
end