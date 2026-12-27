// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

precache()
{
    precachemodel( "npc_usa_shovel" );
    precachemodel( "npc_ger_combat_knife" );
    precachemodel( "npc_ger_luger_base" );
    precachemodel( "npc_ger_frag_base" );
    precachemodel( "npc_usa_m1911_base" );
    precachemodel( "npc_usa_combat_knife" );
}

main()
{
    if ( getdvarint( "2357", 1 ) == 0 )
    {
        self._id_1075 = spawnstruct();
        self._id_1075._id_2F74 = 1;
        return;
    }

    animscripts\shg_asm\asm_init::_id_1072();
    animscripts\shg_asm\asm_init::_id_1073();
    thread _id_02A8::_id_2A3E();
    thread _id_1711();
    thread _id_3E74();
    thread _id_8F05();
    thread _id_0854();

    if ( self.team == "axis" )
        thread _id_146A();
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
}

_id_8F05()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "playeradsnearby" );
        animscripts\shg_asm\blackboard::_id_177C( "last_player_ads_aim_blocked_time", gettime() );
    }
}

_id_146A()
{
    self endon( "arrested" );
    var_0 = self;
    var_1 = level.player;
    var_0 endon( "death" );
    var_1 endon( "death" );

    for (;;)
    {
        var_2 = self._id_0AB2._id_146B;
        var_3 = int( var_2 * 20 );
        wait( var_2 );

        if ( isdefined( var_0._id_5F6E ) && var_0._id_5F6E )
            continue;

        var_4 = var_0 _id_0323::_id_A3F2();

        if ( isdefined( var_4 ) )
            var_0._id_0069 = var_4;
        else
        {
            var_5 = 0.35;

            if ( !var_1 _meth_8479() )
            {
                var_6 = var_0 geteye();
                var_7 = var_1 geteye();
                var_8 = vectornormalize( var_6 - var_7 );
                var_9 = anglestoforward( var_1 getplayerangles() );
                var_10 = vectordot( var_8, var_9 );
                var_11 = 0.819;
                var_12 = 0.642;

                if ( var_10 > var_11 )
                    var_5 = 0.0;
                else if ( var_10 > var_12 )
                {
                    var_13 = 1 - _func_0AE( ( var_10 - var_12 ) / ( var_11 - var_12 ) );
                    var_5 = 0.0 + 0.35 * var_13;
                }
            }

            if ( var_5 > 0.99 )
                var_5 = 0.99;

            var_0._id_0069 = var_5;
        }
    }
}

_id_0854()
{
    self endon( "death" );
    self._id_0B67._id_0857 = 1;

    if ( self.team != "axis" )
        return;

    for (;;)
    {
        wait( self._id_0AB2._id_0855 );

        if ( isdefined( self._id_0088 ) && isplayer( self._id_0088 ) )
        {
            var_0 = self._id_0088._id_489A._id_625A + animscripts\shg_asm\soldier\common\shared::_id_4159() * self._id_0088._id_489A._id_625C;

            if ( self _meth_81BB( self._id_0088, var_0 ) )
            {
                self._id_0B67._id_0857 = 0;
                continue;
            }

            self._id_0B67._id_0857 = max( self._id_0B67._id_0857, 1 );

            if ( self _meth_81B9( self._id_0088 ) )
            {
                self._id_0B67._id_0857 = _func_0AF( self._id_0B67._id_0857 + 0.05 * self._id_0088._id_489A._id_0858, self._id_0088._id_489A._id_0856 );
                continue;
            }

            self._id_0B67._id_0857 = 1;
        }
    }
}

_id_3E74()
{
    self endon( "death" );
    var_0 = gettime();

    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() || animscripts\shg_asm\soldier\common\shared::_id_557F() )
        return;

    var_1 = 4000;
    var_2 = 3000;
    var_3 = 2000;
    var_4 = 0;

    for (;;)
    {
        var_5 = self._id_0AB2._id_3E75;
        var_6 = int( var_5 * 20 );
        wait( var_5 );

        if ( animscripts\shg_asm\asm_interface::_id_1058( self._id_015D ) )
        {
            var_7 = gettime();
            var_8 = animscripts\shg_asm\blackboard::_id_1772( "force_frantic" );

            if ( var_8 )
                var_0 = var_7 + 2 * var_5;
            else if ( isdefined( self._id_0088 ) )
            {
                if ( self._id_015D == "pain" )
                    var_0 = var_7 + var_1;
                else if ( animscripts\shg_asm\soldier\common\shared::_id_561F() || self _meth_8160() )
                    var_0 = var_7 + var_2;
                else if ( isdefined( self.grenade ) )
                    var_0 = var_7 + var_3;
            }

            var_9 = var_7 < var_0;

            if ( self._id_015D == "melee" || self._id_002F )
                var_9 = 0;

            if ( var_9 )
            {
                if ( !var_4 )
                {
                    animscripts\shg_asm\soldier\common\shared::_id_84AA( 1 );
                    var_4 = 1;
                }
            }
            else if ( var_4 )
            {
                animscripts\shg_asm\soldier\common\shared::_id_84AA( 0 );
                var_4 = 0;
            }
        }
    }
}

_id_1711()
{
    if ( isdefined( level._id_2F8A ) )
        return;

    self endon( "death" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );
        var_0 thread _id_0321::_id_485C();
    }
}
