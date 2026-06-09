// ==========================================
//  ИНИЦИАЛИЗАЦИЯ И ПЕРЕМЕННЫЕ (В НАЧАЛЕ КАДРА)
// ==========================================
if (keyboard_check_pressed(vk_escape)) {
    if (!is_paused && !is_dead && !game_won) {
        is_paused = true;
        pause_menu_index = 0;
        audio_pause_all();
        instance_deactivate_all(true);
    } else if (is_paused) {
        is_paused = false;
        audio_resume_all();
        instance_activate_all();
    }
}

// --- МЕНЮ ПАУЗЫ ---
if (is_paused) {
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    if (point_in_rectangle(mx, my, 515, 245, 1090, 390)) { pause_menu_index = 0; }
    if (point_in_rectangle(mx, my, 515, 455, 1090, 600)) { pause_menu_index = 1; }
    if (point_in_rectangle(mx, my, 515, 660, 1090, 808)) { pause_menu_index = 2; }

    if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) {
        pause_menu_index -= 1;
        if (pause_menu_index < 0) pause_menu_index = 2;
    }
    if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) {
        pause_menu_index += 1;
        if (pause_menu_index > 2) pause_menu_index = 0;
    }

    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)) {
        if (pause_menu_index == 0) {
            is_paused = false;
            audio_resume_all();
            instance_activate_all();
        }
        else if (pause_menu_index == 1) {
            audio_stop_all();
            instance_activate_all();
            with (obj_note) instance_destroy();
            var transition = instance_create_depth(0, 0, -9999, obj_transition);
			transition.target_room = setting_r;
        }
        else if (pause_menu_index == 2) {
            audio_stop_all();
            instance_activate_all();
            with (obj_note) instance_destroy();
            var transition = instance_create_depth(0, 0, -9999, obj_transition);
			transition.target_room = select_r;
        }
    }
    exit;
}

// --- ПОБЕДА ---
if (is_playing && !is_dead && !game_won) {
    if (current_note_index >= array_length(current_level) && !instance_exists(obj_note)) {
        game_won = true;
        is_playing = false;
    }
}

if (game_won) {
    if (keyboard_check_pressed(vk_enter)) {
        audio_stop_all();
        with (obj_note) instance_destroy();
        room_goto(select_r);
    }
    exit;
}

// --- СМЕРТЬ ---
if (hp <= 0 && !is_dead) {
    is_dead = true;
    is_playing = false;
    dead_menu_index = 0;
    audio_stop_all();
    with (obj_note) instance_destroy();
}

if (is_dead) {
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    if (point_in_rectangle(mx, my, 510, 350, 1090, 495)) { dead_menu_index = 0; }
    if (point_in_rectangle(mx, my, 510, 535, 1090, 677)) { dead_menu_index = 1; }

    if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) {
        dead_menu_index -= 1;
        if (dead_menu_index < 0) dead_menu_index = 1;
    }
    if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) {
        dead_menu_index += 1;
        if (dead_menu_index > 1) dead_menu_index = 0;
    }

    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)) {
        if (dead_menu_index == 0) {
            audio_stop_all();
            with (obj_note) instance_destroy();
            room_restart();
        } else {
            audio_stop_all();
            with (obj_note) instance_destroy();
            var transition = instance_create_depth(0, 0, -9999, obj_transition);
			transition.target_room = select_r;
        }
    }
    exit;
}

// ==========================================
//  1. ЗАПУСК ИГРЫ НА ENTER
// ==========================================
if (keyboard_check_pressed(vk_enter) && !is_playing) {
    is_playing = true;
    timer = -global.offset; // Таймер уходит в минус на время полета
    current_note_index = 0;
    music_started = false;
}

