/// @desc Draw sprites, text and options

draw_set_font(fnt_vt323);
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
                room_height + _y_offset + _c.y_offset,
                size[_is_char_speaking] * _c.scale,
                size[_is_char_speaking] * _c.scale,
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

    var _text_color = c_white;
    if (_speaker == "Rei")                                     _text_color = #5D9FCF;
    else if (_speaker == "Estelle")                            _text_color = #795ECC;
    else if (_speaker == "Noel")                               _text_color = #D66133;
    else if (_speaker == ChatterboxVariableGet("player_name")) _text_color = #E677C5;

    var _display_text = text;
    if (string_starts_with(_display_text, "Nar:"))           _display_text = string_trim(string_delete(_display_text, 1, 4));
    else if (string_starts_with(_display_text, "Narrator:")) _display_text = string_trim(string_delete(_display_text, 1, 9));

    scribble(_display_text)
        .starting_format("fnt_vt323", _text_color)
        .align(_is_centered ? fa_center : fa_left, fa_middle)
        .wrap(room_width - (_margin_text * 2))
        .draw(_text_x, _yy, typist);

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

        for (var i = 0; i < ChatterboxGetOptionCount(chatterbox); i++)
        {
            if (ChatterboxGetOptionConditionBool(chatterbox, i))
            {
                var _r = get_option_rect(i);
                draw_rectangle_center(_r.cx, _r.cy, _r.w, _r.h, false, c_black, 0.5);

                var _icon = (option_index == i) ? "> " : "";
                var _option = ChatterboxGetOption(chatterbox, i);

                draw_text(_r.cx, _r.cy, _icon + _option);
            }
        }
    }
}