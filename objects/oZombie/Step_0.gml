y_speed += 0.3;

var hor = clamp(oPlayer.x - x, -1, 1);

if (hor < 0) {
    image_xscale = -1
}
else if (hor > 0) {
    image_xscale = 1
}

if (place_meeting(x, y+1, tilemap)){
    y_speed = 0
}

move_and_collide(hor * move_speed, y_speed * move_speed, tilemap);