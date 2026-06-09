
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

if (is_paused) {
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    // Настрой координаты под свой рисунок паузы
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
            room_goto(setting_r); // Или room_restart();
        }
        else if (pause_menu_index == 2) {
            audio_stop_all();
            instance_activate_all();
            with (obj_note) instance_destroy();
            room_goto(select_r);
        }
    }
    exit;
}

// --- 2. ПОБЕДА ---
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

// --- 3. СМЕРТЬ ---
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

    // Настрой координаты под свой рисунок смерти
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
            room_goto(select_r);
        }
    }
    exit;
}

// --- 4. ЗАПУСК ИГРЫ ---
if (keyboard_check_pressed(vk_enter) && !is_playing) {
    is_playing = true;
    current_note_index = 0;
    music_started = false;

    var i = 0;
    with (obj_click_zone) {
        global.lane_x[i] = x;
        global.hit_y = y;
        i++;
    }
    array_sort(global.lane_x, true);

    var start_y = -100;
    var distance = global.hit_y - start_y;
    var frames_to_fall = (global.offset / 1000) * 60;
    global.note_speed = distance / frames_to_fall;

    timer = -global.offset;
}

// --- 5. СПАВН НОТ ---
if (is_playing) {
    timer += delta_time / 1000;

    if (timer >= 0 && !music_started) {
        // Твой трек
        if (audio_exists(the_legend_first_enc)) {
            audio_play_sound(the_legend_first_enc, 10, false);
        }
        music_started = true;
    }

    if (current_note_index < array_length(current_level)) {
        var next_note = current_level[current_note_index];
        var spawn_time = next_note.hit_time - global.offset;

        if (timer >= spawn_time) {
            var inst = instance_create_depth(global.lane_x[next_note.lane], -100, -10, obj_note);
            inst.lane = next_note.lane;
            inst.dur = next_note.dur;
            current_note_index++;
        }
    }
}

// --- 6. ПРОВЕРКА НАЖАТИЙ ---
if (is_playing && !is_dead) {
    var check_input = function(key_to_check, expected_lane) {
        if (keyboard_check_pressed(key_to_check)) {
            var closest_dist = 9999;
            var closest_note = noone;

            with (obj_note) {
                if (lane == expected_lane && !is_held) {
                    var dist = abs(y - global.hit_y);
                    if (dist < closest_dist) {
                        closest_dist = dist;
                        closest_note = id;
                    }
                }
            }

            if (closest_note != noone) {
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
    
    // Запись макс. комбо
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