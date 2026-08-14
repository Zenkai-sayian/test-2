function start_dialogue(_text = ["No text found."], _speaker = snd_txt, _page = 0) {
    if (!is_array(_text)) {
        _text = [_text];
    }
    
    tcxt = createtext(x - (sprite_get_width(sprite_index) / 2) + 16,
    y - (sprite_get_height(sprite_index)) + 10,
    depth - 1, _text[_page], 2.34, 17.5, 230, 101, 101);
    
    tcxt.image_blend = c_white;
    tcxt.depth = depth - 1;
    tcxt.typee = "ndialogue";
    tcxt.speaker = _speaker;
    
    tcxt.text_array = _text;
    tcxt.page_index = _page;
    tcxt.my_box = id;
}