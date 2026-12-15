draw_self();
desenha_efeito_branco(sh_damage, c_white, tempo_efeito_atual);


draw_set_halign(fa_center);
draw_set_font(fnt_preco);

draw_text(x, y+3, Hp_atual);

draw_set_halign(-1);
draw_set_font(-1);

