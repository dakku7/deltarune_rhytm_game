if (state == 0) {
    // УХОДИМ В ТЕМНОТУ
    alpha += fade_speed;
    
    // Как только экран стал полностью черным
    if (alpha >= 1) {
        alpha = 1;
        
        // ЗАЩИТА: Переходим, только если комната реально существует
        if (target_room != noone) {
            room_goto(target_room); 
        }
        
        state = 1; // Меняем состояние на осветление
    }
} else if (state == 1) {
    // ВЫХОДИМ ИЗ ТЕМНОТЫ
    alpha -= fade_speed;
    
    // Как только экран снова стал полностью прозрачным
    if (alpha <= 0) {
        instance_destroy(); // Удаляем объект перехода
    }
}