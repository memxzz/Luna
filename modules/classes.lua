classes = {
    object = {
        Camera = 'Camera',
        Collidable = 'Collidable',
        Static = 'Static' --will not collision with anything, and will not have gravity.
    },
    collision = {
        Static = 'Static', --will collide, but it wont have any kind of force applied.
        Rigid = 'Rigid' --will collide and it will have applied forces.
    },
    shape = {
        Capsule = 'Capsule',
        Cube = 'Cube',
    }
}
return classes