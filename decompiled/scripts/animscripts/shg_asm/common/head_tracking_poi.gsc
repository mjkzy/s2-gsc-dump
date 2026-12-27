// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5245()
{
    setdvarifuninitialized( "ai_poi_debug", 0 );
    waittillframeend;
    level._id_4BFC = common_scripts\utility::_id_46B7( "poi", "targetname" );

    foreach ( var_1 in level._id_4BFC )
    {
        var_1._id_4C02 = 1;

        if ( !isdefined( var_1._id_8276 ) )
            var_1._id_8276 = 300;

        var_1._id_4BFB = 0;

        if ( isdefined( var_1._id_826F ) )
            var_1._id_4BFB = var_1._id_826F;

        var_1._id_4BFD = 2;

        if ( isdefined( var_1._id_8270 ) )
            var_1._id_4BFD = var_1._id_8270;

        if ( isdefined( var_1._id_8271 ) )
        {
            var_2 = strtok( var_1._id_8271, " " );

            if ( isdefined( var_2[0] ) )
                var_1._id_99E2 = _func_0AD( var_2[0] ) * 1000;

            if ( isdefined( var_2[1] ) )
                var_1._id_99E1 = _func_0AD( var_2[1] ) * 1000;
        }
        else
        {
            var_1._id_99E2 = 2000;
            var_1._id_99E1 = 4000;
        }
    }
}

_id_4BFF( var_0 )
{
    return var_0._id_4C02 * distancesquared( var_0.origin, self.origin );
}

_id_4BFA( var_0 )
{
    var_1 = _func_211( var_0.origin, self.origin );
    var_2 = var_1 <= var_0._id_8276 * var_0._id_8276;

    if ( !var_2 )
    {
        if ( !common_scripts\utility::_id_0F79( self._id_4BFE, var_0 ) )
            self._id_4BFE = common_scripts\utility::_id_0F6F( self._id_4BFE, var_0 );

        return 0;
    }

    var_3 = common_scripts\utility::_id_0F79( self._id_4BFE, var_0 );

    if ( !var_3 )
        return 0;

    var_4 = 90;

    if ( !common_scripts\utility::within_fov( self.origin, self.angles, var_0.origin, _func_0A7( var_4 ) ) )
        return 0;

    var_5 = self._id_4BD6._id_4BE8;

    if ( !isdefined( var_5 ) )
        var_5 = animscripts\shg_asm\blackboard::_id_1772( "aim_at_target" );

    if ( ( !isdefined( var_5 ) || var_0 != var_5 ) && isdefined( var_0._id_4BFD ) && var_0._id_4C02 > var_0._id_4BFD )
        return 0;

    var_6 = _func_07F( self geteye(), var_0.origin, 0, undefined );

    if ( !var_6 )
        return 0;

    return 1;
}

