menu_state = 0;
selected = 0;

var total_sec = global.play_frames div 60;
var mins = total_sec div 60;
var secs = total_sec mod 60;
time_str = string(mins) + ":" + (secs < 10 ? "0" : "") + string(secs);