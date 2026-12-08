function action_shift_left() {
    var data = obj_demo.demo_palette.data[obj_demo.demo_palette_index];
    operation_shift_left(data);
    obj_demo.demo_palette.Refresh();
}

function action_shift_right() {
    var data = obj_demo.demo_palette.data[obj_demo.demo_palette_index];
    operation_shift_right(data);
    obj_demo.demo_palette.Refresh();
}