if (!initialized) {
    initialized = true;
    image_speed = 0; 
    image_index = 0;
    
    image_xscale = 2.921875;
    image_yscale = 2.921875;
    
    if (dur > 0) {
        var length_in_pixels = (dur / 1000) * 60 * global.note_speed;
        tail_y = y - length_in_pixels; 
    } else {
        tail_y = y;
    }
}

if (!is_held) {
    y += global.note_speed;
    tail_y += global.note_speed;
} else {
    y = global.hit_y;
    tail_y += global.note_speed;
    
    obj_controller.hp = min(obj_controller.hp + 0.1, obj_controller.max_hp);
    
    if (tail_y >= y) {
        obj_controller.combo += 1;
        instance_destroy();
    }
}

// Автоматический промах
if (!is_held && y > global.hit_y + 50) {
    obj_controller.hp -= 10;
    obj_controller.combo = 0;
    show_debug_message("ПРОМАХ!");
    instance_destroy();
}