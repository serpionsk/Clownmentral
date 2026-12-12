

function instancia_upgrade(_x, _y, _img_index = 0, _description = "Aumenta o dano do clique", _valor, _global_upgrade_name)
{
    var _upgrade = instance_create_layer(_x, _y, "Botoes", obj_botao_upgrades);
    //qual sprite está usando
    _upgrade.sprite_index = spr_ajudantes;
    //qual frame está usando
    _upgrade.image_index = _img_index;
    //descrição do item abaixo
    _upgrade.description_txt = _description;
    //qual o valor base para comprar o upgrade
    _upgrade.valor_base = _valor;
    //indice para puxar pelo array
    _upgrade.indice_upgrade = _global_upgrade_name;
    //conta do valor com o global
    _upgrade.valor = _valor * global.upgrades[_global_upgrade_name];
}

instancia_upgrade(150, 150, 0, "Aumenta o dano do clique", 10, 0);
instancia_upgrade(230, 150, 1, "Seu Companheiro!\nAtaque o inimigo mais próximo", 20, 1);
instancia_upgrade(310, 150, 2, "Gatinho ligeiro\nAtaca todo mundo!", 20, 2);
instancia_upgrade(390, 150, 3, "Ter saúde é importante!\nAumenta a vida", 25, 3);
instancia_upgrade(470, 150, 4, "DINHEIRO!!!", 100, 4);

