// Вычисляем, какая это дорожка (0, 1, 2 или 3)
var my_lane = -1;
for (var i = 0; i < 4; i++) {
    // Проверяем, существует ли массив, чтобы игра не крашилась на старте
    if (variable_global_exists("lane_x") && array_length(global.lane_x) > i) {
        if (x == global.lane_x[i]) my_lane = i;
    }
}

// Проверяем кнопки в зависимости от дорожки
var is_pressed = false;

if (my_lane == 0 && keyboard_check(vk_left))  is_pressed = true;
if (my_lane == 1 && keyboard_check(vk_down))  is_pressed = true;
if (my_lane == 2 && keyboard_check(vk_up))    is_pressed = true;
if (my_lane == 3 && keyboard_check(vk_right)) is_pressed = true;

// Анимация нажатия
if (is_pressed) {
    image_xscale = base_scale * 0.9;
    image_yscale = base_scale * 0.9;
    image_blend = c_ltgray; 
} else {
    image_xscale = base_scale;
    image_yscale = base_scale;
    image_blend = c_white;
}