// ==========================================
//  2. СПАВН НОТ И ЛОГИКА ТАЙМЕРА
// ==========================================
if (is_playing) {
    timer += delta_time / 1000;

    // Включаем трек строго на нулевой миллисекунде трека
    if (timer >= 0 && !music_started) {
        if (audio_exists(the_legend_first_enc)) {
            audio_play_sound(the_legend_first_enc, 10, false); 
        }
        music_started = true;
    }

    // Цикл для мгновенного спавна аккордов
    while (current_note_index < array_length(current_level)) {
        var next_note = current_level[current_note_index];
        var spawn_time = (next_note.hit_time + track_offset) - global.offset;
        
        if (timer >= spawn_time) {
            var inst = instance_create_depth(global.lane_x[next_note.lane], -100, -10, obj_note);
            inst.lane = next_note.lane;
            inst.dur = next_note.dur; 
            current_note_index++;
        } else {
            break; 
        }
    }
}

// ==========================================
//  3. ПРОВЕРКА НАЖАТИЙ КНОПОК РИТМ-ИГРЫ
// ==========================================
if (is_playing && !is_dead) {
   var check_input = function(key_to_check, expected_lane) {
    
    // 1. НАЖАЛИ КНОПКУ
    if (keyboard_check_pressed(key_to_check)) {
        var closest_dist = 9999;
        var closest_note = noone;
        var caught_body = false; // Флажок: поймали ли мы слайдер за тело

        with (obj_note) {
            if (lane == expected_lane && !is_held) {
                
                // Проверяем расстояние от головы до кнопки
                var dist = abs(y - global.hit_y);
                
                // Проверяем, находится ли тело слайдера прямо сейчас на кнопке
                var is_body_hittable = (dur > 0 && y > global.hit_y && tail_y < global.hit_y);

                if (is_body_hittable) {
                    // Если тело слайдера на кнопке — это наш приоритет!
                    closest_note = id;
                    caught_body = true;
                } else if (!caught_body && dist < closest_dist && dist <= 100) {
                    // Иначе ищем обычную ноту (или голову), которая близко к кнопке
                    closest_dist = dist;
                    closest_note = id;
                }
            }
        }

        if (closest_note != noone) {
            if (caught_body) {
                // -> ПОЙМАЛИ СЛАЙДЕР ЗА ТЕЛО (Late Catch)
                hp = min(hp + 2, max_hp); // Даем очки как за "Хорошо"
                combo += 1;
                closest_note.is_held = true; 
                // Голова ноты сама "прыгнет" обратно на кнопку благодаря коду в obj_note!
            } else {
                // -> ОБЫЧНАЯ ЛОГИКА (Голова)
                if (closest_dist <= 25) {
                    hp = min(hp + 5, max_hp);
                    combo += 1;
                    if (closest_note.dur == 0) instance_destroy(closest_note);
                    else closest_note.is_held = true;
                }
                else if (closest_dist <= 65) {
                    hp = min(hp + 2, max_hp);
                    combo += 1;
                    if (closest_note.dur == 0) instance_destroy(closest_note);
                    else closest_note.is_held = true;
                }
                else if (closest_dist <= 100) {
                    hp -= 10;
                    combo = 0;
                    instance_destroy(closest_note);
                }
            }
        }
    }

    // 2. ОТПУСТИЛИ КНОПКУ (Сорвали слайдер)
    if (keyboard_check_released(key_to_check)) {
        with (obj_note) {
            if (lane == expected_lane && is_held) {
                if (tail_y < global.hit_y - 20) {
                    obj_controller.hp -= 10;
                    obj_controller.combo = 0;
                    instance_destroy();
                }
            }
        }
    }
}

    check_input(vk_left, 0);
    check_input(vk_down, 1);
    check_input(vk_up, 2);
    check_input(vk_right, 3);
    
    if (combo > max_combo) {
        max_combo = combo;
    }
}


var i = 0;
with (obj_click_zone) {
    global.lane_x[i] = x;
    global.hit_y = y;
    i++;
}
array_sort(global.lane_x, true);

// Вычисляем ИДЕАЛЬНУЮ скорость падения под любой оффсет в реальном времени
var distance = global.hit_y - (-100); 
global.note_speed = distance / (global.offset / 1000 * 60);