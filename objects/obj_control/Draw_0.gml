/// @desc Draw sprites, text and options

draw_set_font(fnt_bagel);
draw_set_valign(fa_middle);

var _margin_text = 128;
var _y_offset = 350;

if (IsChatterbox(chatterbox) && text != undefined)
{
    var _speaker = ChatterboxGetContentSpeaker(chatterbox, 0);
    var _names = struct_get_names(characters);

    for (var i = 0; i < array_length(_names); i++)
    {
        var _c = characters[$ _names[i]];
        if (_c.alpha > 0.01)
        {
var _is_char_speaking = false;
if (_speaker == _c.speaker_name) {
    _is_char_speaking = true;
} else if (_speaker == "Nar" || _speaker == "Narrator" || _speaker == "") {
    _is_char_speaking = (string_pos(_c.speaker_name, text) > 0);
}

            draw_sprite_ext(
                _c.sprite,
                _c.frame,
                _c.x,
                room_height + _y_offset,
                size[_is_char_speaking],
                size[_is_char_speaking],
                0,
                color[_is_char_speaking],
                _c.alpha
            );
        }
    }

    // Dialogue box
    var _yy = room_height - (_margin_text / 2);
    draw_rectangle_center(room_width / 2, _yy, room_width, _margin_text, false, c_black, 0.5);

  // Dialogue text
var _is_centered = (string_pos("[fa_center]", text) > 0);
var _text_x = _is_centered ? (room_width / 2) : _margin_text;

var _display_text = text;
if (string_starts_with(_display_text, "Nar: ")) _display_text = string_delete(_display_text, 1, 5);
else if (string_starts_with(_display_text, "Narrator: ")) _display_text = string_delete(_display_text, 1, 10);

scribble(text)
    .starting_format("fnt_bagel", c_white)
    .align(_is_centered ? fa_center : fa_left, fa_middle)
    .wrap(room_width - (_margin_text * 2))
    .draw(_text_x, _yy);

	
if (input_active) {
    var _box_w = room_width * 0.6;
    var _box_h = 64;
    var _box_x = room_width * 0.5;
    var _box_y = room_height - _margin_text - 90;
    var _cursor = ((current_time div 500) mod 2 == 0) ? "|" : "";

    draw_rectangle_center(_box_x, _box_y, _box_w, _box_h, false, c_black, 0.8);
    draw_rectangle_center(_box_x, _box_y, _box_w, _box_h, true, c_white, 1);

    scribble("Name: " + input_buffer + _cursor)
        .starting_format("fnt_bagel", c_white)
        .align(fa_left, fa_middle)
        .wrap(_box_w - 32)
        .draw(_box_x - (_box_w * 0.5) + 16, _box_y);
}

if (typing_active)
{
    draw_set_halign(fa_center);
    draw_rectangle_center(room_width / 2, room_height / 2, 500, 110, false, c_black, 0.8);
    draw_text(room_width / 2, room_height / 2 - 15, typing_text + "|");
    draw_text(room_width / 2, room_height / 2 + 25, "(Press Enter)");
}


    // Options
    if (ChatterboxGetOptionCount(chatterbox))
    {
        draw_set_halign(fa_center);

        var _width = 400;
        var _height = 64;

        for (var i = 0; i < ChatterboxGetOptionCount(chatterbox); i++)
        {
            if (ChatterboxGetOptionConditionBool(chatterbox, i))
            {
                var _xx = room_width / 2;
                _yy = (room_height / 6) * (i + 2);

                draw_rectangle_center(_xx, _yy, _width, _height, false, c_black, 0.5);

                var _icon = (option_index == i) ? "> " : "";
                var _option = ChatterboxGetOption(chatterbox, i);

                draw_text(_xx, _yy, _icon + _option);
            }
        }
    }
}
