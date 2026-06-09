if (!is_paused && !is_dead && !game_won && is_playing) {
    var bar_x = 35; 
    var bar_y = 50; 
    var draw_hp = clamp(hp, 0, max_hp);
    var offset_x = 10; 
    var offset_y = 20; 

    var fill_max_width = sprite_get_width(hp_bar_main); 
    var current_width = (draw_hp / max_hp) * fill_max_width; 

    draw_sprite_part(
        hp_bar_main, 0,       
        0, 0,                 
        current_width,        
        sprite_get_height(hp_bar_main), 
        bar_x + offset_x,     
        bar_y + offset_y      
    );
    draw_sprite(hp_bar_1, 0, bar_x, bar_y);

    if (combo > -1) {
		draw_set_font(undetale_orig);
		
		var combo_x = 35;
        var combo_y = 750;
		
        draw_set_color(c_white);
        draw_text(combo_x, combo_y + 50, "x" + string(combo));
    }
}

// --- 1. ЗАГЛУШКА СТАРТА ---
if (!is_playing && !is_dead && !game_won) {
	draw_sprite(start,0,0,0);
}

// --- 2. МЕНЮ ПАУЗЫ ---
// --- 2. МЕНЮ ПАУЗЫ ---
if (is_paused) {
    // 1. СНАЧАЛА рисуем черную заслонку (чтобы закрыть саму игру на фоне)
    draw_set_color(c_black);
    draw_set_alpha(0.8);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1.0); // Сбрасываем прозрачность
    
    // 2. И ТОЛЬКО ПОТОМ рисуем твой фон паузы поверх темноты!
    draw_sprite(spr_pause_bg, 0, 0, 0); 

    var heart_x = 615; 
    var heart_y = 0;
    if (pause_menu_index == 0) heart_y = 315; 
    if (pause_menu_index == 1) heart_y = 525; 
    if (pause_menu_index == 2) heart_y = 725; 
    
    draw_sprite(spr_heart, 0, heart_x, heart_y);

    draw_rectangle(515, 245, 1090, 390, true);
    draw_rectangle(515, 455, 1090, 600, true); 
    draw_rectangle(515, 660, 1090, 808, true); 
   
}

// --- 3. ЭКРАН ПОБЕДЫ ---
if (game_won) {
    draw_set_color(c_black);
    draw_set_alpha(0.75);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1.0);
    
	draw_set_font(undetale_orig);
	
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    
    var center_x = display_get_gui_width() / 2;
    var center_y = display_get_gui_height() / 2;
    
    draw_text_transformed(center_x, center_y - 80, "MAP COMPLETED", 1.5, 1.5, 0); 
    draw_set_color(c_yellow);
    draw_text(center_x, center_y, "MAX COMBO: " + string(max_combo));
    
    draw_set_color(c_gray);
    draw_text(center_x, center_y + 80, "[ Нажми ENTER, чтобы выйти ]");
    
    draw_set_halign(fa_left);
    draw_set_color(c_white);
}

// --- 4. МЕНЮ СМЕРТИ ---
if (is_dead) {
    // Вставь сюда свой фон смерти:
    draw_sprite(died, 0, 0, 0); 
    
    var heart_x = 600;
    var heart_y = 0;
    if (dead_menu_index == 0) heart_y = 425; 
    if (dead_menu_index == 1) heart_y = 605; 
    
    draw_sprite(spr_heart, 0, heart_x, heart_y);
	
	draw_rectangle(510, 350, 1090, 495, true);
    draw_rectangle(510, 535, 1090, 677, true); 

}