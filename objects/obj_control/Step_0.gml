/// @desc Navigate text, input, and options
var _names = struct_get_names(characters);
for (var i = 0; i < array_length(_names); i++) {
    var _c = characters[$ _names[i]];
    _c.alpha = lerp(_c.alpha, _c.target_alpha, 0.12);
    _c.x = lerp(_c.x, _c.target_x, 0.12);
}

if (typing_active)
{
    typing_text = string_copy(keyboard_string, 1, 16); // max 16 characters
    keyboard_string = typing_text;

    if (keyboard_check_pressed(vk_enter) && string_length(string_trim(typing_text)) > 0)
    {
        ChatterboxVariableSet(typing_var, string_trim(typing_text));
        typing_active = false;
        chatterbox_update();
    }
    exit; // pauses Space/arrows while typing
}

var _count = ChatterboxGetOptionCount(chatterbox);

if (input_active) {
    if (string_length(keyboard_string) > input_max_len) {
        keyboard_string = string_copy(keyboard_string, 1, input_max_len);
    }
    input_buffer = keyboard_string;

    if (keyboard_check_pressed(vk_enter)) {
        var _final_name = string_trim(input_buffer);
        if (_final_name == "") _final_name = "Player";


var _var_key = "$" + input_var_name;
if (script_exists(asset_get_index("ChatterboxVariableSet"))) {
    ChatterboxVariableSet(chatterbox, input_var_name, _final_name);
} else if (variable_global_exists("__chatterbox_variables") && is_struct(global.__chatterbox_variables)) {
    global.__chatterbox_variables[$ _var_key] = _final_name;
};
        if (is_struct(_vars)) {
            variable_struct_set(_vars, input_var_name, _final_name);
        }

        input_active = false;
        input_buffer = "";
        keyboard_string = "";

        ChatterboxContinue(chatterbox);
        chatterbox_update();
    }
}
else if ChatterboxIsWaiting(chatterbox) and keyboard_check_pressed(vk_space) {
    ChatterboxContinue(chatterbox);
    chatterbox_update();
}
else if _count {
    var _key = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);

    repeat (1 + (ChatterboxGetOptionConditionBool(chatterbox, wrap(option_index + _key, 0, _count - 1)) == false)) {
        option_index = wrap(option_index + _key, 0, _count - 1);
    }

    if keyboard_check_pressed(vk_space) {
        ChatterboxSelect(chatterbox, option_index);
        option_index = 0;

        chatterbox_update();
    }
}

if ChatterboxIsStopped(chatterbox) {
    instance_destroy();
}