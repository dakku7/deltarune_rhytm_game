if (is_dead) {
    draw_set_color(c_white);
    draw_text(50, 50, "GAME OVER (Нажми ENTER)");
    exit;
}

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

