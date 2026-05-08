timer = 0;
current_note_index = 0;
is_playing = false;
is_dead = false; 
hp = 100;
max_hp = 100;
combo = 0;


var offset = 1000; 

song_once_upon_a_time = [
    { t: 902 - offset,  d: 3 }, 
    { t: 1819 - offset, d: 3 }, 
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

current_level = song_once_upon_a_time;

current_level = song_once_upon_a_time;
// Устанавливаем текущий уровень
current_level = song_once_upon_a_time;