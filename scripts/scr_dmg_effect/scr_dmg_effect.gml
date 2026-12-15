//colocar antes dos outros no create
function inicia_efeito_dano(_opacidade_total = 1)
{
	tomei_dano = 0;
    tempo_efeito = _opacidade_total;
    tempo_efeito_atual = tempo_efeito;
}
//colocar onde aplica o dano com o tempo de duração do tomei dano
function contador_efeito_dano()
{
	tomei_dano = 1;
    tempo_efeito_atual = tempo_efeito;
}
//colocar no step
function timer_efeito_dano(_diminui_opacidade = .01)
{
    if (tempo_efeito_atual > 0)
    {
        tempo_efeito_atual -= _diminui_opacidade;
    }
    else 
    {
    	tomei_dano = 0;
    }
}

//colocar no draw depois do draw_self();
function desenha_efeito_branco(_shader_color = sh_branco, _colour = c_white, _alpha = 1)
{
	if (tomei_dano)
	{
		shader_set(_shader_color);
		draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, _colour, _alpha)
		shader_reset();
	}
}