if (is_dead) {
    if (keyboard_check_pressed(vk_enter)) {
        audio_stop_all();
        room_restart();
    }
    exit;
}

// 1. ЗАПУСК НА ENTER
if (keyboard_check_pressed(vk_enter) && !is_playing) {
    is_playing = true;
    timer = 0;
    current_note_index = 0;
    
    // ВАЖНО: Ищем круги ТОЛЬКО ПОСЛЕ нажатия Enter!
    // Так мы гарантируем, что они уже появились на сцене.
    var i = 0;
    with (obj_click_zone) {
        global.lane_x[i] = x;
        global.hit_y = y; 
        i++;
    }
    array_sort(global.lane_x, true);
    
    // Отчитываемся в консоль (внизу экрана)
    show_debug_message("--- ИГРА НАЧАЛАСЬ ---");
    show_debug_message("Найдено кругов: " + string(array_length(global.lane_x)));
    show_debug_message("Координата зоны удара (Y): " + string(global.hit_y));

    // Безопасный запуск музыки
    if (audio_exists(snd_music)) {
        audio_play_sound(snd_music, 10, false); 
    } else {
        show_debug_message("ВНИМАНИЕ: Трек snd_music не найден!");
    }
}

// 2. СПАВН НОТ И ТАЙМЕР
if (is_playing) {
    timer += delta_time / 1000;

    if (current_note_index < array_length(current_level)) {
        var next_note = current_level[current_note_index];
        var spawn_time = next_note.hit_time - global.offset;
        
        if (timer >= spawn_time) {
            // Используем DEPTH вместо Layer, чтобы точно не было ошибки со слоями!
            var inst = instance_create_depth(global.lane_x[next_note.lane], -100, -10, obj_note);
            inst.lane = next_note.lane;
            inst.dur = next_note.dur; 
            
            show_debug_message("Заспавнена нота! Дорожка: " + string(next_note.lane));
            
            current_note_index++;
        }
    }
}

// 3. СМЕРТЬ
if (hp <= 0 && !is_dead) {
    is_dead = true;
    is_playing = false;
    audio_stop_all();
    show_debug_message("--- ИГРОК УМЕР ---");
    with (obj_note) speed = 0;
}


// --- 4. ПРОВЕРКА НАЖАТИЙ КНОПОК ---
if (is_playing && !is_dead) {
    var check_input = function(key_to_check, expected_lane) {
        
        // 1. НАЖАЛИ КНОПКУ
        if (keyboard_check_pressed(key_to_check)) {
            
            var closest_dist = 9999;
            var closest_note = noone;

            // Ищем самую близкую ноту на этой дорожке
            with (obj_note) {
                if (lane == expected_lane && !is_held) {
                    var dist = abs(y - global.hit_y); // Расстояние от центра ноты до центра круга
                    if (dist < closest_dist) {
                        closest_dist = dist;
                        closest_note = id;
                    }
                }
            }

            // Если нашли хоть какую-то ноту на дорожке
            if (closest_note != noone) {
                
                // ВЫВОД В КОНСОЛЬ: показываем, на каком расстоянии в пикселях нажал игрок
                show_debug_message("Клик на линии " + string(expected_lane) + ". Погрешность: " + string(closest_dist) + " пкс.");

                // ПРОВЕРКА ПОГРЕШНОСТИ (Окна таймингов)
                if (closest_dist <= 25) { 
                    // ИДЕАЛЬНО (Perfect) — попал почти в самый центр круга (в пределах 25 пикселей)
                    show_debug_message("-> РЕЗУЛЬТАТ: ПЕРФЕКТ!");
                    
                    if (closest_note.dur == 0) {
                        hp = min(hp + 5, max_hp);
                        combo += 1;
                        instance_destroy(closest_note);
                    } else {
                        closest_note.is_held = true; // Зажали слайдер
                    }
                } 
                else if (closest_dist <= 65) { 
                    // ХОРОШО (Good) — нажал рановато или поздновато, но игра прощает (до 65 пикселей)
                    show_debug_message("-> РЕЗУЛЬТАТ: ХОРОШО!");
                    
                    if (closest_note.dur == 0) {
                        hp = min(hp + 2, max_hp);
                        combo += 1;
                        instance_destroy(closest_note);
                    } else {
                        closest_note.is_held = true;
                    }
                } 
                else if (closest_dist <= 100) { 
                    // МИСС (Слишком рано) — нажал задолго до круга
                    show_debug_message("-> РЕЗУЛЬТАТ: МИСС (Слишком рано)!");
                    hp -= 10;
                    combo = 0;
                    instance_destroy(closest_note);
                }
            } else {
                // Если игрок просто спамит кнопку, а нот на линии вообще нет
                show_debug_message("Клик мимо! На линии " + string(expected_lane) + " нет нот.");
            }
        }
        
        // 2. ОТПУСТИЛИ КНОПКУ (Для слайдеров)
        if (keyboard_check_released(key_to_check)) {
            with (obj_note) {
                if (lane == expected_lane && is_held) {
                    if (tail_y < global.hit_y - 20) {
                        show_debug_message("-> СЛАЙДЕР СОРВАН (отпустил раньше времени)!");
                        obj_controller.hp -= 10;
                        obj_controller.combo = 0;
                        instance_destroy();
                    }
                }
            }
        }
    }

    // Запускаем сканирование
    check_input(vk_left, 0); 
    check_input(vk_down, 1); 
    check_input(vk_up, 2);   
    check_input(vk_right, 3);
}