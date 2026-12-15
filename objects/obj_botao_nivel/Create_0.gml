imageX = image_xscale;
imageY = image_yscale;


//velocidade de animação (deixar em zerokk)
image_speed = 0;

muda_botao_fase = function ()
{
    if (disponivel) 
    {
        image_index = 1;
    }
    else 
    {
    	image_index = 0;
    }
}

animacao_botao = function ()
{
    if (disponivel)
    {
        if (position_meeting(mouse_x, mouse_y, id))
        {
            //image_xscale += 0.1;
            image_xscale = lerp(image_xscale, imageX*1.2, 0.1);
            if (mouse_check_button(mb_left)) image_xscale = lerp(image_xscale, imageX*.5, 0.1);
            if (mouse_check_button_released(mb_left))
            {
                room_goto(rm_next);
                var _fase = rm_next
                
                switch (_fase)
                {
                    case rm_fase1:
                        global.fase_atual = 0;
                        break;
                    case rm_fase2:
                        global.fase_atual = 1;
                        break;
                    case rm_fase3:
                        global.fase_atual = 2;
                        break;
                    case rm_fase4:
                        global.fase_atual = 3;
                        break;
                }
            }
        }
        image_yscale = image_xscale;
        image_xscale = clamp(image_xscale, 0, imageX*1.2);
        image_xscale = lerp(image_xscale, imageX, 0.1)
    }
}