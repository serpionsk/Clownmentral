function inicia_efeito_dano()
{
	tomei_dano = 0;
}

function contador_efeito_dano(_contador = 5)
{
	tomei_dano = _contador;
}

function timer_efeito_dano()
{
	if (tomei_dano > 0) tomei_dano--;
}
function desenha_efeito_branco(_funcao_desenho = 0)
{
	if (tomei_dano)
	{
		shader_set(sh_branco);
		_funcao_desenho();
		shader_reset();
	}
	else
	{
		_funcao_desenho();
	}
}