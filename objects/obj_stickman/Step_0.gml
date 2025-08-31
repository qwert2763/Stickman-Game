if punchtime > 0 then punchtime = punchtime - 1;
if punchtime < 0 then punchtime = 0;

mask_index = spr_stickmanidledown;

if obj_buttonhandler.key_run = true then running = !running;
// horizontal movement / collision
if obj_buttonhandler.key_left = true then hsp = hsp - 0.4;
if obj_buttonhandler.key_right = true then hsp = hsp + 0.4;
if obj_buttonhandler.key_left = true and running = true then hsp = hsp - 0.1;
if obj_buttonhandler.key_right = true and running = true then hsp = hsp + 0.1;


if running = true then 
{
	minspd = -4.5
	maxspd = 4.5
}
else
{
	minspd = -3
	maxspd = 3
}

if obj_buttonhandler.key_left = true and hsp > 0 then hsp = 0;
if obj_buttonhandler.key_right = true and hsp < 0 then hsp = 0;

if hsp > maxspd then hsp = maxspd;
if hsp < minspd then hsp = minspd;

if place_meeting(x+hsp,y,obj_collision) then hsp = 0;

if obj_buttonhandler.key_left = false and obj_buttonhandler.key_right = false and hsp > 0 then hsp = hsp - 0.7;
if obj_buttonhandler.key_left = false and obj_buttonhandler.key_right = false and hsp < 0 then hsp = hsp + 0.7;

if hsp < 1 and hsp > -1 and obj_buttonhandler.key_left = false and obj_buttonhandler.key_right = false then hsp = 0;

if punchtime > 0 then hsp = 0;

movehsp = hsp;

if obj_buttonhandler.key_left = true 
{
	if obj_buttonhandler.key_up or obj_buttonhandler.key_down = true then movehsp = movehsp / 1.5
}


if obj_buttonhandler.key_right = true 
{
	if obj_buttonhandler.key_up or obj_buttonhandler.key_down = true then movehsp = movehsp / 1.5
}

x = x + movehsp;

// vertical movement / collision (search and replace goes hard)

if obj_buttonhandler.key_up = true then vsp = vsp - 0.4;
if obj_buttonhandler.key_down = true then vsp = vsp + 0.4;
if obj_buttonhandler.key_up = true and running = true then vsp = vsp - 0.1;
if obj_buttonhandler.key_down = true and running = true then vsp = vsp + 0.1;

if vsp > maxspd then vsp = maxspd;
if vsp < minspd then vsp = minspd;

if place_meeting(x,y+vsp,obj_collision) then vsp = 0;

if obj_buttonhandler.key_up = false and obj_buttonhandler.key_down = false and vsp > 0 then vsp = vsp - 0.7;
if obj_buttonhandler.key_up = false and obj_buttonhandler.key_down = false and vsp < 0 then vsp = vsp + 0.7;

if vsp < 1 and vsp > -1 and obj_buttonhandler.key_up = false and obj_buttonhandler.key_down = false then vsp = 0;

if punchtime > 0 then vsp = 0;

movevsp = vsp;

if obj_buttonhandler.key_up = true
{
	if obj_buttonhandler.key_left or obj_buttonhandler.key_right = true then movevsp = movevsp / 1.5
}

if obj_buttonhandler.key_down = true
{
	if obj_buttonhandler.key_left or obj_buttonhandler.key_right = true then movevsp = movevsp / 1.5
}

y = y + movevsp;

// iframe thing

iframesflash = iframesflash - 1
if iframesflash < 0 then iframesflash = 8;

// misc

if place_meeting(x,y,obj_sword) then hassword = true;

if obj_buttonhandler.key_left = true and obj_buttonhandler.key_right = false then facing = "left";
if obj_buttonhandler.key_right = true and obj_buttonhandler.key_left = false then facing = "right";
if obj_buttonhandler.key_up = true and obj_buttonhandler.key_down = false then facing = "up";
if obj_buttonhandler.key_down = true and obj_buttonhandler.key_up = false then facing = "down";

// punching >:D

if obj_buttonhandler.key_attacked = true and hassword = false and punchtime = 0 and facing = "down" then
{
	attacking = true
	punchtime = 20
}

if obj_buttonhandler.key_attacked = true and hassword = false and punchtime = 0 and facing = "left" then
{
	attacking = true
	punchtime = 20
}

if obj_buttonhandler.key_attacked = true and hassword = false and punchtime = 0 and facing = "right" then
{
	attacking = true
	punchtime = 20
}

if obj_buttonhandler.key_attacked = true and hassword = false and punchtime = 0 and facing = "up" then
{
	attacking = true
	punchtime = 20

}

if punchtime = 0 then attacking = false;

if attacking = true and facing = "left" then sprite_index = spr_stickmanpunchside;
if attacking = true and facing = "right" then sprite_index = spr_stickmanpunchside;
if attacking = true and facing = "up" then sprite_index = spr_stickmanpunchup;
if attacking = true and facing = "down" then sprite_index = spr_stickmanpunchdown;

// sword

if hassword = true and obj_buttonhandler.key_attacked = true and instance_number(obj_swordprojectile) < 1 then instance_create_layer(x,y,layer,obj_swordprojectile);

// health

mask_index = spr_stickmanidledown;

if place_meeting(x,y,obj_enemy) and iframes = 0 then
{
	iframes = 90
	damage = damage - 1
	obj_enemy.loltime = 120
}

iframes = iframes - 1
if iframes < 0 then iframes = 0;
if damage = 0 then room_goto(rm_gameover)


if iframesflash > 4 and iframes > 0 then sprite_index = spr_tempstickmaniframe;

// animation

if iframesflash > 4 and iframes > 0 then sprite_index = spr_tempstickmaniframe;

if facing = "left" and hsp != 0 or facing = "right" and hsp != 0 then sprite_index = spr_stickmanwalkside;
if facing = "left" then image_xscale = -1 else image_xscale = 1;
if facing = "up" and vsp != 0 then sprite_index = spr_stickmanwalkup;
if facing = "down" and vsp != 0 then sprite_index = spr_stickmanwalkdown;
if facing = "left" and hsp = 0 or facing = "right" and hsp = 0 then sprite_index = spr_stickmanidleside;
if facing = "up" and vsp = 0 then sprite_index = spr_stickmanidleup
if facing = "down" and vsp = 0 then sprite_index = spr_stickmanidledown;

if attacking = true and facing = "left" then sprite_index = spr_stickmanpunchside;
if attacking = true and facing = "right" then sprite_index = spr_stickmanpunchside;
if attacking = true and facing = "up" then sprite_index = spr_stickmanpunchup;
if attacking = true and facing = "down" then sprite_index = spr_stickmanpunchdown;

// miscellanous

if keyboard_check_pressed(vk_f4) = true then game_restart();

if keyboard_check_pressed(vk_f11) = true then window_set_fullscreen(!window_get_fullscreen());
