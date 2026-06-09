timer = 0;
current_note_index = 0;
is_playing = false;
is_dead = false;
music_started = false;

hp = 100;
max_hp = 100;
combo = 0;
max_combo = 0;

is_paused = false;
pause_menu_index = 0;
game_won = false;
dead_menu_index = 0;
bg_dim_alpha = 0.6;

global.lane_x = [];
global.hit_y = 0;
global.note_speed = 6;
global.offset = 2000; // Можешь уменьшить для скорости, например, 1200

// ТВОИ ПЕСНИ (Скопируй сюда свои большие массивы нот)


// Какую песню запускаем
current_level = song_test;

level_1_song = [
 {hit_time: 469, lane: 2, dur: 0},
    {hit_time: 711, lane: 2, dur: 0},
    {hit_time: 1035, lane: 2, dur: 0},
    {hit_time: 1277, lane: 2, dur: 0},
    {hit_time: 1601, lane: 2, dur: 0},
    {hit_time: 2167, lane: 2, dur: 0},
    {hit_time: 2490, lane: 2, dur: 0},
    {hit_time: 2814, lane: 2, dur: 0},
    {hit_time: 3056, lane: 2, dur: 0},
    {hit_time: 3299, lane: 2, dur: 0},
    {hit_time: 4512, lane: 2, dur: 0},
    {hit_time: 5078, lane: 2, dur: 0},
    {hit_time: 5401, lane: 2, dur: 0},
    {hit_time: 5644, lane: 2, dur: 0},
    {hit_time: 5887, lane: 2, dur: 0},
    {hit_time: 6210, lane: 2, dur: 0},
    {hit_time: 6776, lane: 2, dur: 0},
    {hit_time: 7342, lane: 2, dur: 0},
    {hit_time: 7908, lane: 2, dur: 0},
    {hit_time: 9040, lane: 2, dur: 0},
    {hit_time: 9606, lane: 2, dur: 0},
    {hit_time: 10172, lane: 2, dur: 0},
    {hit_time: 10738, lane: 2, dur: 0},
    {hit_time: 11385, lane: 2, dur: 0},
    {hit_time: 11951, lane: 2, dur: 0},
    {hit_time: 12517, lane: 2, dur: 0},
    {hit_time: 13083, lane: 2, dur: 0},
    {hit_time: 13649, lane: 2, dur: 0},
    {hit_time: 14781, lane: 2, dur: 0},
    {hit_time: 15348, lane: 2, dur: 0},
    {hit_time: 15914, lane: 2, dur: 0},
    {hit_time: 17127, lane: 2, dur: 0},
    {hit_time: 17693, lane: 2, dur: 0},
    {hit_time: 18178, lane: 2, dur: 0},
    {hit_time: 19391, lane: 2, dur: 0},
    {hit_time: 19957, lane: 2, dur: 0},
    {hit_time: 20604, lane: 2, dur: 0},
    {hit_time: 21817, lane: 2, dur: 0},
    {hit_time: 22383, lane: 2, dur: 0},
    {hit_time: 22949, lane: 2, dur: 0}
];
