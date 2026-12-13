//liberação de fases
global.disponivel = [1, 1, 0, 0]

//muda a fase que o player está
global.fase_atual = 0;

//rooms
global.rooms = [rm_fase1, rm_fase2, noone, noone];

//money global
global.dinheiro = 100;

//niveis de upgrade
//click, dog, cat, hp e dinheiro
global.upgrades = [100, 1, 1, 1, 1];


//debug
global.debug = false;

function info_inimigos() // função que dá ao inimigo as informações de quem ele é ao spawnar
{
    //info de cada monstro
    inimigo_info = [
        
        //exemplo de uso:
        //[sprite, quantia de passos, hp, dmg, quantas moedas, valor da moeda, tempo para andar em segundos]
        
        //slime
        [spr_slime, 28, 10, 1, 1, 1, 2],
        
        //morcego
        [spr_morcego, 55, 10, 1, 4, 1, 2.5],
        
        //palhaco
        [spr_mimico, 220, 200, 4, 5, 1, 10]
    ]
}

function slots_spawn()
{
    slots_disponiveis = [
    //slots:
        [184, 120],
        [384, 120],
        [150, 80],
        [500, 120],
        [300, 100],
        [600, 80],
    ]
}