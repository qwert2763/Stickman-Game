draw_sprite(spr_joystickbase,0,x,y)
image_alpha = 0.6;
draw_sprite(spr_joystickstick, 0, x + joy_x, y + joy_y);

draw_set_font(fnt_font);

draw_text(2,2,"X" + string(joy_x / radius) + " Y" + string(joy_y / radius))