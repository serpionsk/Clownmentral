#region instancias de botoes

var _nivel1 = instance_create_layer(82, 82, "Botoes", obj_botao_nivel);
//qual sprite está usando
_nivel1.sprite_index = spr_level1;
_nivel1.disponivel = global.fase1;
_nivel1.rm_next = rm_fase1

var _nivel2 = instance_create_layer(242, 82, "Botoes", obj_botao_nivel);
//qual sprite está usando
_nivel2.sprite_index = spr_level2;
_nivel2.disponivel = global.fase2;
_nivel2.rm_next = rm_fase2

var _nivel3 = instance_create_layer(402, 82, "Botoes", obj_botao_nivel);
//qual sprite está usando
_nivel3.sprite_index = spr_level3;
_nivel3.disponivel = global.fase3;
_nivel3.rm_next = noone;

var _nivel4 = instance_create_layer(562, 82, "Botoes", obj_botao_nivel);
//qual sprite está usando
_nivel4.sprite_index = spr_level4;
_nivel4.disponivel = global.fase4;
_nivel4.rm_next = noone;

#endregion