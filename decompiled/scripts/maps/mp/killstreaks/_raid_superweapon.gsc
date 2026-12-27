// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    level._id_5A61["raid_superweapon"] = ::tryusesuperweapon;
    level._id_5A7D["teslagunmtx_mp"] = "flamethrower";
}

tryusesuperweapon( var_0 )
{
    var_1 = tryusesuperweaponinternal();
    return var_1;
}

tryusesuperweaponinternal()
{
    if ( maps\mp\_utility::isreallyalive( self ) )
    {
        _id_0485::_id_5E9A( "raid_superweapon", self.origin );
        return 1;
    }
    else
        return 0;
}
