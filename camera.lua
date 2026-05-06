local mod = {}
local g3d = require('g3d')
g3d.camera.fov = math.pi/2
g3d.camera.aspectRatio = love.graphics.getWidth()/love.graphics.getHeight()
g3d.camera.nearClip = 0.01
g3d.camera.farClip = 1000
function mod:update(dt)
    yaw = _G.world.camera.yaw
    pitch = _G.world.camera.pitch
    position = _G.world.camera.position
    local dirX = math.cos(pitch) * math.cos(yaw)
    local dirY = math.sin(pitch)
    local dirZ = math.cos(pitch) * math.sin(yaw)
    --g3d.camera.position = {position[1],position[2],position[3]}
    g3d.camera.position[1] = position[1]
    g3d.camera.position[2] = position[2]
    g3d.camera.position[3] = position[3]
    --print(g3d.camera.position[1],g3d.camera.position[2],g3d.camera.position[3])
    
    g3d.camera.lookInDirection(position[1],position[2],position[3],yaw,pitch)
    g3d.camera.updateViewMatrix()
end
return mod