image_speed = 0;
lengX = noone;
lengY = noone;

//custo variavel
valor = 0;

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
    if(timing <= 0 or position_meeting(mouse_x, mouse_y, id))
    {
        image_alpha -= 0.1;
        if(image_alpha <= 0.1)
        {
            global.dinheiro += valor;
            instance_destroy();
        }
        
    }
}