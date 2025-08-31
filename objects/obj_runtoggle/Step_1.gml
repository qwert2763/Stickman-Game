x = view_xport[1] + 690;
y = view_yport[1] + 363;

if (touch_id != -1)
{
	if (device_mouse_check_button(touch_id, mb_left))
	{
		obj_buttonhandler.sendrun = true
	}
	else
		{
			touch_id = -1;
			obj_buttonhandler.sendrun = false
		}
}