// --- ТАЙМЕРЫ И ИГРОВЫЕ СОСТОЯНИЯ ---
timer = 0;
current_note_index = 0;
is_playing = false;
is_dead = false;
music_started = false;

// --- ХАРАКТЕРИСТИКИ ИГРОКА ---
hp = 100;
max_hp = 100;
combo = 0;
max_combo = 0;

// --- ИНТЕРФЕЙС И МЕНЮ ---
is_paused = false;
pause_menu_index = 0;
game_won = false;
dead_menu_index = 0;
bg_dim_alpha = 0.6;

// --- НАСТРОЙКИ СКОРОСТИ И СИНХРОНИЗАЦИИ ---
global.lane_x = [];
global.hit_y = 0;
global.note_speed = 0; // Рассчитывается автоматически в Step

// --- ТВОИ НАСТРОЙКИ СКОРОСТИ И СДВИГА ИЗ OSU! ---
global.offset = 2000;  // Скорость полета нот
track_offset = 1000;   // Синхронизация звука

// ==========================================
//  ТВОЙ МАССИВ НОТ (КАРТА УРОВНЯ)
// ==========================================
level_1_song = [
    {hit_time: 469, lane: 0, dur: 0},
    {hit_time: 711, lane: 1, dur: 0},
    {hit_time: 1035, lane: 2, dur: 0},
    {hit_time: 1277, lane: 3, dur: 0},
    {hit_time: 1601, lane: 0, dur: 0},
    {hit_time: 2167, lane: 3, dur: 0},
    {hit_time: 2490, lane: 3, dur: 0},
    {hit_time: 2814, lane: 0, dur: 0},
    {hit_time: 3056, lane: 0, dur: 0},
    {hit_time: 3299, lane: 1, dur: 500},
    {hit_time: 4512, lane: 2, dur: 0},
    {hit_time: 5078, lane: 1, dur: 0},
    {hit_time: 5401, lane: 2, dur: 0},
    {hit_time: 5644, lane: 1, dur: 0},
    {hit_time: 5887, lane: 2, dur: 0},
    {hit_time: 6210, lane: 3, dur: 0},
    {hit_time: 6776, lane: 0, dur: 0},
    {hit_time: 6776, lane: 1, dur: 0},
    {hit_time: 7342, lane: 1, dur: 0},
    {hit_time: 7342, lane: 3, dur: 0},
    {hit_time: 7908, lane: 0, dur: 1000},
    {hit_time: 7908, lane: 1, dur: 1000},
      
    {hit_time: 9040, lane: 0, dur: 0},
    {hit_time: 9040, lane: 1, dur: 0},
    {hit_time: 9040, lane: 2, dur: 0},
    
    {hit_time: 9606, lane: 1, dur: 0},
    {hit_time: 9606, lane: 2, dur: 0},
    {hit_time: 9606, lane: 3, dur: 0},
    
    {hit_time: 10172, lane: 0, dur: 0},
    {hit_time: 10172, lane: 1, dur: 0},
    {hit_time: 10172, lane: 2, dur: 0},
    
    {hit_time: 10738, lane: 1, dur: 0},
    {hit_time: 10738, lane: 2, dur: 0},
    {hit_time: 10738, lane: 3, dur: 0},
    
    {hit_time: 11385, lane: 0, dur: 0},
    {hit_time: 11951, lane: 3, dur: 0},
    {hit_time: 12517, lane: 0, dur: 0},
    {hit_time: 13083, lane: 3, dur: 0},
    {hit_time: 13649, lane: 2, dur: 1000},
    
    {hit_time: 14781, lane: 0, dur: 0},
    {hit_time: 14781, lane: 1, dur: 0},
    
    {hit_time: 15348, lane: 1, dur: 0},
    {hit_time: 15348, lane: 3, dur: 0},
      
    {hit_time: 15914, lane: 0, dur: 1000},
    {hit_time: 15914, lane: 1, dur: 1000},
    
    {hit_time: 17127, lane: 1, dur: 0},
    {hit_time: 17127, lane: 3, dur: 0},
    
    {hit_time: 17693, lane: 0, dur: 0},
    {hit_time: 17693, lane: 1, dur: 0},

    {hit_time: 18178, lane: 1, dur: 1000},
    {hit_time: 18178, lane: 3, dur: 1000},
    
    {hit_time: 19391, lane: 0, dur: 0},
    {hit_time: 19391, lane: 1, dur: 0},
    {hit_time: 19391, lane: 2, dur: 0},
     
    {hit_time: 19957, lane: 1, dur: 0},
    {hit_time: 19957, lane: 2, dur: 0},
    {hit_time: 19957, lane: 3, dur: 0},
    
    {hit_time: 20604, lane: 0, dur: 1000},
    {hit_time: 20604, lane: 1, dur: 1000},
    {hit_time: 20604, lane: 2, dur: 1000},
    
    {hit_time: 21817, lane: 1, dur: 0},
    {hit_time: 21817, lane: 2, dur: 0},
    {hit_time: 21817, lane: 3, dur: 0},
    
    {hit_time: 22383, lane: 0, dur: 0},
    {hit_time: 22383, lane: 1, dur: 0},
    {hit_time: 22383, lane: 2, dur: 0},
    
    {hit_time: 22949, lane: 1, dur: 2000},
    {hit_time: 22949, lane: 2, dur: 2000},
    {hit_time: 22949, lane: 3, dur: 2000}
];

current_level = level_1_song;