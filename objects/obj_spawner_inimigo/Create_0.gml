//puxa os slots de spawn
slots_spawn();

//estado do controla wave
wave_state = 1;

#region todas as waves das fases
waves_por_fase =
[
    [// fase 1
        [// wave 1
            { x: slots_disponiveis[0].x, y: slots_disponiveis[0].y, num: 0 }
        ],
        
        [//wave 2
            { x: slots_disponiveis[0].x, y: slots_disponiveis[0].y, num: 0 },
            { x: slots_disponiveis[1].x, y: slots_disponiveis[1].y, num: 0 },
            { x: slots_disponiveis[2].x, y: slots_disponiveis[2].y, num: 0 }
        ],
        
        [//wave 3
            
        ]
    ]
];

#endregion
//variaveis do cria wave
waves = waves_por_fase[global.fase_atual];
wave_i = 0;


//avança no estado do controla wave
controla_avanco = function (_number_state = 1)
{
    if(instance_number(obj_inimigo) <= 0)
    {
        wave_state = _number_state
    }
}
//instancia o inimigo
instancia_inimigo = function (_x, _y, _num_inimigo)
{
    instance_create_layer(_x, _y, "Instances", obj_inimigo, { num_inimigo: _num_inimigo });
}

cria_wave = function ()
{
    var _wave = waves[wave_i]
    for (var i = 0; i < array_length(_wave); i++)
    {
        var _slot = _wave[i];
        instancia_inimigo(_slot.x, _slot.y, _slot.num);
    }
    wave_i++;
    wave_state += 1;
}

limpa_fase = function ()
{
    if (instance_number(obj_inimigo) <= 0)
    {
        if (instance_number(obj_moeda) >= 0 and wave_i >= array_length(waves)) instance_destroy(obj_moeda);
        if (wave_i >= array_length(waves)) room_goto(rm_menu);
        wave_state += 1;
    }    
}



controla_wave = function ()
{
    switch (wave_state)
    {
        case 1: //spawna a wave 1
            cria_wave();
            break;
        case 2: //espera limpar a tela
            limpa_fase();
            break;
        case 3: //spawna a wave 2
            cria_wave();
            break;
        case 4:
            limpa_fase();
            break;
        case 5:
            cria_wave();
            break;
        case 6:
            limpa_fase();
            break;
    }
}

