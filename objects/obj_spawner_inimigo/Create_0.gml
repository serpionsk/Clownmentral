wave_state = 3;
instance_inimigos = function (_x, _y)
{
    var _spawn = instance_create_layer(_x, _y, "Instances", obj_inimigo);
    _spawn.x = _x;
    _spawn.y = _y;
}

controla_wave = function ()
{
    
    switch (wave_state)
    {
        //spawna wave 1
        case 1:
        {
            instance_create_layer(384, 120, "Instances", obj_inimigo, { num_inimigo: 1 }); //slime1
            wave_state = 2 
        }
            break; 
        //checa se a wave 1 está viva
        case 2:
            if(instance_number(obj_inimigo) <= 0)
            {
                wave_state = 3
            }
            break;
        //spawna wave2
        case 3: 
            instance_create_layer(400, 120, "Instances", obj_inimigo, { num_inimigo: 0 }); //slime1
            instance_create_layer(284, 150, "Instances", obj_inimigo, { num_inimigo: 0 }); //slime2
            instance_create_layer(184, 120, "Instances", obj_inimigo, { num_inimigo: 0 }); //slime3
            wave_state = 4;
            break;
    }
}

