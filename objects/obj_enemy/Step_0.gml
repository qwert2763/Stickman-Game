mask_index = spr_enemysight;

if place_meeting(x,y,obj_stickman) then 
{
	chasing = true
	sprite_index = spr_tempenemy
}
else
{
	chasing = false
}
if chasing = false and x = spawnx and y = spawny then sprite_index = spr_tempenemysleep

mask_index = spr_tempenemy;

if chasing = true then spd = spd + 0.3 else spd = spd - 0.3;
if x != spawnx and y != spawny and chasing = false then spd = spd + 0.6
if spd > 2.5 then spd = 2.5;
if spd < 0 then spd = 0;


if chasing = true and loltime = 0 then mp_potential_step_object(obj_stickman.x, obj_stickman.y, spd, obj_collision);

if obj_stickman.facing = "left" then obj_stickman.mask_index = spr_stickmanpunchhitboxleft;
if obj_stickman.facing = "right" then obj_stickman.mask_index = spr_stickmanpunchhitboxright;
if obj_stickman.facing = "up" then obj_stickman.mask_index = spr_stickmanpunchhitboxup;
if obj_stickman.facing = "down" then obj_stickman.mask_index = spr_stickmanpunchhitboxdown;

if place_meeting(x,y,obj_stickman) and obj_stickman.attacking = true and loltime = 0 then
{
	hellth = hellth - 1
	loltime = 90
}
if place_meeting(x,y,obj_swordprojectile) then
{
	hellth = hellth - 2
	instance_destroy(obj_swordprojectile)
	loltime = 90
}

if loltime > 0 then loltime = loltime - 1;

if hellth <= 0 then instance_destroy();

if chasing = false then mp_potential_step_object(spawnx, spawny, spd, obj_collision);