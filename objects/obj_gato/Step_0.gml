if(instance_exists(obj_inimigo))
{
    alvo = obj_inimigo;
    Xataque = alvo.x;
    Yataque = alvo.y;
}
ataque_gato(); 
//show_debug_message(global.dmg_gato)
show_debug_message(ataque_tempo)