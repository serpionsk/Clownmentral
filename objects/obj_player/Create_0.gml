//efeitos:
//dano
inicia_efeito_dano(.7);
levei_dano = false;
//screenshake:
if (!instance_exists(obj_screanshake)) instance_create_depth(0,0,depth,obj_screanshake);

//hp variavel
Hp_max = 10 * global.upgrades[3];
Hp_atual = Hp_max;


//checagem do upgrade ao entrar na fase
if(global.upgrades[1] >= 2) 
{
    instance_create_layer(x - 40, y - 30, layer, obj_cachorro);
}
if(global.upgrades[2] >= 2)
{
    instance_create_layer(x + 40, y - 30, layer, obj_gato);
}

//checa se morreu
checa_derrota = function ()
{
    y = lerp(y, ystart, 0.1)
    if (levei_dano)
    {
        contador_efeito_dano();
        y = ystart + 20;
        levei_dano = false;
    }
    if (Hp_atual <=0)
    {
        room_goto(rm_menu);
    }
}