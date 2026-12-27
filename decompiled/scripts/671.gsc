// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_517A()
{
    foreach ( var_1 in level._id_20D3 )
    {
        foreach ( var_3 in level._id_20D2 )
        {
            var_4 = var_3 + "_" + var_1;

            foreach ( var_6 in level._id_20D2 )
            {
                if ( _func_2C6( var_6, var_4 ) )
                {
                    if ( isdefined( level._id_20D4 ) && isdefined( level._id_20D4[var_1] ) && isdefined( level._id_20D4[var_1][var_3] ) )
                        var_7 = level._id_20D4[var_1][var_3].size;
                    else
                        var_7 = 0;

                    level._id_20D4[var_1][var_3][var_7] = var_6;
                }
            }
        }
    }
}

_id_7659()
{
    foreach ( var_1 in level._id_20D4 )
    {
        foreach ( var_3 in var_1 )
        {
            foreach ( var_5 in var_3 )
                precachemodel( var_5 );
        }
    }
}

_id_0F22( var_0, var_1 )
{
    self notify( "apply_character_model_state" );
    self endon( "apply_character_model_state" );

    if ( self.model == "usa_infantrya_org1_bl3" || self.model == "usa_infantryg_org1" )
        return;

    if ( issubstr( self.model, "_cheap" ) )
        return;

    if ( !( issubstr( self.model, "bm2" ) || issubstr( self.model, "bw2" ) ) )
        return;

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    if ( var_1 )
    {
        var_2 = 100;
        var_3 = 0.5;
        var_4 = level.player geteye();
        var_5 = undefined;

        if ( _func_0C1( self ) )
            var_5 = self geteye();
        else
            var_5 = self.origin + ( 0, 0, 60 );

        while ( common_scripts\utility::within_fov( var_4, level.player _meth_803F(), var_5, var_3 ) || distancesquared( var_4, var_5 ) < var_2 * var_2 )
            wait 1;
    }

    if ( !isdefined( self._id_6C4A ) )
        self._id_6C4A = self.model;

    var_6 = _id_40BC( self.model );
    var_7 = _id_40BC( self.headmodel );
    var_8 = var_6 + "_" + var_0;

    if ( !isdefined( self._id_6C4B ) )
        self._id_6C4B = self.headmodel;

    var_9 = var_7 + "_" + var_0;

    if ( var_8 != self.model )
        self setmodel( var_8 );

    if ( var_9 != self.headmodel )
        codescripts\character::_id_86A0( var_9 );
}

_id_40BC( var_0 )
{
    var_1 = strtok( var_0, "_" );
    var_2 = "";

    for ( var_3 = 0; var_3 < var_1.size - 1; var_3++ )
    {
        var_4 = "_";

        if ( var_3 == var_1.size - 2 )
            var_4 = "";

        var_2 = var_2 + var_1[var_3] + var_4;
    }

    return var_2;
}
