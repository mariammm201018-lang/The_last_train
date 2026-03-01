dx = 16
dy = 16

for (var i = 0; i < hp; i++) {
	draw_sprite(sHeart, 1, dx, dy)
    dx += 32
}

dx += 32

draw_set_font(Gui);

draw_text(dx, dy, $"{diamonds}/7")

dx += 40

draw_sprite(sDiamond, 1, dx, dy);

if(win == true) {
    draw_text(room_width / 2, room_height / 2, "YOU WON");
}