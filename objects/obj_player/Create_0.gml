inicia_efeito_dano();
Hp_max = 10 * global.upgrades[3];
Hp_atual = Hp_max;



checa_derrota = function ()
{
    if (Hp_atual <=0)
    {
        room_goto(rm_menu);
    }
}
ajudantes_spawn = function ()
{
    //spawna cachorro
    if (global.upgrades[1] >= 2) 
    {
        instance_create_layer(x - 40, y - 30, layer, obj_cachorro);
    }
    //spawna gato
    if (global.upgrades[2] >= 2) 
    {
        instance_create_layer(x + 40, y - 30, layer, obj_gato);
    }
}


