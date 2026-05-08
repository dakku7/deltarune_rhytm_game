function check_hit(direction) {
    var hit = false;

    with (obj_note) {
        if (dir == direction) {

            // проверка: внутри квадрата?
            if (point_in_rectangle(x, y,
                room_width/2 - 50,
                room_height/2 - 50,
                room_width/2 + 50,
                room_height/2 + 50)) {

                show_debug_message("HIT!");
                instance_destroy(); // Уничтожает саму себя (эту конкретную ноту)
                hit = true;
                
                // ВАЖНО: Выходим из цикла with, чтобы не сбить другие ноты этим же нажатием
                break; 
            }
        }
    }

    if (!hit) {
        show_debug_message("MISS");
    }
}