/// @desc Initialize chatterbox and set variables
window_set_cursor(cr_none);
cursor_sprite = spr_idle;

ChatterboxLoadFromFile("NewFile.yarn");
ChatterboxAddFunction("bg", background_set_sprite);

current_bgm = -1;


ChatterboxAddFunction("bgm", function(_sound_name, _fade_ms = 1500) {
    var _sound = asset_get_index(_sound_name);

 
    if (audio_exists(current_bgm)) {
        audio_sound_gain(current_bgm, 0, _fade_ms);
    }

    if (audio_exists(_sound)) {
      
        current_bgm = audio_play_sound(_sound, 10, true, 0);
     
        audio_sound_gain(current_bgm, 1, _fade_ms);
    }
});


ChatterboxAddFunction("stop_bgm", function(_fade_ms = 1500) {
    if (audio_exists(current_bgm)) {
        audio_sound_gain(current_bgm, 0, _fade_ms);
        current_bgm = -1;
    }
});



char_positions = {
    left: room_width * 0.25,
    center: room_width * 0.5,
    right: room_width * 0.75
	
};

characters = {
    estelle: {
        sprite: spr_estelle, frame: 23, alpha: 0, target_alpha: 0, scale: 0.88, y_offset: -40,
        x: char_positions.left, target_x: char_positions.left,
        speaker_name: "Estelle",
        exprs: {
            sur_talk2: 0, sur2: 1, emb_talk2: 2, emb2: 3, angry_talk2: 4, angry2: 5, neu_talk2: 6, neu2: 7,
            sur_talk1: 8, sur1: 9, emb_talk1: 10, emb1: 11, angry_talk1: 12, angry1: 13, neu_talk1: 14, neu1: 15,
            sur_talk: 16, sur: 17, emb_talk: 18, emb: 19, angry_talk: 20, angry: 21, neu_talk: 22, neu: 23
        }
    },
    rei: {
        sprite: spr_rei, frame: 23, alpha: 0, target_alpha: 0, scale: 1,  y_offset: 0,
        x: char_positions.center, target_x: char_positions.center,
        speaker_name: "Rei",
        exprs: {
            sof_talk2: 0, sof_smile2: 1, nar_smile2: 2, nar_talk2: 3, nar_neu2: 4, neu_smile2: 5, talk2: 6, neu2: 7, 
            sof_talk1: 8, sof_smile1: 9, nar_smile1: 10, nar_talk1: 11, nar_neu1: 12, neu_smile1: 13, talk1: 14, neu1: 15,
            sof_talk: 16, sof_smile: 17, nar_smile: 18, nar_talk: 19, nar_neu: 20, neu_smile: 21, talk: 22, neu: 23
        }
    },
    noel: {
        sprite: spr_noel, frame: 8, alpha: 0, target_alpha: 0, scale: 0.98, y_offset: 0,
        x: char_positions.right, target_x: char_positions.right,
        speaker_name: "Noel",
        exprs: {
            huh_talk: 0,
            neu_talk: 1,
            ang_frown: 2,
            ang: 3,
            huh_frown: 4,
            huh: 5,
            confi: 6,
            neu_frown: 7,
            neu: 8
        }
    }
};
///////////////////
ChatterboxAddFunction("char_show", function(_name, _expr, _pos = undefined) {
    var _c = characters[$ _name];
    if (is_undefined(_c)) return;
    _c.frame = _c.exprs[$ _expr] ?? 0;
    if (!is_undefined(_pos)) {
        var _new_x = char_positions[$ _pos] ?? _c.x;
        _c.x = _new_x;
        _c.target_x = _new_x;
    }
    _c.target_alpha = 1;
});

ChatterboxAddFunction("char_expr", function(_name, _expr) {
    var _c = characters[$ _name];
    if (is_undefined(_c)) return;
    _c.frame = _c.exprs[$ _expr] ?? _c.frame;
});

ChatterboxAddFunction("char_move", function(_name, _pos) {
    var _c = characters[$ _name];
    if (is_undefined(_c)) return;
    _c.target_x = char_positions[$ _pos] ?? _c.target_x;
});

ChatterboxAddFunction("char_hide", function(_name) {
    if (_name == "all") {
        var _names = struct_get_names(characters);
        for (var i = 0; i < array_length(_names); i++) {
            characters[$ _names[i]].target_alpha = 0;
        }
    } else if (!is_undefined(characters[$ _name])) {
        characters[$ _name].target_alpha = 0;
    }
});

input_active = false;
input_var_name = "player_name";
input_buffer = "";
input_max_len = 20;

typing_active = false;
typing_var = "";
typing_text = "";
ChatterboxAddFunction("get_player_input", function(_arr) {
    typing_active = true;
    typing_var = is_array(_arr) ? _arr[0] : _arr;
    typing_text = "";
    keyboard_string = "";
});
ChatterboxAddFunction("sound", function(_arr) {
    var _name = is_array(_arr) ? _arr[0] : _arr;
    var _snd = asset_get_index(_name);
    if (audio_exists(_snd)) audio_play_sound(_snd, 1, false);
});

ChatterboxAddFunction("cg", function(_arr) { 
});

ChatterboxAddFunction("title_card", function(_arr) {
});


chatterbox = ChatterboxCreate();
ChatterboxJump(chatterbox, "Start");
chatterbox_update();
typist = scribble_typist();
typist.in(0.7, 0);


option_index = 0;

size = [0.65, 0.66];
color = [c_ltgray, c_white];
