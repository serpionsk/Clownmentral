//variaveis de imagem
image_index = 1;
image_speed = 0;

//variavel de alvo
alvo = instance_nearest(x, y, obj_inimigo);
Xataque = 0;
Yataque = 0;

recarga_ataque = game_get_speed(gamespeed_fps) * 3;
ataque_tempo = recarga_ataque

ataque_cachorro = function()
{
    x = lerp(x, xstart, .1);
    y = lerp(y, ystart, .1);
    
    if (ataque_tempo <= 0) 
    {
        alvo.Hp_atual -= 1 * (global.upgrades[1] - 1);
        
        var _animacao = instance_create_layer(Xataque, Yataque, "Efeitos", obj_click_anim)
        _animacao.sprite_index = spr_efeito_mordida;
        ataque_tempo = recarga_ataque;
        x = lerp(x, Xataque, 1)
        y = lerp(y, Yataque, 1)
    }
    else
    {
        ataque_tempo--;
    }
}