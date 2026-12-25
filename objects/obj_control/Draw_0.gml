/// @desc Draw sprites, text and options

draw_set_font(fnt_bagel);
draw_set_valign(fa_middle);

var _margin_text = 128;
var _y_offset = 350;

if (IsChatterbox(chatterbox) && text != undefined)
{
    var _speaker = ChatterboxGetContentSpeaker(chatterbox, 0);
    var _is_char_speaking = false;

    switch (_speaker) {
        case "Rei":
            if (current_char_frame < 0 || current_char_frame > 9) current_char_frame = 0;
            _is_char_speaking = true;
            break;
        case "Noel":
            if (current_char_frame < 10 || current_char_frame > 19) current_char_frame = 10;
            _is_char_speaking = true;
            break;
        case "Estelle":
            if (current_char_frame < 20 || current_char_frame > 36) current_char_frame = 20;
            _is_char_speaking = true;
            break;
    }

  
    if (current_char_frame != -1) {
        draw_sprite_ext(
            characters,
            current_char_frame,
            room_width / 2,
            room_height + _y_offset,
            size[_is_char_speaking],
            size[_is_char_speaking],
            0,
            color[_is_char_speaking],
            1
        );
    }

    // Dialogue box
    var _yy = room_height - (_margin_text / 2);
    draw_rectangle_center(room_width / 2, _yy, room_width, _margin_text, false, c_black, 0.5);

    // Dialogue text
    draw_set_halign(fa_left);
    draw_text(_margin_text, _yy, text);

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

		