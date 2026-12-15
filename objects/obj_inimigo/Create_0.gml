#region Variaveis que controlam status e aparencia dos inimigos

//dados dos monstros
info_inimigos();
//diz qual é o inimigo com base no array do info inimigos
//recebe o array do inimigo certo de acordo com a variavel que pega o array
detalhes = inimigo_info[num_inimigo];


//show_message(detalhes)

//variaveis de cada monstro de acordo com a array correspondente
Hp_max = detalhes.hp;
Hp_atual = Hp_max;
passos = detalhes.passos;
dano = detalhes.dmg;
qtd_moedas = detalhes.qtd_moedas;
valor_moedas = detalhes.valor_moeda * global.upgrades[4];
sprite_index = detalhes.sprite;

//contador de caminhada
tempo_random = random_range(detalhes.tempo_andar*1, detalhes.tempo_andar*0.8);
tempo_anda = game_get_speed(gamespeed_fps) * tempo_random;
tempo_anda_atual = tempo_anda;

//variavel para andar suavemente
targetY = y;
andando = false;

#endregion

//variavel do efeito de dano no monstro
inicia_efeito_dano(.8)
inimigo_dmg_efeito = false;
cor_dmg = #E63946

//tamanho variavel para efeito de dano
Xscale = image_xscale;


anda_ataca = function()
{
    if (!andando)
    {
        tempo_anda_atual--;
        if(tempo_anda_atual <=0)
        {
            targetY = y + passos;
            andando = true;
        }
    }
    else 
    {
    	y = lerp(y, targetY, 0.1);
        if(abs(targetY - y) < 1)
        {
            y = targetY;
            andando = false;
            tempo_anda_atual = tempo_anda;
        }
    }
    if (y >= 290)
    {
        targetY = ystart;
        y = lerp(y, targetY, .5);
        if(object_exists(obj_player))
        {
            obj_player.Hp_atual -= dano;
            obj_player.levei_dano = true;
            screenshake(10);
        }
    }
}


//function de dano
recebe_dano = function()
{
    image_xscale = lerp(image_xscale, Xscale, 0.1);
    image_yscale = image_xscale;
    if ((mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)))
    {
        instance_create_layer(mouse_x, mouse_y, "Efeitos", obj_click_anim);
        image_xscale = lerp(image_xscale, Xscale*1.6, 1.1);
        Hp_atual -= global.upgrades[0];
        inimigo_dmg_efeito = true;
    }
    if (inimigo_dmg_efeito)
    {
        contador_efeito_dano();
        inimigo_dmg_efeito = false;
    }
    if (global.dmg_gato)
    {
        Hp_atual -= 1 * (global.upgrades[1] - 1);
        global.dmg_gato = false;
    }
}
//function morte
morte = function()
{
    if (Hp_atual <= 0)
    {
        dir = random_range(0, 359);
        dis = 30;
        random_dis = choose(-dis, dis);
        
        //lenghtdir da moeda
        var _xx = lengthdir_x(random_dis, dir);
        var _yy = lengthdir_y(random_dis, dir);
        
        //instancia a moeda
        var _moeda = instance_create_depth(x, y, depth, obj_moeda);
        //dá os valores para as variaveis da moeda
        _moeda.lengX = x + _xx;
        _moeda.lengY = y + _yy;
        _moeda.valor = valor_moedas;
        
        instance_destroy();
    }
}