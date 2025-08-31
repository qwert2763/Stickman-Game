if swordfacing = "right" then 
{
	x = x + 6.5;
	image_angle = 0;
}
if swordfacing = "left" then
{
	x = x - 6.5;
	image_angle = 180;
}
if swordfacing = "down" then
{
	y = y + 6.5;
	image_angle = 270;
}
if swordfacing = "up" then 
{
	y = y - 6.5;
	image_angle = 90;
};

if place_meeting(x,y,obj_collision) then instance_destroy();