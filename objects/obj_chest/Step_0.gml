if place_meeting(x,y,obj_stickman) and keyboard_check_pressed(vk_shift) then
{
	if opened = false and itemrecieved = false then instance_create_layer(x+32,y,layer,objectspawn)
	opened = true;
}
if opened = true then sprite_index = spr_chestsideopen;


ini_open("savedemo.ini");
if instance_number(objectspawn) = 0 and opened = true then
ini_write_real("General",room_get_name(room) + "_chestopened",true);