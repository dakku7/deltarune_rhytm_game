if (obj_controller.is_dead) exit; 


var check_input = function(key_to_check, expected_dir) {
    
    if (keyboard_check_pressed(key_to_check)) {
     
        audio_play_sound(snd_click, 1, false);
        
        var closest_dist = 9999;
        var closest_note = noone;

        //самая близкая нота нужного направления
        with (obj_note) {
            if (dir == expected_dir) {
                var dist = point_distance(x, y, obj_player.x, obj_player.y);
                if (dist < closest_dist) {
                    closest_dist = dist;
                    closest_note = id;
                }
            }
        }

        if (closest_note != noone) {
            
            if (closest_dist <= 20) {
               //Perfect
                obj_controller.hp = min(obj_controller.hp + 5, obj_controller.max_hp); 
                obj_controller.combo += 1;
                  // audio_play_sound(snd_hit, 1, false); 
                instance_destroy(closest_note);
                
            } else if (closest_dist <= 55) {
				//Mid
                obj_controller.hp = min(obj_controller.hp + 2, obj_controller.max_hp); 
                obj_controller.combo += 1;
                // audio_play_sound(snd_hit_mid, 1, false); 
                instance_destroy(closest_note);
                
            } else if (closest_dist <= 90) {
                //Miss
                obj_controller.hp -= 10;
                obj_controller.combo = 0;  
                // audio_play_sound(snd_miss, 1, false); 
                instance_destroy(closest_note);
            }
        }
    }
}

check_input(vk_right, 0); 
check_input(vk_left, 1);  
check_input(vk_down, 2);  
check_input(vk_up, 3);