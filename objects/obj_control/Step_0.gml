/// @desc Navigate text, input, and options
cursor_sprite = spr_idle;

var _count = ChatterboxGetOptionCount(chatterbox);

// Hovering an active option switches to spr_link and allows clicking to select
if (_count > 0 && typist.get_state() >= 1 && !typing_active && !input_active) {
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);

    for (var o = 0; o < _count; o++) {
        if (ChatterboxGetOptionConditionBool(chatterbox, o)) {
            var _r = get_option_rect(o);
            if (point_in_rectangle(_mx, _my, _r.x1, _r.y1, _r.x2, _r.y2)) {
                option_index = o;
                cursor_sprite = spr_link;

                if (mouse_check_button_pressed(mb_left)) {
                    ChatterboxSelect(chatterbox, option_index);
                    option_index = 0;
                    chatterbox_update();
                    typist.in(0.7, 0);
                    exit;
                }
            }
        }
    }
}

if (typing_active || input_active) {
    cursor_sprite = spr_type;
}

var _names = struct_get_names(characters);
for (var i = 0; i < array_length(_names); i++) {
    var _c = characters[$ _names[i]];
    _c.alpha = lerp(_c.alpha, _c.target_alpha, 0.12);
    _c.x = lerp(_c.x, _c.target_x, 0.12);

    if (typist.get_state() < 1)
    {
        if (!audio_is_playing(Sound_Rei_Noel) && !audio_is_playing(Sound_Estelle) && !audio_is_playing(Sound_voice))
        {
            var _spk = ChatterboxGetContentSpeaker(chatterbox, 0);
            if (_spk == "Rei")                                     audio_play_sound(Sound_voice, 1, true, 0.6, 0, 0.85);
            else if (_spk == "Noel")                               audio_play_sound(Sound_voice, 1, true, 0.6, 0, 0.9);
            else if (_spk == "Estelle")                            audio_play_sound(Sound_voice, 1, true, 0.6, 0, 1.05);
            else if (_spk == ChatterboxVariableGet("player_name")) audio_play_sound(Sound_voice, 1, true, 0.6, 0, 1.00);
        }
    }
    else
    {
        audio_stop_sound(Sound_Rei_Noel);
        audio_stop_sound(Sound_Estelle);
        audio_stop_sound(Sound_voice);
    }
}

if (typing_active)
{
    typing_text = string_copy(keyboard_string, 1, 16);
    keyboard_string = typing_text;

    if (keyboard_check_pressed(vk_enter) && string_length(string_trim(typing_text)) > 0)
    {
        ChatterboxVariableSet(typing_var, string_trim(typing_text));
        typing_active = false;
        ChatterboxContinue(chatterbox);
        chatterbox_update();
        typist.in(0.7, 0);
    }

    exit;
}

_count = ChatterboxGetOptionCount(chatterbox);

if (_count > 0 && typist.get_state() >= 1)
{
    var _key = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
    if (_key != 0)
    {
        repeat (1 + (ChatterboxGetOptionConditionBool(chatterbox, wrap(option_index + _key, 0, _count - 1)) == false))
        {
            option_index = wrap(option_index + _key, 0, _count - 1);
        }
    }
}

if (keyboard_check_pressed(vk_space))
{
    if (typist.get_state() < 1)
    {
        typist.skip();
    }
    else if (ChatterboxIsWaiting(chatterbox))
    {
        ChatterboxContinue(chatterbox);
        chatterbox_update();
        typist.in(0.7, 0);
    }
    else if (_count > 0)
    {
        ChatterboxSelect(chatterbox, option_index);
        option_index = 0;
        chatterbox_update();
        typist.in(0.7, 0);
    }
}

if (ChatterboxIsStopped(chatterbox)) {
    instance_destroy();
}