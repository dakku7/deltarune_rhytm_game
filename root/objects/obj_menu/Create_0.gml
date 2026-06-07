menu_index = -1; // -1 значит "сердце спрятано"

// Для отслеживания мыши
last_mouse_x = mouse_x;
last_mouse_y = mouse_y;
using_mouse = true; // Считаем, что изначально игрок на мышке

// Автоматически раздаем индексы кнопкам (чтобы не было двух сердец)
var b1 = instance_find(obj_button, 0);
var b2 = instance_find(obj_button, 1);

if (b1 != noone && b2 != noone) {
    if (b1.y < b2.y) {
        b1.my_index = 0;
        b2.my_index = 1;
    } else {
        b1.my_index = 1;
        b2.my_index = 0;
    }
}