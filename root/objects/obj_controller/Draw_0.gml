draw_set_color(c_black);
draw_set_alpha(bg_dim_alpha);

if (array_length(global.lane_x) >= 4) {
    var lane_left = global.lane_x[0] - 40;
    var lane_right = global.lane_x[3] + 40;

    draw_rectangle(0, 0, lane_left, room_height, false);
    draw_rectangle(lane_right, 0, room_width, room_height, false);
}

draw_set_alpha(1.0);
draw_set_color(c_white);