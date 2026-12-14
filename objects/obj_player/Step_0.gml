checa_derrota();

ajudantes_spawn();

if (keyboard_check_pressed(vk_tab)) global.debug = !global.debug;
    
if (keyboard_check_pressed(vk_escape)) room_goto(rm_menu);
    