_id_4C00()
{
    self endon( "death" );
    var_0 = undefined;
    var_1 = undefined;
    var_2 = undefined;
    self._id_4C01 = 0;
    animscripts\shg_asm\blackboard::_id_177C( "headtrack_current_poi", var_1 );
    waitframe();
    var_3 = level._id_4BFC;

    if ( !isdefined( var_3 ) )
        var_3 = [];

    self._id_4BFE = [];
    self._id_4BFE = common_scripts\utility::_id_0F73( self._id_4BFE, var_3 );

    for (;;)
    {
        var_4 = animscripts\shg_asm\blackboard::_id_1772( "headtrack_script_override" );

        if ( !isdefined( var_4 ) )
        {
            var_5 = undefined;

            if ( self._id_0AB2._id_3629 )
            {
                var_6 = 0;
                var_7 = [];

                if ( isdefined( self.grenade ) )
                {
                    if ( !isdefined( self.grenade._id_4C02 ) )
                    {
                        self.grenade._id_4C02 = 0;
                        self.grenade._id_8276 = 1.5 * _func_1FE( _func_280( self.grenade ) );
                        self.grenade._id_99E2 = 2000;
                        self.grenade._id_99E1 = 4000;
                        self.grenade._id_4BFB = 1;
                        self.grenade._id_4BFD = 2;
                        self._id_4BFE = common_scripts\utility::_id_0F6F( self._id_4BFE, self.grenade );
                    }

                    if ( _id_4BFA( self.grenade ) )
                        var_6 = 1;
                }

                if ( !isdefined( self._id_0088 ) )
                {
                    foreach ( var_9 in level._id_4BFC )
                    {
                        if ( !isdefined( var_9 ) || _func_279( var_9 ) )
                            continue;

                        if ( _id_4BFA( var_9 ) )
                            var_7 = common_scripts\utility::_id_0F6F( var_7, var_9 );
                    }

                    if ( var_6 && !common_scripts\utility::_id_0F79( var_7, self.grenade ) )
                        var_7 = common_scripts\utility::_id_0F6F( var_7, self.grenade );

                    var_11 = 999999999;

                    foreach ( var_13 in var_7 )
                    {
                        var_14 = _id_4BFF( var_13 );

                        if ( var_14 < var_11 )
                        {
                            var_5 = var_13;
                            var_11 = var_14;
                        }
                    }
                }
                else if ( var_6 )
                    var_5 = self.grenade;
                else
                    var_5 = undefined;
            }

            if ( isdefined( var_1 ) && gettime() > var_2 )
            {
                self._id_4BFE = common_scripts\utility::_id_0F93( self._id_4BFE, var_1 );

                if ( isdefined( var_5 ) && var_5 == var_1 )
                    var_5 = undefined;

                var_1 = undefined;
            }

            if ( isdefined( var_5 ) )
            {
                if ( !isdefined( var_1 ) || var_5 != var_1 )
                {
                    var_5._id_4C02++;
                    var_1 = var_5;
                }
            }

            var_1 = var_5;

            if ( !isdefined( var_1 ) )
            {
                if ( isdefined( var_0 ) )
                {
                    if ( isdefined( var_0._id_4C02 ) )
                        var_0._id_4C02--;

                    self notify( "stop_poi_type_watcher" );

                    if ( self._id_4C01 )
                    {
                        animscripts\shg_asm\blackboard::_id_177C( "headtrack_target_poi_endtime", gettime() );
                        self._id_4C01 = 0;
                        _id_0290::_id_0A76();
                    }
                    else
                        animscripts\shg_asm\soldier\common\shared::_id_8515( var_0, 0, "dynamic_poi" );
                }
            }
            else if ( !isdefined( var_0 ) || var_1 != var_0 )
            {
                if ( isdefined( var_0 ) && isdefined( var_0._id_4C02 ) )
                    var_0._id_4C02--;

                if ( self._id_0794._id_64B0 == "walk" && !var_1._id_4BFB )
                {
                    self._id_4C01 = 1;
                    _id_0290::_id_0ACA( var_1 );
                }
                else
                    animscripts\shg_asm\soldier\common\shared::_id_8515( var_1, 1, "dynamic_poi" );

                childthread _id_7537( var_1 );

                if ( isdefined( var_1._id_99E2 ) && isdefined( var_1._id_99E1 ) )
                    var_2 = gettime() + _func_0A5( var_1._id_99E2, var_1._id_99E1 );
                else
                    var_2 = gettime() + var_1._id_99E2;
            }

            animscripts\shg_asm\blackboard::_id_177C( "headtrack_current_poi", var_1 );
            var_0 = var_1;
        }

        wait 0.3;
    }
}

_id_7537( var_0 )
{
    self endon( "stop_poi_type_watcher" );
    var_1 = self._id_4C01;

    while ( isdefined( var_0 ) )
    {
        var_2 = animscripts\shg_asm\blackboard::_id_1772( "headtrack_script_override" );

        if ( !isdefined( var_2 ) )
        {
            if ( self._id_0794._id_64B0 == "walk" && !var_0._id_4BFB )
                self._id_4C01 = 1;
            else
                self._id_4C01 = 0;

            if ( self._id_4C01 != var_1 )
            {
                if ( var_1 )
                {
                    animscripts\shg_asm\blackboard::_id_177C( "headtrack_target_poi_endtime", gettime() );
                    _id_0290::_id_0A76();
                    animscripts\shg_asm\soldier\common\shared::_id_8515( var_0, 1, "dynamic_poi" );
                }
                else
                {
                    _id_0290::_id_0ACA( var_0 );
                    animscripts\shg_asm\soldier\common\shared::_id_8515( var_0, 0, "dynamic_poi" );
                }
            }

            var_1 = self._id_4C01;
        }

        wait 0.2;
    }
}
