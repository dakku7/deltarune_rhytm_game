
if (my_lane == -1 && variable_global_exists("lane_x")) {
    for (var i = 0; i < array_length(global.lane_x); i++) {
        if (x == global.lane_x[i]) {
            my_lane = i;
        }
    }
}

// 2. Проверяем нажатие ИМЕННО для этой дорожки
var is_pressed = false;

if (my_lane == 0 && keyboard_check(vk_left))  is_pressed = true;
if (my_lane == 1 && keyboard_check(vk_down))  is_pressed = true;
if (my_lane == 2 && keyboard_check(vk_up))    is_pressed = true;
if (my_lane == 3 && keyboard_check(vk_right)) is_pressed = true;

// 3. Анимация нажатия (сжимаем и делаем серой)
if (is_pressed) {
    image_xscale = base_scale * 0.9;
    image_yscale = base_scale * 0.9;
    image_blend = c_ltgray; 
} else {
    // Возвращаем как было
    image_xscale = base_scale;
    image_yscale = base_scale;
    image_blend = c_white;
}