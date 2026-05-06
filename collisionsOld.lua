local mod = {}
local classes = require('modules.classes')
local time = 0
local radius = 0.2
function lerp(a, b, t)
    return a + (b - a) * t
end
function collTest(obj)
    local bestLength, bx,by,bz, bnx,bny,bnz
    for _,t in pairs(world.collidables) do
        if _ == obj.id then break end
        local target = world.objects[_]
        local len, x,y,z, nx,ny,nz = target.model:capsuleIntersection(
            obj.position[1]+obj.force[1],-- - obj.size[1]/2,
            obj.position[2]+obj.force[2],-- - obj.size[2]/2,
            obj.position[3]+obj.force[3] - obj.size[3]/2,
            obj.position[1],
            obj.position[2] ,
            obj.position[3],
            radius
        )
        if len and (not bestLength or len < bestLength) then
            bestLength, bx,by,bz, bnx,bny,bnz = len, x,y,z, nx,ny,nz
        end
    end
    return bestLength, bx,by,bz, bnx,bny,bnz
end
function mod:update(world,dt)
     --this will change btw
    for i,v in pairs(world.collidables) do
        local obj = world.objects[i]
        local len,x,y,z,nx,ny,nz = collTest(obj)
        if obj.collType == classes.collision.Rigid then
            obj.onGround = false
            obj.time = obj.time + dt
            obj.force[3] = -world.params.gravity * obj.time *dt 
        end
        
        if len then obj.time = 0  end
        if nz and nz > 0 then obj.onGround = true end
        
        if obj.collType == classes.collision.Rigid and len  then
            local ignoreSlopes = nz and nz < -0.7
            local speedLength = math.sqrt(obj.force[1]^2 + obj.force[2]^2 + obj.force[3]^2)
            if speedLength > 0 then
                local xNorm, yNorm, zNorm = obj.force[1] / speedLength, obj.force[2] / speedLength, obj.force[3] / speedLength
                local dot = xNorm*nx + yNorm*ny + zNorm*nz
                local xPush, yPush, zPush = nx * dot, ny * dot, nz * dot

                -- modify output vector based on normal
                obj.force[3] = (zNorm - zPush) * speedLength
                if ignoreSlopes then obj.force[3] = 0 end

                if not ignoreSlopes then
                    obj.force[1] = (xNorm - xPush) * speedLength
                    obj.force[2] = (yNorm - yPush) * speedLength
                end
            end
            
            obj.force[3] = obj.force[3] - nz * (len-radius)
            
            if not ignoreSlopes then
                obj.force[2] = obj.force[2] - ny * (len-radius)
                obj.force[1] = obj.force[1] - nx * (len-radius)
            end
            
        end
        obj.force[1] = lerp(obj.force[1],0,10*dt)
        obj.force[2] = lerp(obj.force[2],0,10*dt)
        --print(obj.force[1],obj.force[2],obj.force[3])
        
        obj.position = {
            obj.position[1]+obj.force[1],
            obj.position[2]+obj.force[2],
            obj.position[3]+obj.force[3]
        }
        --print(obj.force[1],
        --    obj.force[2],
        --    obj.force[3])
    end

end
return mod