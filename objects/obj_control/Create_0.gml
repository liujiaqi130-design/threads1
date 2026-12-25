/// @desc Initialize chatterbox and set variables

current_char_frame = -1; 

ChatterboxLoadFromFile("test.yarn");
ChatterboxAddFunction("bg", background_set_sprite);

ChatterboxAddFunction("char", function(_args) {
    if (_args[0] == "none") {
        current_char_frame = -1;
    }
});

ChatterboxAddFunction("expr", function(_args) {
    switch (_args[0]) {
        case "rei_neutral": current_char_frame = 0;  break;
        case "rei_happy":   current_char_frame = 1;  break;
        case "noel_smile":  current_char_frame = 10; break; 
    }
});

chatterbox = ChatterboxCreate();
ChatterboxJump(chatterbox, "Start");
chatterbox_update();

option_index = 0;

size = [0.65, 0.70];
color = [c_ltgray, c_white];
