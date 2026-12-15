if(instance_exists(obj_inimigo))
{
    alvo = instance_nearest(x, y, obj_inimigo);
    Xataque = alvo.x;
    Yataque = alvo.y;
}
ataque_cachorro();
