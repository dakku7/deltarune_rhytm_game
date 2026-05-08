// Управление направлением щита
shield_dir = 1;

if (keyboard_check_pressed(vk_right)) { shield_dir = 1; target_angle = 0;   } // Ловим ноты СПРАВА
if (keyboard_check_pressed(vk_left))  { shield_dir = 0; target_angle = 180; } // Ловим ноты СЛЕВА
if (keyboard_check_pressed(vk_down))  { shield_dir = 3; target_angle = 270; } // Ловим ноты СНИЗУ
if (keyboard_check_pressed(vk_up))    { shield_dir = 2; target_angle = 90;  } // Ловим ноты СВЕРХУ

// Мгновенный поворот:
image_angle = target_angle;