// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    precachemodel( "weapon_javelin_tactics_friendly" );
    precachemodel( "weapon_smaw_tactics_friendly" );
    precachemodel( "vehicle_gaz_tigr_base_tactics_enemy" );
    precachemodel( "vehicle_x4walker_wheels_tactics_friendly" );
    precachemodel( "weapon_dshk_turret_tactics_enemy" );
    precachemodel( "vehicle_pdrone_tactics_friendly" );
    precachemodel( "vehicle_walker_tank_tactics_enemy" );
    precachemodel( "weapon_rpg7_tactics_friendly" );
    common_scripts\utility::flag_init( "tactics_mode_on" );
    level._id_95A3 = [];
    level._id_95A2 = [];
    level._id_95A4 = [];
    _id_0321::_id_092D( "axis", ::_id_633F );
}

_id_094E( var_0 )
{
    if ( !isdefined( level._id_95A3 ) )
        return;

    if ( issubstr( var_0.classname, "vehicle" ) )
        var_0 thread _id_7CC3();

    if ( issubstr( var_0.classname, "x4walker" ) )
        var_0 thread _id_7CBE();

    level._id_95A3[level._id_95A3.size] = var_0;
}

_id_7CA9( var_0 )
{
    var_0 _id_7C8B();
}

_id_634A()
{
    level.player endon( "death" );
    level.player endon( "end_tactics_mode" );
    level.player thread _id_6339();

    for (;;)
    {
        if ( level.player buttonpressed( "DPAD_UP" ) )
        {
            foreach ( var_1 in level._id_95A3 )
            {
                if ( !isdefined( var_1 ) )
                    continue;

                if ( var_1._id_95A5 == "objective" && !_id_0321::_id_559A( level._id_95A2, var_1 ) )
                {
                    level._id_95A2[level._id_95A2.size] = var_1;
                    continue;
                }

                if ( var_1._id_95A5 == "tool" && !_id_0321::_id_559A( level._id_95A4, var_1 ) )
                    level._id_95A4[level._id_95A4.size] = var_1;
            }

            if ( !common_scripts\utility::_id_3C77( "tactics_mode_on" ) )
            {
                level.player notify( "start_tactics_mode" );
                thread _id_20BF();
                thread _id_33CA( level.player, level._id_95A2, level._id_95A4 );
            }

            common_scripts\utility::flag_set( "tactics_mode_on" );
        }
        else
        {
            if ( common_scripts\utility::_id_3C77( "tactics_mode_on" ) )
            {
                level.player notify( "stop_tactics_mode" );
                thread _id_20BE();
            }

            common_scripts\utility::_id_3C7B( "tactics_mode_on" );
        }

        waitframe();
    }
}

_id_20BF()
{
    foreach ( var_1 in level._id_95A3 )
    {
        if ( isdefined( var_1 ) )
            var_1 setmodel( var_1._id_95A1 );
    }
}

_id_20BE()
{
    foreach ( var_1 in level._id_95A3 )
    {
        if ( isdefined( var_1 ) )
            var_1 setmodel( var_1._id_6C4C );
    }
}

_id_33C9( var_0, var_1 )
{
    level.player endon( "stop_tactics_mode" );
    level.player endon( "death" );

    for (;;)
    {
        foreach ( var_3 in var_0 )
        {
            foreach ( var_5 in var_1 )
            {
                if ( !isdefined( var_5 ) || isdefined( var_5._id_66ED ) && var_5._id_66ED )
                    continue;
            }
        }

        waitframe();
    }
}

_id_33CA( var_0, var_1, var_2 )
{
    foreach ( var_4 in var_1 )
        var_4 thread _id_33CB( var_0 );

    foreach ( var_7 in var_2 )
        var_7 thread _id_33CC( var_0 );
}

_id_33CB( var_0 )
{
    if ( !isdefined( self._id_2D91 ) )
        return;

    self._id_33D7 = 1;
    var_1 = common_scripts\utility::_id_8FFC();
    var_1 _id_5DC2( self, undefined, ( 0, 0, 72 ) );
    var_2 = _func_19B( var_0 );
    var_2 _meth_80C0( var_1 );
    var_2._id_0134 = 1;
    var_2 settext( self._id_2D91 );
    var_2.color = ( 1, 0.44, 0.39 );
    var_2.alpha = 1;
    var_2.alignx = "center";
    var_2.aligny = "middle";
    var_2 thread _id_8080( var_1, var_0 );
    var_2 _meth_8083( 60, 999999, 0 );
    _id_A678( var_0 );
    var_2 destroy();
    var_1 delete();

    if ( isdefined( self ) )
        self._id_33D7 = undefined;
}

_id_33CC( var_0 )
{
    if ( !isdefined( self._id_2D91 ) )
        return;

    self._id_33D7 = 1;
    var_1 = common_scripts\utility::_id_8FFC();
    var_1 _id_5DC2( self, undefined, ( 0, 0, 72 ) );
    var_2 = _func_19B( var_0 );
    var_2 _meth_80C0( var_1 );
    var_2._id_0134 = 1;
    var_2 settext( self._id_2D91 );
    var_2.color = ( 0.3, 1, 0.6 );
    var_2.alpha = 0.5;
    var_2.alignx = "center";
    var_2.aligny = "middle";
    var_2._id_01D9 = -0.5;
    var_2 thread _id_8080( var_1, var_0 );
    var_2 _meth_8083( 60, 999999, 0 );
    var_3 = _func_19B( var_0 );
    var_3 _meth_80C0( var_1 );
    var_3._id_0134 = 1;
    var_3.color = ( 0.3, 1, 0.6 );
    var_3.alpha = 0.5;
    var_3.alignx = "center";
    var_3.aligny = "middle";
    var_3._id_01D9 = 0.5;
    var_3 thread _id_8080( var_1, var_0 );
    var_3 thread _id_4F61( var_1, var_0 );
    _id_A678( var_0 );
    var_2 destroy();
    var_3 destroy();
    var_1 delete();

    if ( isdefined( self ) )
        self._id_33D7 = undefined;
}

