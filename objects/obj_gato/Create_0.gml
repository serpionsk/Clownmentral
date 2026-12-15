//variaveis de imagem
image_index = 2;
image_speed = 0;

//variavel de alvo
alvo = noone;
Xataque = 0;
Yataque = 0;

recarga_ataque = game_get_speed(gamespeed_fps) * 4;
ataque_tempo = recarga_ataque


ataque_gato = function()
{
    x = lerp(x, xstart, .1);
    y = lerp(y, ystart, .1);
    if (ataque_tempo <= 0) 
    {
        if(instance_exists(obj_inimigo))
        {
            with (obj_inimigo) { 
                var _animacao = instance_create_layer(x, y, "Efeitos", obj_click_anim)
                _animacao.sprite_index = spr_efeito_arranhao;
                Hp_atual -= 1 * (global.upgrades[2] - 1);
            }
            var _shake = choose(-5, 5);
            x += _shake;
             
        }
        ataque_tempo = recarga_ataque;
    }
    else
    {
        ataque_tempo--;
    }
}