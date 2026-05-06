--Modules

local g3d = require('g3d')
local objectClass = require('modules.object')
local collisions = require('collisions')
local camera = require('camera')
local classes = require('modules.classes')
local sensitivity = 0.5
local time = 0
local lg = love.graphics
local editor = require('editor')
love.mouse.setRelativeMode(true)

editor._Init()
editor:add_to_scene('world',{
    type = classes.object.Static,
    model = g3d.newModel('assets/map.obj','assets/moon.png')
})

function love.update(dt)
    if not editor.running then return end
   
    collisions:update(_G.world,dt)
    editor:update(dt)
    editor:_camMove(dt)
end
function love.draw()
    editor:_draw(_G.world)
end

function love.mousemoved( x, y, dx, dy, istouch )
    editor:_camRotate(x,y,dx,dy,istouch)
end