_id_A678( var_0 )
{
    self endon( "death" );
    var_0 endon( "stop_tactics_mode" );
    var_0 endon( "death" );
    level waittill( "forever" );
}

_id_8080( var_0, var_1 )
{
    self endon( "death" );

    for (;;)
    {
        self.fontscale = common_scripts\utility::_id_5D93( distance( var_0.origin, var_1 geteye() ), 16, 1024, 2.5, 1.5 );
        waitframe();
    }
}

_id_4F61( var_0, var_1 )
{
    self endon( "death" );
    wait 0.8;

    for (;;)
    {
        var_2 = distance( var_0.origin, var_1 geteye() ) / 39.37008;
        self settext( int( var_2 + 0.5 ) );
        waitframe();
    }
}

_id_5DC2( var_0, var_1, var_2 )
{
    thread _id_5DC3( var_0, var_1, var_2 );
}

_id_A026()
{
    self notify( "stop_link_with_world_offset" );
}

_id_5DC3( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_0 endon( "death" );
    self endon( "stop_link_with_world_offset" );

    for (;;)
    {
        waittillframeend;

        if ( isdefined( var_1 ) )
            self.origin = var_0 gettagorigin( var_1 ) + var_2;
        else
            self.origin = var_0.origin + var_2;

        waitframe();
    }
}

_id_633F()
{
    level.player endon( "death" );

    if ( !issubstr( self.classname, "rpg" ) )
        return;

    self waittill( "weapon_dropped", var_0 );

    if ( isdefined( var_0 ) && issubstr( var_0.classname, "rpg" ) )
        var_0 _id_095B();
}

_id_095B()
{
    self._id_2D91 = "SMAW";
    self._id_6C4C = self.model;
    self._id_95A1 = "weapon_smaw_tactics_friendly";
    self._id_95A5 = "tool";
    level._id_95A3 = common_scripts\utility::_id_0F6F( level._id_95A3, self );
    thread _id_7C8F();
    thread _id_7C8E();
}

_id_7C8F()
{
    level.player endon( "death" );
    level.player endon( "end_tactics_mode" );

    for (;;)
    {
        level.player waittill( "pickup", var_0 );

        if ( var_0 == self )
            _id_7C8B();
    }
}

_id_7C8E()
{
    level.player endon( "death" );
    level.player endon( "end_tactics_mode" );

    while ( isdefined( self ) )
        waitframe();

    _id_7C8B();
}

_id_6339()
{
    level.player endon( "death" );
    level.player endon( "end_tactics_mode" );

    for (;;)
    {
        level.player waittill( "pickup", var_0, var_1 );

        if ( isdefined( var_1 ) && issubstr( var_1.classname, "smaw_nolock_fusion" ) )
            var_1 _id_095B();
    }
}

_id_7CC3()
{
    level.player endon( "death" );
    level.player endon( "end_tactics_mode" );
    self waittill( "death" );
    level._id_95A3 = common_scripts\utility::_id_0F93( level._id_95A3, self );
    level._id_95A4 = common_scripts\utility::_id_0F93( level._id_95A4, self );
    level._id_95A2 = common_scripts\utility::_id_0F93( level._id_95A2, self );

    if ( isdefined( self ) && isdefined( self._id_615C ) && isdefined( self._id_615C[0] ) )
    {
        level._id_95A3 = common_scripts\utility::_id_0F93( level._id_95A3, self._id_615C[0] );
        level._id_95A4 = common_scripts\utility::_id_0F93( level._id_95A4, self._id_615C[0] );
        level._id_95A2 = common_scripts\utility::_id_0F93( level._id_95A2, self._id_615C[0] );
    }
}

_id_7CBE()
{
    level.player endon( "death" );
    self endon( "death" );
    level.player endon( "end_tactics_mode" );
    self waittill( "vehicle_mount" );
    thread _id_0981();
    _id_7C8B();
}

_id_0981()
{
    level.player endon( "death" );
    self endon( "death" );
    level.player endon( "end_tactics_mode" );
    self waittill( "vehicle_dismount" );
    _id_094E( self );
}

_id_7C8B()
{
    if ( !isdefined( level._id_95A3 ) )
        return;

    if ( _id_0321::_id_559A( level._id_95A3, self ) )
        level._id_95A3 = common_scripts\utility::_id_0F93( level._id_95A3, self );

    if ( _id_0321::_id_559A( level._id_95A4, self ) )
        level._id_95A4 = common_scripts\utility::_id_0F93( level._id_95A4, self );
    else if ( _id_0321::_id_559A( level._id_95A2, self ) )
        level._id_95A2 = common_scripts\utility::_id_0F93( level._id_95A2, self );
}
