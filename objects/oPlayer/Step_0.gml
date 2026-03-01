

ysp += 0.3;
xsp = 0;

if keyboard_check(vk_left){
    xsp=-1
}

if keyboard_check(vk_right){
    xsp=1
}

if (place_meeting(x, y+1, tilemap)){
    ysp=0
    if keyboard_check_pressed(vk_up){
        ysp-=4
    }
}

move_and_collide(xsp, ysp, [tilemap]);

if place_meeting(x,y,oFlag){
    room_goto_next()
}

if place_meeting(x,y,oSpike){
   room_restart()
}

if(x <= 0 || x > room_width || y > room_height || y <= 0){
    room_restart();
}

if(xsp < 0) { 

    image_xscale = -1

} else if (xsp > 0) {

    image_xscale = 1

}

