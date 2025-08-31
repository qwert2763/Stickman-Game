// keyboard controls
key_up = keyboard_check(vk_up);
key_down = keyboard_check(vk_down);
key_left = keyboard_check(vk_left);
key_right = keyboard_check(vk_right);
key_run = keyboard_check_pressed(vk_control);
key_attack = keyboard_check(ord("Z"));
key_attacked = keyboard_check_pressed(ord("Z"));
key_interact = keyboard_check_pressed(vk_shift);

// mobile bullshit


if runheld = "justnow" then runheld = true;

if sendrun = false and runheld = true then
{
	runheld = false
}

if key_run = false and sendrun = true and runheld != true then
{
	key_run = true
	runheld = "justnow"
}


if attackheld = "justnow" then attackheld = true;

if sendattack = false and attackheld = true then
{
	attackheld = false
}

if key_attacked = false and sendattack = true and attackheld != true then
{
	key_attacked = true
	attackheld = "justnow"
}

if key_interact = false and sendinteract = true then key_interact = true;
if key_interact = false and sendinteract = true then key_interact = true;

if key_up = false and sendup = true then key_up = true;
if key_down = false and senddown = true then key_down = true;
if key_left = false and sendleft = true then key_left = true;
if key_right= false and sendright = true then key_right = true;

if !variable_global_exists("nomobile") then
{
	var inputjoy_x
	var inputjoy_y
	with (obj_joystick)
	{
		inputjoy_x = joy_x / radius;
		inputjoy_y = joy_y / radius;
	}
	if inputjoy_x > 0.4 then key_right = true
	if inputjoy_x < -0.4 then key_left = true
	if inputjoy_y > 0.4 then key_down = true
	if inputjoy_y < -0.4 then key_up = true
}

