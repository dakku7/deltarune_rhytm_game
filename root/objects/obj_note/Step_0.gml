// ==========================================
// ЛОГИКА ДВИЖЕНИЯ НОТЫ (ОБЪЕКТ: obj_note, СОБЫТИЕ: Step)
// ==========================================

if (!is_held) {
    // ОБЫЧНОЕ ПАДЕНИЕ: ЛЕТИМ ВНИЗ
    y += global.note_speed;
    
    // Если это длинная нота (слайдер), держим хвост выше головы
    if (dur > 0) {
        var distance = global.hit_y - (-100);
        var slider_height = (dur / global.offset) * distance;
        tail_y = y - slider_height; 
    } else {
        tail_y = y;
    }
} else {
    // СЛАЙДЕР ЗАЖАТ ИГРОКОМ
    y = global.hit_y; // Голова намертво прилипает к кнопке
    tail_y += global.note_speed; // Хвост продолжает ехать вниз
    
    // Если хвост полностью доехал до кнопки — слайдер успешно пройден!
    if (tail_y >= global.hit_y) {
        obj_controller.hp = min(obj_controller.hp + 5, obj_controller.max_hp);
        obj_controller.combo += 1;
        instance_destroy();
    }
}

// ==========================================
// ШТРАФ ЗА ПОЛНЫЙ ПРОПУСК НОТЫ ИЛИ СЛАЙДЕРА
// ==========================================
if (tail_y > room_height + 150) { 
    // Теперь штраф прилетает за ЛЮБУЮ пропущенную ноту (ведь мы проверяем tail_y)
    obj_controller.hp -= 10;
    obj_controller.combo = 0;
    instance_destroy();
}