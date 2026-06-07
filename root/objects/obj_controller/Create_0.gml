/*song_once_upon_a_time = [
    { t: 902 - offset,  d: 3, type: 2 }, 
    { t: 1819 - offset, d: 3, type: 2 }, 
    { t: 3654 - offset, d: 1 }, 
    { t: 4572 - offset, d: 2 }, 
    { t: 5473 - offset, d: 0 }, 
    { t: 7308 - offset, d: 0 },
	{ t: 8226 - offset, d: 0 },
	{ t: 9143 - offset, d: 0 },
	{ t: 10061 - offset, d: 0 },
	{ t: 10978 - offset, d: 0 },
	{ t: 11895 - offset, d: 0 },
	{ t: 12797 - offset, d: 0 },
	{ t: 14645 - offset, d: 0 },
	{ t: 15586 - offset, d: 0 },

	
];
*/

timer = 0;
current_note_index = 0;
is_playing = false;
is_dead = false;

hp = 100;
max_hp = 100;
combo = 0;

global.lane_x = []; 
global.hit_y = 0;   

var i = 0;
with (obj_click_zone) {
    global.lane_x[i] = x;
    global.hit_y = y; 
    i++;
}
array_sort(global.lane_x, true);

global.note_speed = 6; 

// Время (в миллисекундах), за которое нота долетает от верха до кнопок.
// У нас это примерно 1500-2000 мс.
global.offset = 2000; 

// ПИШЕМ ТОЧНОЕ ВРЕМЯ УДАРА (hit_time)!
// ВАЖНО: Время первого удара должно быть БОЛЬШЕ, чем offset.
// Если offset = 2000, первая нота должна звучать в песне не раньше 2-й секунды.
song_test = [
    { hit_time: 2500, lane: 0, dur: 7000 },   // Удар ровно на 2.5 сек
    { hit_time: 3000, lane: 1, dur: 0 },   // Удар ровно на 3.0 сек
    { hit_time: 3500, lane: 2, dur: 2000}, // Слайдер на 3.5 сек
    { hit_time: 5000, lane: 3, dur: 0 }    // Удар на 5.0 сек
];

current_level = song_test;


// Выход из геймплея обратно в меню на ESC
if (keyboard_check_pressed(vk_escape)) {
    audio_stop_all(); // Останавливаем музыку песни
    room_goto(rm_menu); // Возвращаемся в комнату меню
}