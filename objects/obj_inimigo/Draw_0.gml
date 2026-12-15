draw_self();
desenha_efeito_branco(sh_damage, cor_dmg, tempo_efeito_atual);


draw_set_halign(fa_center);
draw_set_font(fnt_preco);
draw_text(x, y+(sprite_height/2)+2, Hp_atual);

if (global.debug)
{
    draw_text(x, y-15, string("passos: {0}", passos));
    draw_text(x, y-25, string("dano: {0}", dano));
    draw_text(x, y-35, string("qtd moeda: {0}", qtd_moedas));
    draw_text(x, y-45, string("valor moeda: {0}", valor_moedas));
    draw_text(x, y-55, string("andar: {0}", tempo_anda));
}
draw_set_font(-1);
draw_set_halign(-1);