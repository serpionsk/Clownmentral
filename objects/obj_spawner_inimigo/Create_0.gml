wave_state = 7;
slots_spawn();
randomise();
controla_avanco = function (_number_state = 1)
{
    if(instance_number(obj_inimigo) <= 0)
    {
        wave_state = _number_state
    }
}
controla_wave = function ()
{
    array_leng_slots = array_length(slots_disponiveis)-1
    switch (wave_state)
    {
        //spawna wave 1
        case 1:
        {
            var _slot1 = slots_disponiveis[1]
            instance_create_layer(_slot1[0], _slot1[1], "Instances", obj_inimigo, { num_inimigo: 0 }); //slime1
            wave_state = 2 
        }
            break; 
        //checa se a wave 1 está viva
        case 2:
            controla_avanco(3);
            break;
        //spawna wave2
        case 3: 
            var num = 0
            for (var i = 0; i < 3; i ++)
            {
                var _slot = slots_disponiveis[num]
                instance_create_layer(_slot[0], _slot[1], "Instances", obj_inimigo, { num_inimigo: 0 }); //slimes
                num ++;
                if (i = 2)
                {
                    wave_state = 4;
                    break;
                }
            }
            break;
        //checa wave
        case 4:
            controla_avanco(5);
            break;
        case 5:
            var num = 0
            for(var i = 0; i < 3; i++)
            {
                var _slot = slots_disponiveis[num]
                instance_create_layer(_slot[0], _slot[1], "Instances", obj_inimigo, { num_inimigo: 0 }); //slimes
                num++;
            }
            for(var i = 0; i < 2; i++)
            {
                var _slot = slots_disponiveis[num]
                instance_create_layer(_slot[0], _slot[1], "Instances", obj_inimigo, { num_inimigo: 1 }); //bats
                num++;
            }
            wave_state = 6
            break;
        case 6:
            controla_avanco(7);
            break;
        case 7:
            num = 0;
            var _slot = slots_disponiveis[num];
            instance_create_layer(_slot[0], _slot[1], "Instances", obj_inimigo, { num_inimigo: 0 });
            num = 1;
            _slot = slots_disponiveis[num];
            instance_create_layer(_slot[0], _slot[1], "Instances", obj_inimigo, { num_inimigo: 2 });
            wave_state = 8;
            break;
    }
}

