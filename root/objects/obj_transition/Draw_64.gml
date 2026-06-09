// Узнаем точные размеры экрана игрока
var w = display_get_gui_width();
var h = display_get_gui_height();

// Рисуем черный квадрат поверх всего
draw_set_color(c_black);
draw_set_alpha(alpha);
draw_rectangle(0, 0, w, h, false);

// Обязательно сбрасываем прозрачность обратно, чтобы не сломать отрисовку других объектов!
draw_set_alpha(1);