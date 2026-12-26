function wrap(_val, _min, _max){
	if _val > _max return _min;
	else if _val < _min return _max;
	else return _val;
}

function draw_rectangle_center(_x, _y, _width, _height, _outline, _color, _alpha){
	var _old_color = draw_get_color();
	var _old_alpha = draw_get_alpha();
	
	draw_set_color(_color);
	draw_set_alpha(_alpha);
	
	draw_rectangle(_x - _width / 2, _y - _height / 2, _x + _width / 2, _y + _height / 2, _outline);
	
	draw_set_color(_old_color);
	draw_set_alpha(_old_alpha);
}

function background_set_sprite(_arr) {
    if (is_undefined(_arr)) return;
    if (!is_array(_arr)) _arr = [_arr];
    if (array_length(_arr) == 0) return;

    var _lay_id = layer_get_id("Background");
    var _back_id = layer_background_get_id(_lay_id);
    if (_back_id == -1) return;

    var _bg_name = is_array(_arr) ? _arr[0] : _arr;
    var _spr = is_string(_bg_name) ? asset_get_index(_bg_name) : _bg_name;

    if (sprite_exists(_spr)) {
        layer_background_sprite(_back_id, _spr);
    } else {
        show_debug_message("Background sprite not found: " + string(_bg_name));
    }
}
function action_get_player_input(_arr) {
    if (!is_array(_arr) || array_length(_arr) == 0) return;

    var _var_name = string(_arr[0]);
    with (obj_control) {
        input_active = true;
        input_var_name = _var_name;
        input_buffer = "";
        keyboard_string = "";
    }
}

function chatterbox_update(){
	node = ChatterboxGetCurrent(chatterbox);
	text = ChatterboxGetContent(chatterbox, 0);
}

