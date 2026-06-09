// 1. ОТРИСОВКА ХВОСТА СЛАЙДЕРА
if (dur > 0) {
    var slider_height = y - tail_y;
    var desired_width = 60; // Твоя фиксированная ширина
    var draw_x = x - (desired_width / 2);
    
    draw_sprite_stretched_ext(
        spr_slider_tail, 
        0, 
        draw_x, 
        tail_y, 
        desired_width, 
        slider_height, 
        c_white, 
        0.8
    );
}

// 2. ОТРИСОВКА САМОЙ НОТЫ (ГОЛОВЫ)
draw_self();