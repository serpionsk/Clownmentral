#region instancias de botoes
function instancia_botoes(_x, _y, _sprite_index = spr_level1, _indice_global, _indice_rm_next)
{
    var _nivel = instance_create_layer(_x, _y, "Botoes", obj_botao_nivel);
    //qual sprite está usando
    _nivel.sprite_index = _sprite_index;
    //indice da fase para ir
    indice_fase = _indice_global
    //disponibilidade
    _nivel.disponivel = global.disponivel[_indice_global];
    //room next
    _nivel.rm_next = global.rooms[_indice_rm_next];
}

//x, y, sprite, disponibilidade, qual room
instancia_botoes(82, 82, spr_level1, 0, 0);
instancia_botoes(242, 82, spr_level2, 1, 1);
instancia_botoes(402, 82, spr_level3, 2, 2);
instancia_botoes(562, 82, spr_level4, 3, 3);
#endregion