//variaveis de imagem
image_index = 2;
image_speed = 0;

//variavel de alvo
alvo = noone;
Xataque = 0;
Yataque = 0;

recarga_ataque = game_get_speed(gamespeed_fps) * 1;
ataque_tempo = recarga_ataque

ataque_gato = function()
{
    if (ataque_tempo <= 0) 
    {
        global.dmg_gato = true;
        var _animacao = instance_create_layer(Xataque, Yataque, "Efeitos", obj_click_anim)
        _animacao.sprite_index = spr_efeito_arranhao;
        ataque_tempo = recarga_ataque;
    }
    else
    {
        ataque_tempo--;
    }
}