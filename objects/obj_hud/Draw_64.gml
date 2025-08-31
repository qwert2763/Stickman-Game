damage = obj_stickman.damage;

// left health icon

if damage >= 2 then draw_sprite(spr_heartfull,0,8,8)
else
if damage = 1 then draw_sprite(spr_hearthalf,0,8,8);

// middle health icon

if damage >= 4 then draw_sprite(spr_heartfull,0,64,8)
else
if damage = 3 then draw_sprite(spr_hearthalf,0,64,8)
else
if damage <= 2 then draw_sprite(spr_heartempty,0,64,8);

// right health icon

if damage = 6 then draw_sprite(spr_heartfull,0,120,8)
else
if damage = 5 then draw_sprite(spr_hearthalf,0,120,8)
else
if damage <= 4 then draw_sprite(spr_heartempty,0,120,8);