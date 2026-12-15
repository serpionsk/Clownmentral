checa_derrota();
timer_efeito_dano(0.04);

//debug
if (keyboard_check_pressed(vk_tab)) global.debug = !global.debug;
if (keyboard_check_pressed(vk_escape)) room_goto(rm_menu);
if (keyboard_check_pressed(vk_enter)) levei_dano = true;