//variaveis que controlam escala de animação
imageX = image_xscale;
imageY = image_yscale;
//
caixaX = image_xscale;
caixaY = image_yscale;
//
//mostrar a descricao ao passar o mouse
descricao_visivel = false;

//velocidade de animação (deixar em zerokk)
image_speed = 0;


animacao_botao = function ()
{
    if (position_meeting(mouse_x, mouse_y, id))
    {
        //image_xscale += 0.1;
        image_xscale = lerp(image_xscale, imageX*1.4, 0.1);
        descricao_visivel = true;
    }
    else 
    {
    	descricao_visivel = false;
    }
    image_yscale = image_xscale;
    image_xscale = clamp(image_xscale, 0, imageX*1.2);
    image_xscale = lerp(image_xscale, imageX, 0.1)

}
atualiza_caixa = function ()
{
    caixaX = image_xscale;
    caixaY = image_yscale;
}