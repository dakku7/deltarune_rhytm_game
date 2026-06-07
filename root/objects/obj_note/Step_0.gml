if (!initialized) {
    initialized = true;
    
	image_speed = 0; 
    image_index = 0;
	
    // Масштабируем спрайт ноты под размер дорожек
    image_xscale = 2.921875;
    image_yscale = 2.921875;
    
    // Если это длинная нота, вычисляем длину луча в пикселях
    if (dur > 0) {
        // Формула: (длительность в сек) * 60 кадров * скорость
        var length_in_pixels = (dur / 1000) * 60 * global.note_speed;
        tail_y = y - length_in_pixels; // Хвост находится выше головы
    } else {
        tail_y = y;
    }
}

// Логика движения
if (!is_held) {
    // Обычное падение вниз
    y += global.note_speed;
    tail_y += global.note_speed;
} else {
    // Если слайдер зажат — голова стоит на месте зоны удара, а хвост продолжает ехать вниз
    y = global.hit_y;
    tail_y += global.note_speed;
    
    // Восполняем ХП по чуть-чуть за удержание
    obj_controller.hp = min(obj_controller.hp + 0.1, obj_controller.max_hp);
    
    // Если хвост доехал до зоны удара — слайдер завершен успешно!
    if (tail_y >= y) {
        obj_controller.combo += 1;
        instance_destroy();
    }
}

// Автоматический промах (если улетела ниже кругов на 50 пикселей)
if (!is_held && y > global.hit_y + 50) {
    obj_controller.hp -= 10;
    obj_controller.combo = 0;
    show_debug_message("ПРОМАХ!");
    instance_destroy();
}