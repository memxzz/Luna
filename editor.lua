local NAME = '[EDITOR]: '
local editor = {
    running = true,
    world = nil,
    cam = nil
}
local worldMod =  require('world')
local objectClass = require('modules.object')
local camera = require('camera')
local classes = require('modules.classes')
local sensitivity = 0.5
local moveMouse = false
local oldMoveMouse = false
local oldx,oldy = 0,0 --mouse
function inputUpdate()
    --mouse
    click = love.mouse.isDown({1})
    moveMouse = false
    if click then moveMouse = true  end
    if moveMouse ~= oldMoveMouse then
        oldMoveMouse = moveMouse
        if moveMouse == false then
            love.mouse.setPosition(oldx,oldy)
        else
            oldx,oldy = love.mouse.getPosition()
        end
    end
    love.mouse.setRelativeMode(moveMouse)
end

function editor:_Init()
    print(NAME..'Init')
    _G.world = worldMod:getWorld()
    camObj = objectClass:newObject()
    camObj.type = classes.object.Camera
    world,editor.cam = worldMod:addObject(nil,camObj,_G.world)
    _G.world = world
end
function editor:add_to_scene(name,params) --FUCKING DIE
    print(NAME..'add_to_scene')
    object = objectClass:newObject()
    for i,v in pairs(params) do --set params
        object[i] = v
    end
    world,DIE = worldMod:addObject(nil,object,_G.world)
    
    _G.world = world

end
function editor:update(dt)
    if not editor.running then return end
    _G.world:update(_G.world,dt)
    camera:update(dt)
    inputUpdate()
end

function editor:_draw()
    _G.world:draw(_G.world)
end

function editor:_camMove(dt)
    if not editor.running then return end
    if not moveMouse then return end
    local moveX, moveY = 0, 0
    local moveXx, moveYy = 0,0
    local speed = 9
    
    if love.keyboard.isDown "w" then moveX = moveX + 1 end
    if love.keyboard.isDown "a" then moveY = moveY + 1 end
    if love.keyboard.isDown "s" then moveX = moveX - 1 end
    if love.keyboard.isDown "d" then moveY = moveY - 1 end

    if love.keyboard.isDown ('lshift') then editor.cam.position[3] = editor.cam.position[3] - speed*dt end
    if love.keyboard.isDown ('space') then editor.cam.position[3] = editor.cam.position[3] + speed*dt end

    if moveX ~= 0 or moveY ~= 0 then
        local angle = math.atan2(moveY, moveX)
        editor.cam.position[1] = editor.cam.position[1]+math.cos(editor.cam.rotation[2] + angle)*speed*dt
        editor.cam.position[2] = editor.cam.position[2]+math.sin(editor.cam.rotation[2] + angle)*speed*dt
        
    end
    --cam.position = testObj.position
end
function editor:_camRotate( x, y, dx, dy, istouch )
    if not editor.running then return end
    if not moveMouse then return end
    editor.cam.rotation[2] =
        editor.cam.rotation[2] - dx * sensitivity / 300

    editor.cam.rotation[1] =
        editor.cam.rotation[1] - dy * sensitivity / 300
end
return editor