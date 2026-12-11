draw_set_font(fnt_menu);
//coloca outline no texto
font_enable_effects(fnt_menu, true, {
    outlineEnable: true,
    outlineDistance: 4,
    outlineColour: c_black
});
draw_set_halign(fa_center);


draw_text(1000, 420, string("Aperte para cima \nPara voltar"));

draw_set_font(-1);
draw_set_halign(0);