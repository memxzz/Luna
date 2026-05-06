local classes = require('modules.classes')
local mod = {}
function mod:newObject()
return {
    id = 0,
    time = 0,
    name = '',
    model,
    position  = {0,0,0},
    rotation = {0,0,0},
    childs = {},
    parent = {},
    onGround = false,
    force = {0,0,0},
    size = {2,4,2},
    type = classes.object.Static,
    collType = classes.collision.Static,
    shape = classes.shape.Capsule,
    bounceFactor = 1, --default
    sliperFactor = 1, --default
}
end
return mod

