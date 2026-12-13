function slots_spawn()
{
    slots_disponiveis =
        [//slots
            {x: 184, y: 120},
            {x: 384, y: 120},
            {x: 150, y: 80},
            {x: 500, y: 120},
            {x: 300, y: 100},
            {x: 600, y: 80}

        ]
    
}
    
function info_inimigos() //função que dá ao inimigo as informações de quem ele é ao spawnar
{
    //info de cada monstro
    inimigo_info = [
            //slime
            {sprite: spr_slime, passos: 28, hp: 10, dmg: 1, qtd_moedas: 1, valor_moeda: 1, tempo_andar: 2},
            //morcego
            {sprite: spr_morcego, passos: 55, hp: 10, dmg: 1, qtd_moedas: 4, valor_moeda: 1, tempo_andar: 2.5},
            //mimico
            {sprite: spr_mimico, passos: 220, hp: 200, dmg: 4, qtd_moedas: 5, valor_moeda: 1, tempo_andar: 10}
    ]
}

