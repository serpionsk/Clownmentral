function slots_spawn()
{
    //slots pré definidos dos monstros:
    slots_disponiveis =
        [//slots
            {x: 184, y: 120}, //0
            {x: 384, y: 120}, //1
            {x: 150, y: 80}, //2
            {x: 500, y: 120}, //3
            {x: 300, y: 100}, //4
            {x: 600, y: 80}, //5
            {x: 400, y: 80}, //6
            {x: 250, y: 80}, //7
            {x: 100, y: 80} //8
        ]
    
    #region todas as waves das fases:
    waves_por_fase =
    [
        [// fase 1
            [// wave 1
                //slime 1x
                { x: slots_disponiveis[0].x, y: slots_disponiveis[0].y, num: 0 }
            ],
            
            [//wave 2
                //slimes 3x
                { x: slots_disponiveis[0].x, y: slots_disponiveis[0].y, num: 0 },
                { x: slots_disponiveis[1].x, y: slots_disponiveis[1].y, num: 0 },
                { x: slots_disponiveis[2].x, y: slots_disponiveis[2].y, num: 0 }
            ],
            
            [//wave 3
                //morcegos  2x
                { x: slots_disponiveis[0].x, y: slots_disponiveis[0].y, num: 1 },
                { x: slots_disponiveis[3].x, y: slots_disponiveis[2].y, num: 1 },
                //slimes  3x
                { x: slots_disponiveis[1].x, y: slots_disponiveis[1].y, num: 0 },
                { x: slots_disponiveis[2].x, y: slots_disponiveis[1].y, num: 0 },
                { x: slots_disponiveis[4].x, y: slots_disponiveis[1].y, num: 0 },
            ],
            
            [//wave 4
                //mimico
                { x: slots_disponiveis[3].x, y: slots_disponiveis[2].y, num: 2 },
                //slime
                { x: slots_disponiveis[2].x, y: slots_disponiveis[2].y, num: 0 }
            ]
        ],
        
        [// fase 2
            [// wave 1
                //marionete 3x
                { x: slots_disponiveis[0].x, y: slots_disponiveis[0].y, num: 3 },
                { x: slots_disponiveis[1].x, y: slots_disponiveis[1].y, num: 3 },
                { x: slots_disponiveis[3].x, y: slots_disponiveis[3].y, num: 3 }
            ],
            
            [// wave 2
                //marionete 6x
                { x: slots_disponiveis[0].x, y: slots_disponiveis[0].y, num: 3 },
                { x: slots_disponiveis[7].x, y: slots_disponiveis[7].y, num: 3 },
                { x: slots_disponiveis[3].x, y: slots_disponiveis[3].y, num: 3 },
                { x: slots_disponiveis[8].x, y: slots_disponiveis[8].y, num: 3 },
                { x: slots_disponiveis[5].x, y: slots_disponiveis[5].y, num: 3 },
                { x: slots_disponiveis[6].x, y: slots_disponiveis[6].y, num: 3 }
            ],
            
            [// wave 3
                //marionete 3x
                { x: slots_disponiveis[0].x, y: slots_disponiveis[0].y, num: 3 },
                { x: slots_disponiveis[6].x, y: slots_disponiveis[6].y, num: 3 },
                { x: slots_disponiveis[3].x, y: slots_disponiveis[3].y, num: 3 },
                //macaco 1x
                { x: slots_disponiveis[4].x, y: slots_disponiveis[4].y, num: 4 },
            ],
            
            [// wave 4
                //hiena (boss) 1x
                { x: slots_disponiveis[2].x, y: slots_disponiveis[2].y, num: 5 },

            ]
        ]
    ];
    
    #endregion
}
    
function info_inimigos() //função que dá ao inimigo as informações de quem ele é ao spawnar
{
    //info de cada monstro
    inimigo_info = [
        //slime
        {sprite: spr_slime, passos: 220, hp: 10, dmg: 1, qtd_moedas: 1, valor_moeda: 1, tempo_andar: 2},
        //morcego
        {sprite: spr_morcego, passos: 55, hp: 10, dmg: 1, qtd_moedas: 4, valor_moeda: 1, tempo_andar: 2.5},
        //mimico (boss)
        {sprite: spr_mimico, passos: 220, hp: 200, dmg: 4, qtd_moedas: 5, valor_moeda: 1, tempo_andar: 10},
        //marionete
        {sprite: spr_marionete, passos: 40, hp: 30, dmg: 4, qtd_moedas: 1, valor_moeda: 10, tempo_andar: 2},
        //macaco
        {sprite: spr_macaco, passos: 60, hp: 30, dmg: 4, qtd_moedas: 2, valor_moeda: 10, tempo_andar: 3},
        //hiena (boss)
        {sprite: spr_hiena, passos: 1, hp: 1200, dmg: 4, qtd_moedas: 1, valor_moeda: 50, tempo_andar: 0},
    ]
}

