if (obj_controller.is_dead) exit;

var check_input = function(key_to_check, expected_lane) {
    
    // 1. НАЖАТИЕ КЛАВИШИ (Ловим голову ноты)
    if (keyboard_check_pressed(key_to_check)) {
        
        // Звук клика (фидбек)
        audio_play_sound(snd_click, 1, false);
        
        var closest_dist = 9999;
        var closest_note = noone;

        // Ищем самую близкую ноту на этой конкретной дорожке
        with (obj_note) {
            if (lane == expected_lane && !is_held) {
                var dist = abs(y - global.hit_y); // Считаем расстояние по вертикали
                if (dist < closest_dist) {
                    closest_dist = dist;
                    closest_note = id;
                }
            }
        }

        // Если нашли ноту, проверяем тайминг по расстоянию
        if (closest_note != noone) {
            if (closest_dist <= 25) { // ИДЕАЛЬНО (Perfect)
                if (closest_note.dur == 0) {
                    obj_controller.hp = min(obj_controller.hp + 5, obj_controller.max_hp);
                    obj_controller.combo += 1;
                    instance_destroy(closest_note);
                } else {
                    closest_note.is_held = true; // Зажимаем слайдер
                }
            } 
            else if (closest_dist <= 60) { // ХОРОШО (Good)
                if (closest_note.dur == 0) {
                    obj_controller.hp = min(obj_controller.hp + 2, obj_controller.max_hp);
                    obj_controller.combo += 1;
                    instance_destroy(closest_note);
                } else {
                    closest_note.is_held = true;
                }
            } 
            else if (closest_dist <= 90) { // СЛИШКОМ РАННИЙ МИСС
                obj_controller.hp -= 10;
                obj_controller.combo = 0;
                instance_destroy(closest_note);
            }
        }
    }
    
    // 2. ОТПУСКАНИЕ КЛАВИШИ (Проверка срыва слайдера)
    if (keyboard_check_released(key_to_check)) {
        with (obj_note) {
            if (lane == expected_lane && is_held) {
                // Если отпустил раньше времени (хвост еще не доехал до зоны)
                if (tail_y < global.hit_y - 20) {
                    obj_controller.hp -= 10;
                    obj_controller.combo = 0;
                    show_debug_message("СЛАЙДЕР СОРВАН!");
                    instance_destroy();
                }
            }
        }
    }
}

// Привязываем стрелки клавиатуры к дорожкам 0, 1, 2, 3
check_input(vk_left, 0); 
check_input(vk_down, 1); 
check_input(vk_up, 2);   
check_input(vk_right, 3);