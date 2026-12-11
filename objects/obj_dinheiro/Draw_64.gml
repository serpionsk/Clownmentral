font_enable_effects(fnt_dinheiro, true, {
    outlineEnable: true,
    outlineDistance: 2,
    outlineColour: c_black
});
draw_set_font(fnt_dinheiro);

draw_text(20, 20, string("Dinheiro: {0}",global.dinheiro));

draw_set_font(fnt_dinheiro);