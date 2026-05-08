if (is_dead) {
    if (keyboard_check_pressed(vk_enter)) {
        audio_stop_all(); 
        room_restart();
    }
    exit;
}

if (keyboard_check_pressed(vk_enter) && !is_playing) {
    is_playing = true;
    timer = 0;
    current_note_index = 0;
    audio_play_sound(snd_music, 10, false); 
}

if (is_playing) {
    timer += delta_time / 1000;

    if (current_note_index < array_length(current_level)) {
        var next_note = current_level[current_note_index];
        if (timer >= next_note.t) {
            var inst = instance_create_layer(0, 0, "Instances", obj_note);
            inst.dir = next_note.d;
            current_note_index++;
        }
    }
}

if (hp <= 0 && !is_dead) {
    is_dead = true;
    is_playing = false;
    audio_stop_all();
    
    // Останавливаем все летящие ноты (чтобы они не летели дальше)
    with (obj_note) {
        speed = 0;
    }
}