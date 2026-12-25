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
	
	draw_rectangle(_x - _width / 2, _y - _height / 2, _x + width / 2, _y + height / 2, _outline);
	
	draw_set_color(_old_color);
	draw_set_alpha(_old_alpha);
}

function background_set_sprite(_arr) {
    var _lay_id = layer_get_id("Background");
    var _back_id = layer_background_get_id(_lay_id);
    
    var _bg_name = _arr[0]; 
    
    var _spr = asset_get_index(_bg_name);
    
    if (sprite_exists(_spr)) {
        layer_background_sprite(_back_id, _spr);
    } else {
        show_debug_message("Background sprite not found: " + string(_bg_name));
    }
}

function chatterbox_update(){
	node = ChatterboxGetCurrent(chatterbox);
	text = ChatterboxGetContent(chatterbox, 0);
}

