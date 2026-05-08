draw_set_color(c_white);
draw_text(20, 20, "HP: " + string(hp));
draw_text(20, 40, "COMBO: " + string(combo));

if (is_dead) {
  
    draw_set_alpha(0.7);
    draw_set_color(c_black);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1.0);
    draw_set_color(c_red);
    draw_set_halign(fa_center); 
    draw_set_valign(fa_middle);
    
    var gui_w = display_get_gui_width();
    var gui_h = display_get_gui_height();
    
    draw_text_transformed(gui_w/2, gui_h/2, "GAME OVER", 3, 3, 0);
    draw_set_color(c_white);
    draw_text(gui_w/2, gui_h/2 + 60, "restart - enter");
    
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}