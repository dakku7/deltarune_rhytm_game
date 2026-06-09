
if (mouse_x != last_mouse_x || mouse_y != last_mouse_y) using_mouse = true;
// ВОЗВРАТ НА ESCAPE
if (keyboard_check_pressed(vk_escape)) {
    
    if (previous_room == noone) {
        // Если предшественника нет — закрываем игру
        game_end();
    } else {
        // Если предшественник есть — делаем плавный переход к нему
        if (!instance_exists(obj_transition)) {
            var transition = instance_create_depth(0, 0, -9999, obj_transition);
            transition.target_room = previous_room; 
        }
    }
}
if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("W")) || keyboard_check_pressed(ord("S"))) {
    using_mouse = false;
    if (menu_index == -1) menu_index = 0; 
}

last_mouse_x = mouse_x;
last_mouse_y = mouse_y;

// 1. ЛОГИКА МЫШКИ
if (using_mouse) {
    var is_hovering = false;
    with (obj_button) {
        if (position_meeting(mouse_x, mouse_y, id)) {
            obj_menu.menu_index = my_index;
            is_hovering = true;
        }
    }
    if (!is_hovering) menu_index = -1;
}

// 2. ЛОГИКА КЛАВИАТУРЫ
if (!using_mouse) {
    if (keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) {
        menu_index -= 1;
    }
    if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) {
        menu_index += 1;
    }
    
    // Умное зацикливание (работает и для 2 кнопок, и для 10)
    if (menu_index < 0) menu_index = button_count - 1;
    if (menu_index >= button_count) menu_index = 0;
}

// 3. ВЫБОР И ПЕРЕХОД ПО КОМНАТАМ
if (menu_index != -1) {
    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)) {
        
        // Ищем, какая кнопка сейчас выбрана
        var selected_btn = noone;
        with (obj_button) {
            if (my_index == obj_menu.menu_index) {
                selected_btn = id;
            }
        }
        
        // ПЛАВНЫЙ ПЕРЕХОД в комнату, которая записана в этой кнопке!
        if (selected_btn != noone && selected_btn.target_room != noone) {
            
            // Проверяем, что мы уже не начали переход (защита от двойного клика)
            if (!instance_exists(obj_transition)) {
                
                // Спавним объект перехода
                var transition = instance_create_depth(0, 0, -9999, obj_transition);
                
                // Передаем ему комнату из нашей кнопки
                transition.target_room = selected_btn.target_room; 
            }
        }
    }
}