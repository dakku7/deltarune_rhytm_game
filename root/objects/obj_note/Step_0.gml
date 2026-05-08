if (dir == -1) exit;

if (!initialized) {
    initialized = true;
    
	image_xscale = 0.5; 
    image_yscale = 0.5; 
	

    var tx = obj_player.x; 
    var ty = obj_player.y; 

    var arena_left = obj_arena.bbox_left;
    var arena_right = obj_arena.bbox_right;
    var arena_top = obj_arena.bbox_top;
    var arena_bottom = obj_arena.bbox_bottom;

    switch(dir) {
        case 0: x = arena_left; y = ty; direction = 0; image_angle = 270; break;
        case 1: x = arena_right; y = ty; direction = 180; image_angle = 90; break;
        case 2: x = tx; y = arena_top; direction = 270; image_angle = 180; break;
        case 3: x = tx; y = arena_bottom; direction = 90; image_angle = 0; break;
    }
    speed = 5;
}

var missed = false;
if (dir == 0 && x > obj_player.x + 30) missed = true;
if (dir == 1 && x < obj_player.x - 30) missed = true;
if (dir == 2 && y > obj_player.y + 30) missed = true;
if (dir == 3 && y < obj_player.y - 30) missed = true;

if (missed) {
    obj_controller.hp -= 10; 
    obj_controller.combo = 0; 
    show_debug_message("miss, hp:" + string(obj_controller.hp));
    instance_destroy();
}