wave_state = 1;
slots_spawn();
controla_avanco = function (_number_state = 1)
{
    if(instance_number(obj_inimigo) <= 0)
    {
        wave_state = _number_state
    }
}

cria_inimigo = function (_x, _y, _num_inimigo)
{
    instance_create_layer(_x, _y, "Instances", obj_inimigo, { num_inimigo: _num_inimigo });
}

waves_por_fase = 
[
    //fase 1
    [
        [
            {Xpos : slots_disponiveis[0][0], y : slots_disponiveis[0][1], num : 0}    
        ]
    ]
]

waves = waves_por_fase[global.fase_atual]
wave_i = 0

controla_wave = function ()
{
    switch (wave_state)
    {
        //spawna wave 1
        case 1:
        {
            var _wave_atual = waves[wave_i][0];
            var _slot = slots_disponiveis[_wave_atual];
            cria_inimigo(_slot[0], _slot[1], 0)//slime
            wave_state = 2 
        }
            break; 
        //checa se a wave 1 está viva
        case 2:
            controla_avanco(3);
            break;
        //spawna wave2
        case 3: 
            var _num = 0
            for (var i = 0; i < 3; i ++)
            {
                var _slot = slots_disponiveis[_num]
                instance_create_layer(_slot[0], _slot[1], "Instances", obj_inimigo, { num_inimigo: 0 }); //slimes
                _num ++;
                if (i == 2)
                {
                    wave_state = 4;
                }
            }
            break;
        //checa wave
        case 4:
            controla_avanco(5);
            break;
        case 5:
            var _num = 0
            for(var i = 0; i < 3; i++)
            {
                var _slot = slots_disponiveis[_num]
                instance_create_layer(_slot[0], _slot[1], "Instances", obj_inimigo, { num_inimigo: 0 }); //slimes
                _num++;
            }
            for(var i = 0; i < 2; i++)
            {
                var _slot = slots_disponiveis[_num]
                instance_create_layer(_slot[0], _slot[1], "Instances", obj_inimigo, { num_inimigo: 1 }); //bats
                _num++;
            }
            wave_state = 6
            break;
        case 6:
            controla_avanco(7);
            break;
        case 7:
            var _num = 0;
            var _slot = slots_disponiveis[_num];
            instance_create_layer(_slot[0], _slot[1], "Instances", obj_inimigo, { num_inimigo: 0 });
            _num = 1;
            _slot = slots_disponiveis[_num];
            instance_create_layer(_slot[0], _slot[1], "Instances", obj_inimigo, { num_inimigo: 2 });
            wave_state = 8;
            break;
        case 8:
            if (instance_number(obj_inimigo) <= 0 and instance_number(obj_moeda) <= 0)
            {
                global.disponivel[1] = 1;
                room_goto(rm_menu);
            }
            break;
    }
}

