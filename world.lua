local classes = require('modules.classes')
local id = 0
local g3d = require('g3d')
local world = {
    objects = {

    },
    collidables = {},
    params = {
        gravity = 9.8,

    },
    camera = {
        position = {0,0,0},
        yaw = 0,
        pitch = 0
    },
    update,
    draw,
}

local operations = {}
function perClassBehavior(obj,dt,nWorld) --sets every object's behavior
    if obj.type == classes.object.Camera then
        nWorld.camera.position = obj.position
        nWorld.camera.yaw = obj.rotation[2]
        nWorld.camera.pitch = obj.rotation[1]
        return
    end
end
function world:update(nWorld,dt)
    --print(1/dt)
    --g3d.camera.firstPersonMovement(dt)
    for i,v in pairs(nWorld.objects) do --update model position and rotation to object's
        perClassBehavior(v,dt,nWorld)
        if not v.model then return end
        v.model:setTranslation(v.position[1],v.position[2],v.position[3])
        v.model:setRotation(v.rotation[1],v.rotation[2],v.rotation[3])
        --print(v.id,i)
    end
    
end
function world:draw(nWorld)
    
    for i,v in pairs(nWorld.objects) do
        if v.model ~= nil then --stupid error piece of shit die now forever
            v.model:draw()
        end
       
    end
end
function operations:resetCollidables(nWorld)
    for i,v in pairs(nWorld.objects) do
        if v.type == classes.object.Collidable then
            nWorld.collidables[v.id] = v.id
        end
    end
    return nWorld
end
function operations:getWorld()
    return world
end
function operations:addObject(parent,object,nWorld)
    object.id = id
    nWorld.objects[id] = object
 
    if parent then
        parent.childs[id] = object
        object.parent[parent.id] = parent
    end
    id = id + 1
    return nWorld,object
end
return operations
