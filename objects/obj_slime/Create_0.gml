Hp_max = 10;
Hp_atual = Hp_max;

//function de dano
function recebe_dano()
{
    if ((mouse_check_button_pressed(mb_left) && position_meeting(mouse_x, mouse_y, id)))
    {
        show_debug_message("colisao")
        Hp_atual -= global.upDamage;
    }
}

function morte()
{
    if (Hp_atual <=0)
    {
        instance_destroy();
    }
}