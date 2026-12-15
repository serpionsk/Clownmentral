function screenshake(_shake = 0)
{
	if (instance_exists(obj_screanshake))
	{
		with(obj_screanshake)
		{
			if (_shake > treme)
			{
				treme = _shake
			}
		}
	}
}