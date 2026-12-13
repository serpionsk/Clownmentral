draw_sprite_ext(spr_caixa_ajudantes, image_index, x, y, caixaX, caixaY, 0, c_white, 1);
draw_self();

//custo do item
draw_set_halign(fa_center);
draw_set_font(fnt_preco);
var _margem_preco = 20;
draw_text_transformed(x, y + _margem_preco, string("$ {0}", valor), caixaX, caixaY, 0);
draw_text_transformed(x + 25, y - 30, string(global.upgrades[indice_upgrade]-1), caixaX, caixaY, 0);
draw_set_font(-1);
draw_set_halign(0);



draw_set_font(fnt_description);
//coloca outline no texto
font_enable_effects(fnt_description, true, {
    outlineEnable: true,
    outlineDistance: 1.4,
    outlineColour: c_black
});
draw_set_halign(fa_left);
draw_set_valign(fa_bottom);

//descricao do item
if (descricao_visivel) draw_text(40, 330, description_txt);
    
    
draw_set_halign(0);
draw_set_valign(0);
draw_set_font(-1);