Hp_max = 10 * global.upgrades[3];
Hp_atual = Hp_max;

checa_derrota = function ()
{
    if (Hp_atual <=0)
    {
        room_goto(rm_menu);
    }
}