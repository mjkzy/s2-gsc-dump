// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_9E0C( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    var_2 = undefined;
    var_3 = 0;

    if ( var_1 && _id_2152( var_0 ) || !var_1 )
    {
        var_4 = spawnstruct();

        if ( _id_40CC( var_0, var_4 ) )
        {
            self._id_A371 = gettime();

            if ( 1 )
            {
                var_5 = 0.5;
                var_6 = _id_0324::_id_0E2D( self._id_7E7F, self._id_A390 );
                _id_0326::_id_1794( self._id_7E7F, var_5, var_6._id_7E6C["aim_5"] );
            }

            var_2 = _func_065( var_4.animation ) * 1000 + gettime();
            self _meth_8148( var_4.animation, 1.0, 0.2 );
            _id_60D1( var_2, var_4 );
            self _meth_8146( var_4.animation, 0.0, 0.2 );
            var_3 = 1;
        }

        self._id_A371 = gettime();
    }

    return var_3;
}

_id_2152( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( !isdefined( self._id_A371 ) )
        self._id_A371 = 0.0;

    var_1 = 0.015000001;

    if ( gettime() > self._id_A371 + 3000.0 && _func_211( var_0.origin, self.origin ) < 10000.0 && _func_0A5( 0.0, 1.0 ) < var_1 )
        return 1;
    else
        return 0;
}

_id_40CC( var_0, var_1 )
{
    var_2 = _id_0324::_id_0E2D( self._id_7E7F, self._id_A390 );
    var_3 = 999999999;

    for ( var_4 = 1; var_4 < 9; var_4++ )
    {
        var_5 = "melee_" + var_4;
        var_6 = var_2._id_7E6C[var_5];

        if ( !isdefined( var_6 ) )
            continue;

        var_7 = var_2._id_60DD[var_5];
        var_8 = self gettagorigin( var_7 );
        var_9 = _func_0AF( distancesquared( var_8, var_0.origin ), distancesquared( var_8, var_0 geteye() ) );

        if ( var_9 > 2500 )
            continue;

        if ( var_9 < var_3 )
        {
            var_1._id_00D4 = var_5;
            var_1.animation = var_6;
            var_1._id_95A6 = var_7;
            var_1.radius = var_2._id_60D9[var_5];
            var_1._id_2994 = var_2._id_60D3[var_5];
        }
    }

    if ( isdefined( var_1._id_00D4 ) )
        return 1;
    else
        return 0;
}

_id_60D1( var_0, var_1 )
{
    var_2 = level.player;
    var_3 = 0;

    if ( !isdefined( var_1._id_95A6 ) )
        var_1._id_95A6 = "TAG_ORIGIN";

    if ( !isdefined( var_1.radius ) )
        var_1.radius = 25.0;

    var_4 = spawnstruct();

    while ( gettime() < var_0 )
    {
        var_5 = self gettagorigin( var_1._id_95A6 );
        var_6 = _func_0AF( distancesquared( var_5, var_2.origin ), distancesquared( var_5, var_2 geteye() ) );
        var_7 = _id_55B7( var_4, var_1 );

        if ( var_7 )
        {
            if ( var_6 < var_1.radius * var_1.radius )
            {
                if ( !var_3 )
                {
                    var_3 = 1;
                    thread _id_0F23( self, var_2, var_5, var_1 );
                }
            }
        }
        else
            var_3 = 0;

        waitframe();
    }

    var_2._id_5F5F = undefined;
}

