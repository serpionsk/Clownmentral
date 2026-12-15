image_speed = 0;
lengX = noone;
lengY = noone;

//custo variavel
valor = 0;

estado_moeda = function ()
{
    image_index = 0;
    if (valor < 4 ) exit
    image_index = 1;
    if (valor < 9 ) exit
    image_index = 2;
    if (valor < 14 ) exit
    image_index = 3;
    if (valor < 19 ) exit
    image_index = 4;
    if (valor > 19 ) image_index = 5;
}

//tempo para desaparecer
timing = game_get_speed(gamespeed_fps) * 2;

move_moeda = function ()
{
    x = lerp(x, lengX, 0.1);
    y = lerp(y, lengY, 0.1);
}
pega_moeda = function ()
{
    timing--;
    image_alpha-=0.03;
    if(timing <= 0.5 or position_meeting(mouse_x, mouse_y, id))
    {
        if(image_alpha <= 0.1)
        {
            instance_destroy();
        }
        
    }
}