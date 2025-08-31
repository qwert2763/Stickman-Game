ini_open("savedemo.ini")
if ini_read_real("General",room_get_name(room)+"_chestopened",false) = true then
{
	opened = true
	itemrecieved = true
}
else
{
opened = false;
itemrecieved = false;
}
ini_close()