_id_55B7( var_0, var_1 )
{
    if ( isdefined( var_0._id_66F3 ) && var_0._id_66F3 )
        return 1;

    if ( !isdefined( var_0._id_2901 ) )
    {
        var_2 = _func_2C7( var_1.animation, "melee_", 1 );

        if ( var_2.size == 0 )
        {
            var_0._id_66F3 = 1;
            return 1;
        }

        var_3 = _func_065( var_1.animation );
        var_0._id_6AAC = [];
        var_0._id_69A8 = [];
        var_0._id_2901 = 0;
        var_4 = 1;

        for ( var_5 = 0; var_5 < var_2.size; var_5++ )
        {
            if ( var_4 )
            {
                if ( var_2[var_5]["name"] == "melee_on" )
                {
                    var_0._id_6AAC[var_0._id_6AAC.size] = var_2[var_5]["time"] * 1000.0 * var_3 + gettime();
                    var_4 = 0;
                }

                continue;
            }

            if ( var_2[var_5]["name"] == "melee_off" )
            {
                var_0._id_69A8[var_0._id_69A8.size] = var_2[var_5]["time"] * 1000.0 * var_3 + gettime();
                var_4 = 1;
            }
        }

        if ( var_0._id_6AAC.size > var_0._id_69A8.size )
            var_0._id_69A8[var_0._id_69A8.size] = 1000.0 * var_3 + gettime();
    }

    var_5 = var_0._id_2901;

    if ( var_5 >= var_0._id_6AAC.size )
        return 0;

    if ( gettime() > var_0._id_69A8[var_5] )
    {
        var_0._id_2901++;
        var_5 = var_0._id_2901;
    }

    if ( var_5 >= var_0._id_6AAC.size )
        return 0;

    if ( var_0._id_6AAC[var_5] <= gettime() && gettime() <= var_0._id_69A8[var_5] )
        return 1;
    else
        return 0;
}

_id_0F23( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_3._id_980E ) )
        var_3._id_980E = 1;
    else
        var_3._id_980E++;

    var_4 = var_1 _meth_8563();

    if ( var_4 )
        var_1 _meth_80E7();

    var_1 _meth_8059( var_3._id_2994, var_2, var_0, var_0 );

    if ( var_4 )
        var_1 _meth_80E6();

    if ( var_3._id_980E >= 3 || var_1.health < 10 )
    {
        if ( var_1 _id_032E::_id_55B4() )
        {
            var_5 = var_1._id_AA83 gettagorigin( "tag_player" );
            var_6 = var_1._id_AA83 _meth_8181( "tag_player" );
            var_1._id_5F5F = var_0;

            while ( var_1 _id_032E::_id_55B4() )
                waitframe();

            var_1 thread _id_9DED( var_5, var_6, var_5, var_2 - var_0.origin );
        }
    }
}

_id_9DED( var_0, var_1, var_2, var_3 )
{
    var_4 = common_scripts\utility::_id_8FFC();
    var_4.origin = var_0;
    var_4.angles = var_1;
    self _meth_807A( var_4, "tag_origin" );
    var_5 = bullettrace( level.player geteye(), level.player geteye() - 500, 0 );
    var_3 = ( var_3[0], var_3[1], 0 );
    var_6 = 0.25;
    var_7 = 25;
    var_8 = 360;
    var_9 = 45;
    var_10 = var_5["position"] + ( 0, 0, 60 );
    var_4 _id_9DEC( var_6, var_7, var_8, var_9, var_10, "heavy" );
    var_6 = 0.4;
    var_7 = 105;
    var_8 = 360;
    var_9 = 255;
    var_10 = var_10 + var_3;
    var_4 _id_9DEC( var_6, var_7, var_8, var_9, var_10, "light" );
    var_6 = 0.6;
    var_7 = 95;
    var_8 = 200;
    var_9 = 155;
    var_10 = var_10 + var_3;
    var_4 _id_9DEC( var_6, var_7, var_8, var_9, var_10, "heavy" );
    var_6 = 0.6;
    var_7 = 0;
    var_8 = var_1[1];
    var_9 = 0;
    var_4 _id_9DEC( var_6, var_7, var_8, var_9, var_10, "heavy" );
    level.player _meth_8057();
    var_4 delete();
    waitframe();
    _id_0331::_id_4877();
}

_id_9DEC( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_1 ) )
        var_1 = self.angles[0];

    if ( !isdefined( var_2 ) )
        var_2 = self.angles[1];

    if ( !isdefined( var_3 ) )
        var_3 = self.angles[2];

    if ( !isdefined( var_4 ) )
        var_4 = self.origin;

    self _meth_82B1( var_4, var_0, 0, 0 );
    self _meth_83E5( ( var_1, var_2, var_3 ), var_0, 0, 0 );
    _func_17F( 1, var_0 * 2, self.origin, 500 );

    if ( isdefined( var_5 ) )
    {
        if ( var_5 == "heavy" )
            level.player _meth_809F( "damage_heavy" );
        else if ( var_5 == "light" )
            level.player _meth_809F( "damage_light" );
    }

    wait( var_0 );
}
