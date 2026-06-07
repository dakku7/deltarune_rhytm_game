// 1. Проверяем, чем управляет игрок
if (mouse_x != last_mouse_x || mouse_y != last_mouse_y) {
    using_mouse = true;
}
if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("W")) || keyboard_check_pressed(ord("S"))) {
    using_mouse = false;
    if (menu_index == -1) menu_index = 0; // Возвращаем сердце на Start при нажатии
}

last_mouse_x = mouse_x;
last_mouse_y = mouse_y;

// 2. ЛОГИКА МЫШКИ
if (using_mouse) {
    var is_hovering = false;
    with (obj_button) {
        if (position_meeting(mouse_x, mouse_y, id)) {
            obj_menu.menu_index = my_index;
            is_hovering = true;
        }
    }
    
    // Если мышка ушла с кнопок в пустоту - прячем сердце
    if (!is_hovering) {
        menu_index = -1;
    }
}

// 3. ЛОГИКА КЛАВИАТУРЫ
if (!using_mouse) {
    if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) {
        menu_index -= 1;
    }
    if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) {
        menu_index += 1;
    }
    
    // Зацикливание меню (от 0 до 1)
    if (menu_index < 0) menu_index = 1;
    if (menu_index > 1) menu_index = 0;
}

// 4. ВЫБОР И ВЫХОД
// Кликать можно ТОЛЬКО если сердце активно (мы навели на кнопку)
if (menu_index != -1) {
    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)) {
        if (menu_index == 0) {
            room_goto(Room1);
        } else if (menu_index == 1) {
            show_debug_message("Настройки");
        }
    }
}

if (keyboard_check_pressed(vk_escape)) {
    game_end();
}