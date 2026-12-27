// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_4904( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0 ) )
        return;

    if ( !isdefined( var_2 ) )
        var_2 = "NONE";

    if ( !isdefined( var_2 ) || var_2 != "guy_change_seats" )
    {

    }

    if ( !isdefined( self ) )
        return;

    if ( !isdefined( self._id_01C8 ) )
        return;

    var_3 = self.classname;
    var_4 = level._id_A2CC[var_3];
    var_5 = level._id_A2CC[var_3].size;
    self._id_1143[self._id_1143.size] = var_0;
    var_6 = _id_855D( var_0, var_5 );

    if ( !isdefined( var_6 ) )
        return;

    if ( _id_0328::_id_55EB( var_6 ) )
        var_0._id_3401 = 1;

    var_7 = _id_0E2D( self, var_6 );
    self._id_A20A[var_6] = 1;
    var_0._id_A390 = var_6;
    var_0._id_A345 = 0;

    if ( isdefined( var_7._id_2CAC ) )
    {
        var_0._id_2CAC = var_7._id_2CAC;

        if ( isdefined( var_7._id_2CE4 ) )
            self._id_2CE2 = var_0._id_2CAC;
    }

    if ( isdefined( var_7._id_2CE4 ) )
    {
        self._id_2CE2 = self._id_2CE2 + var_7._id_2CE4;
        var_0._id_2CAC = self._id_2CE2;
    }

    var_0._id_7E7F = self;
    var_0._id_6C34 = var_0.health;
    var_0._id_A342 = var_7._id_5042;
    var_0._id_A3BF = var_7._id_9166;
    var_0._id_2A86 = var_7._id_2A86;
    var_0._id_61BB = var_7._id_61BB;
    var_0._id_2A9C = var_7._id_2AAE;
    var_0._id_9169 = 0;

    if ( isdefined( var_7._id_45DF ) && !_func_0C0( var_7._id_45DF ) )
    {
        var_0._id_426E = _func_065( var_7._id_45DF );
        var_0._id_426C = var_7._id_45DF;
    }

    var_0._id_0013 = 1;
    _id_4925( var_0, var_7 );

    if ( var_0.classname == "script_model" )
    {
        if ( isdefined( var_7._id_2A83 ) && var_0._id_0013 && ( !isdefined( var_0._id_8101 ) || var_0._id_8101 ) )
            thread _id_48FB( var_0, var_7 );
    }

    if ( !isdefined( var_0._id_A342 ) )
        var_0._id_0013 = 1;

    if ( var_2 != "guy_change_seats" )
        self._id_7E77[self._id_7E77.size] = var_0;

    thread _id_490E( var_0, var_6 );

    if ( var_0.classname != "script_model" && _id_0321::_id_8FA3( var_0 ) )
        return;

    var_8 = _id_A2DA( var_7 );
    var_9 = _id_A2D9( var_7 );
    _id_A62A( var_0, var_7._id_8C6E, var_7._id_8C6F, var_7._id_5DC4, var_7._id_560B, var_7._id_7594 );

    if ( _func_0C1( var_0 ) )
    {
        var_0 _meth_81C1( var_8, var_9, 99999 );
        var_0._id_0794._id_2F8E = var_0._id_0794._id_2F8D;
        var_0._id_0794._id_2F8D = 1;

        if ( _id_564C( var_7 ) )
            var_0 _id_0321::_id_48D9();
        else if ( _id_564B( var_7 ) )
        {
            var_0 _id_0321::_id_7004( var_0._id_01D0, "back" );
            var_0 _id_0321::_id_7004( var_0._id_8C3C, "right" );
        }

        if ( _id_4926( var_7 ) )
            thread _id_491B( var_0, var_6, var_1 );
    }
    else
    {
        if ( _id_564C( var_7 ) )
            _id_2E3D( var_0, "weapon_" );

        var_0.origin = var_8;
        var_0.angles = var_9;
    }

    if ( _id_0328::_id_55EB( var_6 ) && isdefined( var_4[0]._id_2A83 ) )
        thread _id_0328::_id_4A94( var_0 );

    self notify( "guy_entered", var_0, var_6 );
    var_0 notify( "guy_entered_seat" );

    if ( isdefined( var_7._id_A393 ) )
        self thread [[ var_7._id_A393 ]]();

    if ( isdefined( var_7._id_7E6E ) )
    {
        var_10 = var_0 [[ var_7._id_7E6E ]]();

        if ( !isdefined( var_10 ) || var_10 )
            return;
    }

    if ( isdefined( self._id_6E52 ) )
        var_0._id_6E52 = 1;

    if ( isdefined( var_7._id_451C ) )
        thread [[ var_7._id_451C ]]( var_0, var_6 );
    else
        thread _id_4910( var_0, var_6 );
}

_id_4925( var_0, var_1 )
{
    if ( isdefined( var_1._id_2A83 ) && _func_0C0( var_1._id_2A83 ) )
    {
        var_2 = getfirstarraykey( var_1._id_2A83 );
        var_0._id_2A9B = var_1._id_2A83[var_2];
    }
    else
        var_0._id_2A9B = var_1._id_2A83;

    if ( isdefined( var_0._id_2A9B ) && !isdefined( var_0._id_5F6E ) && _id_A2D2() )
    {
        if ( !_id_0328::_id_55EB( var_1._id_7594 ) || _id_A2D1() )
        {
            var_0._id_0013 = !isdefined( var_0._id_8101 ) || var_0._id_8101;

            if ( isdefined( var_1._id_2A8C ) && var_1._id_2A8C )
                var_0._id_6737 = var_1._id_2A8C;
            else if ( !isdefined( var_1._id_2A8C ) )
                var_0._id_6737 = 0;
        }
    }
}

_id_A2DA( var_0 )
{
    var_1 = self;

    if ( isdefined( var_0._id_560B ) && var_0._id_560B )
        var_1 = self._id_615C[var_0._id_615C];

    return var_1 gettagorigin( var_0._id_8C6E );
}

_id_A2D9( var_0 )
{
    var_1 = self;

    if ( isdefined( var_0._id_560B ) && var_0._id_560B )
        var_1 = self._id_615C[var_0._id_615C];

    return var_1 _meth_8181( var_0._id_8C6E );
}

_id_A2D1()
{
    if ( !isdefined( self._id_80FF ) )
        return 1;

    return self._id_80FF;
}

_id_A2D2()
{
    if ( !isdefined( self._id_8100 ) )
        return 1;

    return self._id_8100;
}

_id_4926( var_0 )
{
    if ( !isdefined( var_0._id_615C ) )
        return 0;

    if ( isdefined( var_0._id_615E ) && var_0._id_615E )
        return 0;

    if ( !isdefined( self._id_824C ) )
        return 1;

    return !self._id_824C;
}

_id_4996()
{
    var_0 = self.classname;
    self._id_1143 = [];

    if ( !( isdefined( level._id_A2CC ) && isdefined( level._id_A2CC[var_0] ) ) )
        return;

    var_1 = level._id_A2CC[var_0].size;

    if ( isdefined( self._id_0165 ) && self._id_0165 == "ai_wait_go" )
        thread _id_0B23();

    self._id_7FBA = [];
    self._id_A20A = [];
    self._id_4523 = [];
    self._id_2CE2 = 0;
    var_2 = level._id_A2CC[var_0];

    for ( var_3 = 0; var_3 < var_1; var_3++ )
    {
        self._id_A20A[var_3] = 0;

        if ( isdefined( self._id_824C ) && self._id_824C && isdefined( var_2[var_3]._id_176B ) && var_2[var_3]._id_176B )
            self._id_A20A[1] = 1;
    }
}

_id_5DE2( var_0 )
{
    _id_5DE1( var_0, 1 );
}

_id_48FB( var_0, var_1 )
{
    waittillframeend;
    var_0 _meth_82C3( 1 );
    var_0 endon( "death" );
    var_0._id_0013 = 0;
    var_0.health = 10150;

    if ( isdefined( var_0._id_829A ) )
        var_0.health = var_0.health + var_0._id_829A;

    var_0 endon( "jumping_out" );

    if ( isdefined( var_0._id_5F6E ) && var_0._id_5F6E )
    {
        while ( isdefined( var_0._id_5F6E ) && var_0._id_5F6E )
            waitframe();
    }

    while ( var_0.health > 10000 )
        var_0 waittill( "damage" );

    thread _id_48FD( var_0, var_1 );
}

_id_48FD( var_0, var_1 )
{
    var_2 = gettime() + _func_065( var_1._id_2A83 ) * 1000;
    var_3 = var_0.angles;
    var_4 = var_0.origin;
    var_0 = _id_2612( var_0 );
    [[ level._id_47DE ]]( "MOD_RIFLE_BULLET", "torso_upper", var_4 );
    _id_2E3D( var_0, "weapon_" );
    var_0 _meth_8055( self );
    var_0 _meth_82C2();
    var_0 _meth_8146( var_1._id_2A83 );

    if ( _func_0C1( var_0 ) )
        var_0 animscripts\shg_asm\soldier\common\shared::_id_348F();
    else
        _id_2E3D( var_0, "weapon_" );
}

_id_5DE1( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( var_0 ) )
        var_0 = _id_A324();

    common_scripts\utility::_id_3796( "unloaded" );
    common_scripts\utility::_id_3796( "loaded" );
    var_3 = [];

    for ( var_4 = 0; var_4 < var_0.size; var_4++ )
    {
        if ( isdefined( var_0[var_4]._id_829B ) )
        {
            var_3[var_3.size] = var_0[var_4];
            var_0[var_4] = undefined;
        }
    }

    foreach ( var_6 in var_0 )
        var_3[var_3.size] = var_6;

    common_scripts\utility::_id_0F8A( var_3, ::_id_41DA, var_1, var_2 );
}

_id_55F9( var_0 )
{
    for ( var_1 = 0; var_1 < self._id_7E77.size; var_1++ )
    {
        if ( self._id_7E77[var_1] == var_0 )
            return 1;
    }

    return 0;
}

_id_A324()
{
    var_0 = [];
    var_1 = _func_0CB( self._id_82B2 );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_3 = var_1[var_2];

        if ( !isdefined( var_3._id_82DC ) )
            continue;

        if ( var_3._id_82DC != self._id_82DC )
            continue;

        var_0[var_0.size] = var_3;
    }

    return var_0;
}

_id_4237()
{
    var_0 = [];
    var_1 = getentarray( "script_vehicle", "code_classname" );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_3 = var_1[var_2];

        if ( !isdefined( var_3._id_82DC ) )
            continue;

        if ( var_3._id_82DC != self._id_82DC )
            continue;

        var_0[var_0.size] = var_3;
    }

    return var_0[0];
}

_id_41DA( var_0, var_1, var_2 )
{
    if ( _id_55F9( var_0 ) )
        return;

    if ( !_id_49CF() )
        return;

    _id_4922( var_0, self, var_1, var_2 );
}

_id_49CF()
{
    if ( _id_A338() )
        return 1;

    {

    }
}

_id_A338()
{
    if ( level._id_A2CC[self.classname].size - self._id_7FBA.size )
        return 1;
    else
        return 0;
}

_id_4924( var_0, var_1 )
{
    var_1 endon( "death" );
    var_1 endon( "stop_loading" );
    var_2 = var_0 common_scripts\utility::_id_A715( "long_death", "death", "enteredvehicle" );

    if ( var_2 != "enteredvehicle" && isdefined( var_0._id_3E14 ) )
        var_1._id_A20A[var_0._id_3E14] = 0;

    var_1._id_7FBA = common_scripts\utility::_id_0F93( var_1._id_7FBA, var_0 );

    if ( var_2 == "death" )
        var_1._id_7E77 = _id_0321::_id_0F9C( var_1._id_7E77 );

    _id_A36C( var_0, var_1 );
}

_id_A36C( var_0, var_1 )
{
    if ( isdefined( var_1._id_01C8 ) && isdefined( var_1._id_A36D ) )
    {
        if ( var_1._id_7E77.size == var_1._id_A36D )
            var_1 common_scripts\utility::_id_379A( "loaded" );
    }
    else if ( !var_1._id_7FBA.size && var_1._id_7E77.size )
    {
        if ( isdefined( var_0._id_829B ) && var_0._id_829B || !var_1 _id_0328::_id_5649() )
            var_1 common_scripts\utility::_id_379A( "loaded" );
        else
            var_1 thread _id_A397();
    }
}

_id_A397()
{
    var_0 = self._id_7E77;
    _id_0323::_id_A3E3();
    common_scripts\utility::_id_379C( "unloaded" );
    var_0 = _id_0321::_id_0F9C( var_0 );
    thread _id_0323::_id_A36A( var_0 );
}

_id_7C9A( var_0 )
{
    common_scripts\utility::_id_A70A( "unload", "death" );
    var_0 _id_0321::_id_93D8();
}

_id_A327( var_0, var_1, var_2 )
{
    var_3 = [];

    foreach ( var_5 in var_1 )
    {
        var_6 = _id_0E2D( var_0, var_5 );

        if ( _func_0C0( var_6._id_451A ) )
        {
            [var_8, var_9] = var_0 _id_0331::_id_A628( var_6._id_8C6E, var_6._id_560B, var_5, var_2, var_6._id_451A, var_6._id_A328 );
            var_3[var_5] = var_0 _id_A629( var_8, var_6._id_8C6E, var_6._id_560B, var_5, var_9 );
        }
        else
            var_3[var_5] = var_0 _id_A629( var_6._id_451A, var_6._id_8C6E, var_6._id_560B, var_5, var_6._id_A328 );
    }

    var_11 = common_scripts\utility::_id_4461( var_2, var_3 );
    return var_11;
}

_id_4922( var_0, var_1, var_2, var_3, var_4 )
{
    var_1 endon( "stop_loading" );
    var_5 = var_1;

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    var_6 = level._id_A2CC[var_1.classname];

    if ( isdefined( var_1._id_7FD5 ) )
    {
        var_1 thread [[ var_1._id_7FD5 ]]( var_0 );
        return;
    }

    var_1 endon( "death" );
    var_0 endon( "death" );
    var_1._id_7FBA[var_1._id_7FBA.size] = var_0;
    thread _id_4924( var_0, var_1 );
    var_7 = [];
    var_8 = undefined;
    var_9 = undefined;
    var_10 = undefined;
    var_11 = undefined;
    var_12 = 0;
    var_13 = 0;

    for ( var_14 = 0; var_14 < var_6.size; var_14++ )
    {
        if ( isdefined( var_6[var_14]._id_451A ) )
            var_13 = 1;
    }

    if ( !var_13 )
    {
        var_0 notify( "enteredvehicle" );
        var_1 _id_4904( var_0, var_5 );
        return;
    }

    if ( !isdefined( var_0._id_41D9 ) )
    {
        while ( var_1 _meth_8283() > 1 )
            waitframe();
    }

    var_15 = var_1 _id_40B8( var_3 );

    if ( isdefined( var_4 ) )
    {
        if ( var_15._id_13B2.size == 0 && var_0 != _id_41BB( var_0 ) )
            return;
        else
            var_8 = var_4;
    }
    else if ( isdefined( var_0._id_829B ) )
    {
        if ( var_15._id_13B2.size == 0 && var_0 != _id_41BB( var_0 ) )
            return;
        else
            var_8 = var_0._id_829B;
    }
    else if ( var_1 _id_0328::_id_A336() )
    {
        var_16 = var_1 _id_0328::_id_418F( 1 );
        var_8 = var_16;

        if ( var_2 )
        {
            var_0 thread _id_0321::_id_5F6E();
            thread _id_7C9A( var_0 );
        }
    }
    else if ( var_15._id_13B2.size )
        var_8 = -88;
    else
        var_8 = undefined;

    if ( !var_15._id_13B2.size && var_15._id_6728.size )
    {
        var_0 notify( "enteredvehicle" );
        var_1 _id_4904( var_0, var_5 );
        return;
    }
    else if ( !isdefined( var_8 ) )
        return;

    if ( var_8 == -88 )
    {
        var_9 = _id_A327( var_1, var_15._id_13B2, var_0.origin );
        var_8 = var_9._id_A390;
        var_10 = _id_0E2D( var_1, var_8 );
    }
    else
    {
        var_10 = _id_0E2D( var_1, var_8 );

        if ( !isdefined( var_10 ) )
            return;

        [var_18, var_19, var_11] = var_1 _id_0331::_id_A628( var_10._id_8C6E, var_10._id_560B, var_8, var_0.origin, var_10._id_451A, var_10._id_A328, var_10._id_9F1F );
        var_9 = var_1 _id_A629( var_18, var_10._id_8C6E, var_10._id_560B, var_8, var_19 );
    }

    if ( isdefined( var_10._id_A395 ) )
        var_1 thread [[ var_10._id_A395 ]]();

    var_20 = var_9._id_0EA6;
    var_21 = var_9.animation;
    var_22 = var_11;
    var_12 = var_9.origin;
    var_23 = var_9.angles;
    var_0._id_3E14 = var_8;
    var_1._id_A20A[var_8] = 1;
    var_0._id_8208 = 1;
    var_0 notify( "stop_going_to_node" );
    var_0 _id_0321::_id_84A7();
    var_0 _id_0321::_id_2F1D();
    var_0._id_00AE = 16;
    var_0 _meth_81A2( var_12 );
    var_0 waittill( "goal" );
    var_0 _id_0321::_id_3607();
    var_0 _id_0321::_id_A04D();

    if ( isdefined( var_1._id_A209 ) && var_1._id_A209 == var_8 )
    {
        var_1._id_7FBA = common_scripts\utility::_id_0F93( var_1._id_7FBA, var_0 );
        return;
    }

    var_0 notify( "boarding_vehicle" );

    if ( isdefined( var_10._id_2CAC ) )
    {
        var_0._id_2CAC = var_10._id_2CAC;

        if ( isdefined( var_10._id_2CE4 ) )
            var_1._id_2CE2 = var_0._id_2CAC;
    }

    if ( isdefined( var_10._id_2CE4 ) )
    {
        var_1._id_2CE2 = var_1._id_2CE2 + var_10._id_2CE4;
        var_0._id_2CAC = var_1._id_2CE2;
    }

    var_1 _id_A62A( var_0, var_10._id_8C6E, var_10._id_8C6F, var_10._id_5DC4, var_10._id_560B, var_10._id_7594 );
    var_0._id_0013 = 0;

    if ( isdefined( var_8 ) )
    {
        if ( isdefined( var_20 ) )
        {
            if ( isdefined( var_10._id_A32E ) )
            {
                var_24 = isdefined( var_0._id_66FF );

                if ( !var_24 )
                {
                    if ( _func_0C0( var_10._id_A32E ) )
                    {
                        foreach ( var_26 in var_10._id_A32E )
                            var_1 _meth_813D( var_26, 0 );
                    }
                    else
                        var_1 _meth_813D( var_10._id_A32E, 0 );
                }
            }

            var_1 = var_1 _id_441A();
            var_1 thread _id_8629( var_20, var_10._id_A329 );
            level thread _id_0293::_id_9251( var_1, "vehicle_anim_flag" );
        }

        var_28 = _id_02D7::_id_439B( var_1, var_8 );

        if ( isdefined( var_22 ) && isdefined( var_28 ) )
        {
            var_28 _id_02D9::_id_10CC();
            var_28 _meth_85A9( 0 );
            var_28 thread _id_8629( var_22, 1 );
            level thread _id_0293::_id_9251( var_28, "vehicle_anim_flag" );
        }

        if ( isdefined( var_10._id_A32B ) )
            var_12 = var_1 gettagorigin( var_10._id_A32B );
        else
            var_12 = var_1.origin;

        if ( isdefined( var_10._id_A32A ) )
            thread common_scripts\utility::_id_71A9( var_10._id_A32A, var_12 );

        var_29 = undefined;
        var_30 = undefined;

        if ( isdefined( var_10._id_451B ) )
        {
            var_29 = [];
            var_29[0] = var_10._id_451B;
            var_30 = [];
            var_30[0] = ::_id_37BA;
            var_1 _id_A62A( var_0, var_10._id_8C6E, var_10._id_8C6F, var_10._id_5DC4, var_10._id_560B, var_10._id_7594 );
        }

        if ( _func_067( var_21, "allowdeath = true" ).size > 0 )
            var_1 thread _id_8F99( var_0, var_10 );

        var_1 _id_A624( var_0, var_10._id_8C6E, var_10._id_560B, var_8, var_21, var_29, var_30 );
    }

    var_0 notify( "enteredvehicle" );
    var_1 _id_4904( var_0, var_5 );
}

_id_41BB( var_0 )
{
    return var_0;
}

_id_37BA()
{
    self notify( "enteredvehicle" );
}

_id_4945( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0 ) )
        return;

    if ( var_1 == "emp" )
    {
        if ( !_id_0323::_id_570E() && !_id_0323::_id_5669() )
            return;
    }

    foreach ( var_4 in self._id_7E77 )
    {
        if ( isdefined( var_2 ) && !common_scripts\utility::_id_0F79( var_2, var_4._id_A390 ) )
            continue;

        if ( !isalive( var_4 ) )
            continue;

        if ( _func_0A5( 0.0, 1.0 ) > var_0 )
            continue;

        if ( var_1 == "driver_death_stop" )
        {
            _id_4938( var_4, var_4._id_A390 );
            continue;
        }

        _id_4935( var_4, var_4._id_A390, var_1 );
    }
}

_id_4938( var_0, var_1 )
{
    var_0 endon( "death" );

    while ( isdefined( var_0._id_55A3 ) && var_0._id_55A3 )
        waitframe();

    _id_4935( var_0, var_0._id_A390, "unload_when_not_aiming_requested" );
}

_id_9F24( var_0, var_1 )
{
    var_1 endon( "death" );
    var_0 endon( "death" );
    var_2 = 0;

    for (;;)
    {
        if ( !isdefined( var_1 _meth_80E2() ) )
            var_1 waittill( "turretownerchange" );

        for (;;)
        {
            var_3 = var_1 _meth_80E2();

            if ( !isdefined( var_3 ) )
                break;

            if ( _id_8B4D( var_3, var_0, var_1 ) )
            {
                [var_5, var_6] = _id_9F1D( var_1, var_3 );

                if ( !isdefined( var_5 ) && isdefined( var_6 ) && !_id_5599( var_6 ) )
                    var_2++;
                else
                    var_2 = 0;
            }
            else
                var_2 = 0;

            if ( _func_0AD( var_2 ) * 0.05 >= 2.0 )
                var_0 _id_4935( var_3, var_3._id_A390, "turret_target_exited_aimcone", 1 );

            waitframe();
        }
    }
}

_id_9F1D( var_0, var_1 )
{
    var_2 = var_0 _meth_8101( 1 );
    var_3 = var_0 _meth_8101( 0 );

    if ( !isdefined( var_3 ) )
        var_3 = var_1._id_0088;

    return [ var_2, var_3 ];
}

_id_8B4D( var_0, var_1, var_2 )
{
    if ( var_1 _meth_8283() < 1 && var_2 _meth_806D() != "manual" )
    {
        var_0 = var_2 _meth_80E2();

        if ( isdefined( var_0 ) && _func_0C1( var_0 ) )
        {
            if ( !isdefined( var_0._id_45E6 ) || var_0._id_45E6 )
                return 1;
        }
    }

    return 0;
}

_id_5599( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    var_1 = self _meth_85A3();
    var_2 = self _meth_85A4();
    var_3 = self _meth_84BB();
    var_4 = self _meth_84BC();
    var_5 = "TAG_PITCH";
    var_6 = self.angles;
    var_7 = var_0.origin + ( 0, 0, 60 ) - self gettagorigin( var_5 );
    var_8 = _func_234( var_7, var_6 );
    var_8 = vectornormalize( var_8 );
    var_9 = _func_1E3( var_8[1], var_8[0] );
    var_10 = clamp( var_8[2], -1.0, 1.0 );
    var_11 = _func_0A9( var_10 );

    if ( var_9 < -1 * var_2 || var_9 > var_1 || var_11 < -1 * var_4 || var_11 > var_3 )
        return 0;
    else
        return 1;
}

_id_48F8( var_0, var_1, var_2, var_3 )
{
    var_1 endon( "death" );
    var_0 endon( "death" );
    var_0 notify( "kill_duplicate_guy_change_seats" );
    var_0 endon( "kill_duplicate_guy_change_seats" );

    if ( !isalive( var_0 ) )
        return;

    _id_7724( var_0, var_2, " called guy_change_seats()" );

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    var_4 = _id_0E2D( var_1, var_2 );

    if ( isdefined( var_1._id_A20A[var_2] ) && var_1._id_A20A[var_2] == 1 )
    {
        if ( var_3 )
        {
            while ( var_1._id_A20A[var_2] == 1 )
            {
                if ( _id_0325::_id_8B41( var_0, self, var_4 ) )
                    break;
                else
                    waitframe();
            }

            var_5 = 0;
        }
        else
            return;
    }

    _id_7724( var_0, var_2, " DONE WAITING" );
    var_0 notify( "change_seat" );
    var_6 = _id_02D7::_id_439B( var_1, var_0._id_A390 );
    var_7 = var_0._id_A390;
    var_8 = _id_0E2D( var_1, var_7 );

    if ( isdefined( var_6 ) )
        _id_4907( var_6, var_0 );

    var_0 notify( "newanim" );
    var_9 = _id_02D7::_id_439B( var_1, var_2 );
    var_1 _id_48FE( var_0, var_0._id_A390, "guy_change_seats" );
    var_0._id_A345 = 1;
    var_0._id_3E14 = var_2;
    var_1._id_A20A[var_2] = 1;
    var_10 = undefined;
    var_11 = undefined;
    var_12 = undefined;

    if ( isdefined( var_8._id_9C58 ) )
        var_12 = var_8._id_9C58[var_2];

    if ( isdefined( var_8._id_A3D0 ) )
        var_10 = var_8._id_A3D0[var_2];

    if ( isdefined( var_8._id_9F67 ) )
        var_11 = var_8._id_9F67[var_2];

    [var_14, var_15, var_16] = var_1 _id_0331::_id_A628( var_8._id_8C6E, var_8._id_560B, var_2, var_0.origin, var_12, var_10, var_11 );

    if ( isdefined( var_15 ) )
    {
        var_1 = var_1 _id_441A();
        var_1 thread _id_8629( var_15, var_8._id_A329 );
        level thread _id_0293::_id_9251( var_1, "vehicle_anim_flag" );
    }

    if ( isdefined( var_16 ) && isdefined( var_9 ) )
    {
        var_9 _meth_8604();
        var_9 _id_02D9::_id_10CC();
        var_9 thread _id_8629( var_16, var_8._id_A329 );
        var_9 thread _id_031A::_id_85BA( var_16 );
        thread _id_0293::_id_0ED9( var_9, "vehicle_anim_flag" );
        level thread _id_0293::_id_9251( var_9, "vehicle_anim_flag" );
    }

    var_17 = level._id_A2CC[var_1.classname].size;
    var_18 = _id_855D( var_0, var_17 );
    var_0._id_A390 = var_18;
    var_0._id_7E7F = var_1;

    if ( isdefined( var_14 ) )
        var_1 _id_A624( var_0, var_8._id_8C6E, var_8._id_560B, var_2, var_14 );

    _id_7724( var_0, var_2, " PRE guy_enter" );
    var_1 _id_4904( var_0, var_1, "guy_change_seats" );
    _id_7724( var_0, var_2, " POST guy_enter" );
}

_id_7724( var_0, var_1, var_2 )
{

}

_id_2665()
{
    var_0 = spawn( "script_model", self.origin );
    var_0 setmodel( self.model );
    var_1 = self getattachsize();

    for ( var_2 = 0; var_2 < var_1; var_2++ )
        var_0 attach( self getattachmodelname( var_2 ) );

    return var_0;
}

_id_48F6( var_0, var_1 )
{
    if ( _func_0C1( var_0 ) )
        return var_0;

    if ( var_0._id_340E == 1 )
    {
        var_0 delete();
        return;
    }

    var_0 = _id_0321::_id_9532( var_0 );
    var_2 = self.classname;
    var_3 = level._id_A2CC[var_2].size;
    var_4 = _id_0E2D( self, var_1 );
    _id_A62A( var_0, var_4._id_8C6E, var_4._id_8C6F, var_4._id_5DC4, var_4._id_560B, var_4._id_7594 );
    var_0._id_A342 = var_4._id_5042;
    thread _id_4910( var_0, var_1 );
    return var_0;
}

_id_A62A( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = self;

    if ( isdefined( var_4 ) && var_4 )
        var_6 = _id_02D7::_id_439B( self, var_5 );

    if ( !isdefined( var_2 ) )
        var_2 = ( 0, 0, 0 );

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( var_3 && !isdefined( var_0._id_8173 ) )
        var_0 _meth_8056( var_6, var_1, 0 );
    else
        var_0 _meth_8055( var_6, var_1, var_2, ( 0, 0, 0 ) );
}

_id_0E2D( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        return level._id_A2CC[var_0.classname][var_1];

    return undefined;
}

_id_8F99( var_0, var_1 )
{
    self endon( "death" );
    var_0 endon( "death" );
    var_0 endon( "enteredvehicle" );

    for (;;)
    {
        var_0 waittill( "animontagdone", var_2 );

        if ( isdefined( var_2 ) )
        {
            if ( var_2 == "allowdeath = true" )
            {
                _id_4925( var_0, var_1 );
                thread _id_48FC( var_0, var_1._id_7594 );
                return;
            }
            else if ( var_2 == "end" )
                return;
        }
    }
}

_id_2EE2()
{
    return isdefined( self._id_A390 ) || isdefined( self._id_A391 );
}

_id_48FC( var_0, var_1 )
{
    var_0 notify( "guy_deathhandle" );
    var_0 endon( "guy_deathhandle" );
    self endon( "death" );
    var_2 = self.classname;

    if ( var_0.health == 1 )
        var_0 _meth_8059( 1, var_0.origin, var_0._id_0063, var_0._id_0063, var_0._id_0066, var_0._id_006C, var_0._id_0065 );
    else
        var_0 waittill( "death" );

    if ( isdefined( var_0 ) )
    {
        var_0._id_A391 = var_0._id_A390;

        if ( isdefined( var_0._id_A390 ) )
        {
            var_3 = level._id_A2CC[var_2][var_1];
            var_4 = var_0._id_2A9B;

            if ( isdefined( var_3._id_3E0F ) )
                var_4 = var_3._id_3E0F;
            else
            {
                if ( isdefined( var_0._id_55A3 ) && var_0._id_55A3 && isdefined( var_3._id_7E6C ) )
                    var_4 = var_0 _id_0326::_id_42FE( "death" );

                if ( !isdefined( var_4 ) && isdefined( var_3._id_2A83 ) && _func_0C0( var_3._id_2A83 ) )
                {
                    var_5 = var_0 _id_41B1();
                    [var_7] = _id_0331::_id_A625( var_3._id_8C6E, var_3._id_560B, var_1, var_5, var_3._id_2A83, undefined, undefined, "ANIMATION_LASTFRAME_THATS_FARTHEST_FROM_TESTPOS" );
                    var_0._id_2A9B = var_7;
                }
            }

            var_8 = _id_02D7::_id_439B( self, var_1 );
            _id_7DED( var_1, var_8 );
            var_0._id_2A9B = var_4;
        }

        var_0 _id_2FB0();
    }
    else if ( isdefined( self ) )
        self._id_A20A[var_1] = 0;
}

_id_7DED( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
    {
        var_2 = _id_032F::_id_43A8( self, var_1 );

        if ( isdefined( level._id_A372[self.classname] ) && isdefined( level._id_A372[self.classname][var_2] ) && isdefined( level._id_A372[self.classname][var_2]._id_0071 ) )
            var_1 _meth_85A9( level._id_A372[self.classname][var_2]._id_0071 );
    }
}

_id_875B()
{
    if ( !isdefined( level._id_A2CD ) )
        level._id_A2CD = [];

    if ( !isdefined( level._id_A2CB ) )
        level._id_A2CB = [];

    level._id_A2CD["idle"] = ::_id_4910;
    level._id_A2CD["duck"] = ::_id_48FF;
    level._id_A2CD["duck_once"] = ::_id_4901;
    level._id_A2CB["duck_once"] = ::_id_4902;
    level._id_A2CD["weave"] = ::_id_493B;
    level._id_A2CB["weave"] = ::_id_493C;
    level._id_A2CD["turn_right"] = ::_id_492F;
    level._id_A2CB["turn_right"] = ::_id_4930;
    level._id_A2CD["turn_left"] = ::_id_492D;
    level._id_A2CB["turn_left"] = ::_id_4930;
    level._id_A2CD["turn_hardright"] = ::_id_492C;
    level._id_A2CD["turn_hardleft"] = ::_id_492B;
    level._id_A2CD["turret_fire"] = ::_id_4931;
    level._id_A2CD["turret_turnleft"] = ::_id_4932;
    level._id_A2CD["turret_turnright"] = ::_id_4933;
    level._id_A2CD["unload"] = ::_id_4935;
    level._id_A2CD["pre_unload"] = ::_id_491E;
    level._id_A2CB["pre_unload"] = ::_id_491F;
    level._id_A2CD["idle_alert"] = ::_id_4911;
    level._id_A2CB["idle_alert"] = ::_id_4912;
    level._id_A2CD["idle_alert_to_casual"] = ::_id_4913;
    level._id_A2CB["idle_alert_to_casual"] = ::_id_4914;
    level._id_A2CD["reaction"] = ::_id_4933;
}

_id_490E( var_0, var_1 )
{
    var_0._id_A345 = 1;
    thread _id_48FC( var_0, var_1 );
}

_id_4928( var_0, var_1 )
{
    var_2 = _id_0E2D( self, var_1 );
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    var_0._id_9169 = 1;
    var_3 = 0;

    if ( !isdefined( var_0._id_A3BF ) || !isdefined( var_2._id_9168 ) )
        return;

    for (;;)
    {
        var_4 = gettime() + 2000;

        while ( gettime() < var_4 && isdefined( var_0._id_0088 ) )
            _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_0._id_A3BF, undefined, undefined, "firing" );

        var_5 = randomint( 5 ) + 10;

        for ( var_6 = 0; var_6 < var_5; var_6++ )
            _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_9168 );
    }
}

_id_4929( var_0, var_1 )
{
    var_2 = _id_0E2D( self, var_1 );

    if ( !isdefined( var_2._id_9167 ) )
    {
        thread _id_4928( var_0, var_1 );
        return;
    }

    _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_9167 );
    var_0._id_9169 = 0;
    thread _id_4910( var_0, var_1 );
}

_id_33F8( var_0, var_1 )
{
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    var_2 = _id_0E2D( self, var_1 );

    for (;;)
    {
        if ( self _meth_8283() == 0 )
            var_0._id_A342 = var_2._id_504A;
        else
            var_0._id_A342 = var_2._id_5046;

        wait 0.25;
    }
}

_id_4920( var_0, var_1 )
{
    var_2 = _id_0E2D( self, var_1 );
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );

    if ( isdefined( var_2._id_7AA7 ) )
        _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_7AA7 );

    thread _id_4910( var_0, var_1 );
}

_id_4932( var_0, var_1 )
{
    var_2 = _id_0E2D( self, var_1 );
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );

    for (;;)
        _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_0._id_9F6A );
}

_id_4933( var_0, var_1 )
{
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    var_2 = _id_0E2D( self, var_1 );

    for (;;)
        _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_0._id_9F6A );
}

_id_4931( var_0, var_1 )
{
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    var_2 = _id_0E2D( self, var_1 );

    if ( isdefined( var_2._id_A3D7 ) )
        _id_032A::_id_0630() _meth_8148( var_2._id_A3D7 );

    if ( isdefined( var_2._id_9F12 ) )
    {
        if ( isdefined( var_2._id_9F15 ) )
            _id_A624( var_0, var_2._id_9F15, var_2._id_560B, var_1, var_2._id_9F12 );
        else
            _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_9F12 );
    }

    thread _id_4910( var_0, var_1 );
}

_id_4910( var_0, var_1, var_2 )
{
    var_0 endon( "newanim" );

    if ( !isdefined( var_2 ) || var_2 )
        self endon( "death" );

    var_0 endon( "death" );
    var_0._id_A345 = 1;
    var_0 notify( "gotime" );

    if ( !isdefined( var_0._id_A342 ) )
        return;

    var_3 = _id_0E2D( self, var_1 );

    if ( _id_4926( var_3 ) )
        return;

    if ( isdefined( var_3._id_4D0D ) && var_3._id_4D0D )
        var_0 _meth_805C();

    if ( isdefined( var_3._id_504A ) && isdefined( var_3._id_5046 ) )
        thread _id_33F8( var_0, var_1 );

    for (;;)
    {
        thread _id_7165( var_0, var_3, 1, var_2 );
        var_0 waittill( "damage" );

        if ( isalive( var_0 ) && var_0._id_0016 == 1 )
            var_0 _id_713C( "casual", var_0, var_0._id_7E7F, var_3 );
    }
}

_id_7165( var_0, var_1, var_2, var_3 )
{
    var_0 endon( "newanim" );

    if ( !isdefined( var_3 ) || var_3 )
        self endon( "death" );

    var_0 endon( "death" );

    if ( var_2 )
        var_0 endon( "damage" );

    var_4 = _func_0A5( 0.0, 1.0 );

    for (;;)
    {
        var_0 notify( "idle" );
        var_5 = gettime();
        _id_7164( var_0, var_1, var_4 );

        if ( var_5 == gettime() )
            waitframe();

        var_4 = undefined;
    }
}

_id_0E74()
{
    self endon( "recover_from_anim_single" );
    var_0 = self._id_059B;

    for (;;)
    {
        if ( _id_0326::_id_55F4( var_0 ) )
        {
            self notify( "recover_from_anim_single" );
            return;
        }

        var_0 = self._id_059B;
        waitframe();
    }
}

_id_7164( var_0, var_1, var_2 )
{
    var_0 endon( "recover_from_anim_single" );
    var_0 thread _id_0E74();

    if ( isdefined( var_0._id_A343 ) )
        _id_A624( var_0, var_1._id_8C6E, var_1._id_560B, var_1._id_7594, var_0._id_A343, undefined, undefined, undefined, undefined, var_2 );
    else if ( isdefined( var_1._id_5057 ) )
    {
        var_3 = _id_7A57( var_0, var_1._id_5057 );
        _id_A624( var_0, var_1._id_8C6E, var_1._id_560B, var_1._id_7594, var_0._id_A342[var_3], undefined, undefined, undefined, undefined, var_2 );
    }
    else if ( isdefined( var_0._id_7435 ) && isdefined( var_1._id_72A5 ) )
        _id_A624( var_0, var_1._id_8C6E, var_1._id_560B, var_1._id_7594, var_1._id_72A5, undefined, undefined, undefined, undefined, var_2 );
    else
    {
        if ( isdefined( var_1._id_A342 ) )
            thread _id_8629( var_1._id_A342, undefined, var_2 );

        if ( isdefined( var_0._id_A342 ) )
            _id_A624( var_0, var_1._id_8C6E, var_1._id_560B, var_1._id_7594, var_0._id_A342, undefined, undefined, undefined, undefined, var_2 );
    }

    var_0 notify( "recover_from_anim_single" );
}

_id_713C( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( var_4 ) )
        var_2 endon( "death" );

    var_1 endon( "death" );

    for (;;)
    {
        if ( var_0 == "combat" )
        {
            if ( isdefined( var_3._id_7E6C ) && isdefined( var_3._id_7E6C["react"] ) )
                var_2 thread _id_A624( var_1, var_3._id_8C6E, var_3._id_560B, var_3._id_7594, var_3._id_7E6C["react"] );
        }
        else if ( var_0 == "casual" )
        {
            if ( isdefined( var_3._id_7AA5 ) )
                var_2 thread _id_A624( var_1, var_3._id_8C6E, var_3._id_560B, var_3._id_7594, var_3._id_7AA5 );
        }

        var_5 = var_1 common_scripts\utility::_id_A715( "damage", "anim_on_tag_done" );

        if ( isdefined( var_5 ) && var_5 == "damage" )
        {
            wait( _func_0A5( 0.1, 0.2 ) );
            continue;
        }
        else
            return;
    }
}

_id_7A57( var_0, var_1 )
{
    var_2 = [];
    var_3 = 0;

    for ( var_4 = 0; var_4 < var_1.size; var_4++ )
    {
        var_3 = var_3 + var_1[var_4];
        var_2[var_4] = var_3;
    }

    var_5 = randomint( var_3 );

    for ( var_4 = 0; var_4 < var_1.size; var_4++ )
    {
        if ( var_5 < var_2[var_4] )
            return var_4;
    }
}

_id_4902( var_0, var_1 )
{
    return isdefined( _id_0E2D( self, var_1 )._id_34C7 );
}

_id_4901( var_0, var_1 )
{
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    var_2 = _id_0E2D( self, var_1 );

    if ( isdefined( var_2._id_34C7 ) )
    {
        if ( isdefined( var_2._id_A312 ) )
            thread _id_8629( var_2._id_A312 );

        _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_34C7 );
    }

    thread _id_4910( var_0, var_1 );
}

_id_493C( var_0, var_1 )
{
    return isdefined( _id_0E2D( self, var_1 )._id_A9FD );
}

_id_493B( var_0, var_1 )
{
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    var_2 = _id_0E2D( self, var_1 );

    if ( isdefined( var_2._id_A9FD ) )
    {
        if ( isdefined( var_2._id_A3E8 ) )
            thread _id_8629( var_2._id_A3E8 );

        _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_A9FD );
    }

    thread _id_4910( var_0, var_1 );
}

_id_48FF( var_0, var_1 )
{
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    var_2 = _id_0E2D( self, var_1 );

    if ( isdefined( var_2._id_34CA ) )
        _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_34CA );

    thread _id_4900( var_0, var_1 );
}

_id_4900( var_0, var_1 )
{
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    var_2 = _id_0E2D( self, var_1 );
    var_3 = _id_7A57( var_0, var_2._id_34C9 );

    for (;;)
        _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_34C8[var_3] );
}

_id_4903( var_0, var_1 )
{
    var_2 = _id_0E2D( self, var_1 );

    if ( isdefined( var_2._id_34CB ) && var_0._id_34CB )
    {
        _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_34CC );
        var_0._id_34CB = 0;
    }

    thread _id_4910( var_0, var_1 );
}

_id_4937( var_0 )
{
    self endon( "death" );
    self._id_A037 = common_scripts\utility::_id_0F6F( self._id_A037, var_0 );
    var_0 common_scripts\utility::_id_A70A( "death", "jumpedout" );
    self._id_A037 = common_scripts\utility::_id_0F93( self._id_A037, var_0 );

    if ( !self._id_A037.size )
    {
        common_scripts\utility::_id_379A( "unloaded" );
        self._id_A02F = "default";
    }
}

_id_7E7A( var_0 )
{
    if ( !self._id_7E77.size )
        return 0;

    for ( var_1 = 0; var_1 < self._id_7E77.size; var_1++ )
    {
        if ( !isalive( self._id_7E77[var_1] ) )
            continue;

        if ( _id_21A5( self._id_7E77[var_1]._id_A390, var_0 ) )
            return 1;
    }

    return 0;
}

_id_43B0()
{
    var_0 = [];
    var_1 = [];
    var_2 = "default";

    if ( isdefined( self._id_A02F ) )
        var_2 = self._id_A02F;

    var_1 = level._id_A3E4[self.classname][var_2];

    if ( !isdefined( var_1 ) )
        var_1 = level._id_A3E4[self.classname]["default"];

    if ( isdefined( var_1 ) )
    {
        foreach ( var_4 in var_1 )
            var_0[var_4] = var_4;
    }

    return var_0;
}

_id_21A5( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = self._id_A02F;

    var_2 = self.classname;

    if ( !isdefined( level._id_A3E4[var_2] ) )
        return 1;

    if ( !isdefined( level._id_A3E4[var_2][var_1] ) )
        return 1;

    var_3 = level._id_A3E4[var_2][var_1];

    for ( var_4 = 0; var_4 < var_3.size; var_4++ )
    {
        if ( var_0 == var_3[var_4] )
            return 1;
    }

    return 0;
}

_id_45F1( var_0, var_1, var_2 )
{
    self endon( "unloading" );

    for (;;)
        _id_0ECC( var_0, var_1, var_2 );
}

_id_45F0( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = self.classname;

    if ( var_4 )
    {
        thread _id_45F1( var_1, var_2, level._id_A2DD[var_5][var_0._id_3A5A]._id_5055 );
        self waittill( "unloading" );
    }

    self._id_A037 = common_scripts\utility::_id_0F6F( self._id_A037, var_1 );
    thread _id_45ED( var_1, var_2, var_3 );

    if ( !isdefined( self._id_272B ) )
        _id_0ECC( var_1, var_2, var_3 );

    var_1 _meth_8057();

    if ( !isdefined( self ) )
    {
        var_1 delete();
        return;
    }

    self._id_A037 = common_scripts\utility::_id_0F93( self._id_A037, var_1 );

    if ( !self._id_A037.size )
        self notify( "unloaded" );

    self._id_3A5A[var_0._id_3A5A] = undefined;
    wait 10;
    var_1 delete();
}

_id_45EF()
{
    waitframe();

    while ( isalive( self ) && self._id_A037.size > 2 )
        waitframe();

    if ( !isalive( self ) || isdefined( self._id_272B ) && self._id_272B )
        return;

    self notify( "getoutrig_disable_abort" );
}

_id_45EE()
{
    self endon( "end_getoutrig_abort_while_deploying" );

    while ( !isdefined( self._id_272B ) )
        waitframe();

    var_0 = [];

    foreach ( var_2 in self._id_7E77 )
    {
        if ( isalive( var_2 ) )
            common_scripts\utility::_id_0972( var_0, var_2 );
    }

    common_scripts\utility::_id_0F8A( var_0, _id_0321::_id_2D36 );
    self notify( "crashed_while_deploying" );
    var_0 = undefined;
}

_id_45ED( var_0, var_1, var_2 )
{
    var_3 = _func_065( var_2 );
    var_4 = var_3 - 1.0;

    if ( self._id_01C8 == "mi17" )
        var_4 = var_3 - 0.5;

    var_5 = 2.5;
    self endon( "getoutrig_disable_abort" );
    thread _id_45EF();
    thread _id_45EE();
    common_scripts\utility::waittill_notify_or_timeout( "crashed_while_deploying", var_5 );
    self notify( "end_getoutrig_abort_while_deploying" );

    while ( !isdefined( self._id_272B ) )
        waitframe();

    thread _id_0ECC( var_0, var_1, var_2 );
    waittillframeend;
    var_0 _meth_8111( var_2, var_4 / var_3 );
    var_6 = self;

    if ( isdefined( self._id_086E ) )
        var_6 = self._id_086E;

    for ( var_7 = 0; var_7 < self._id_7E77.size; var_7++ )
    {
        if ( !isdefined( self._id_7E77[var_7] ) )
            continue;

        if ( !isdefined( self._id_7E77[var_7]._id_78D1 ) )
            continue;

        if ( self._id_7E77[var_7]._id_78D1 != 1 )
            continue;

        if ( !isdefined( self._id_7E77[var_7]._id_7E7F ) )
            continue;

        self._id_7E77[var_7]._id_3E1C = 1;

        if ( isalive( self._id_7E77[var_7] ) )
            thread _id_0ECE( self._id_7E77[var_7], self, var_6 );
    }
}

_id_8629( var_0, var_1 )
{
    self endon( "death" );
    self endon( "dont_clear_anim" );

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    var_2 = _func_065( var_0 );

    if ( issubstr( self._id_003B, "misc_turret" ) )
        self _meth_8604();

    var_3 = _id_032A::_id_0630();
    var_3 endon( "death" );
    var_4 = var_3 _meth_814A( var_0 );

    if ( var_4 > 0.0 && var_4 < 1.0 )
        var_3 notify( _func_286( var_0 ) );

    var_3 endon( _func_286( var_0 ) );
    var_3 _meth_810D( "vehicle_anim_flag", var_0, 1, 0, 1 );
    wait( var_2 );

    if ( issubstr( self._id_003B, "misc_turret" ) )
        self _meth_8605();

    if ( var_1 && ( !isdefined( self._id_3232 ) || !self._id_3232 ) )
        var_3 _meth_813D( var_0, 0 );
}

#using_animtree("generic_human");

_id_45E8( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 1;

    var_3 = self.classname;
    var_4 = _id_0E2D( self, var_1 );

    if ( isdefined( self._id_1131 ) && isdefined( self._id_1131[var_4._id_3A5A] ) )
        var_5 = 1;
    else
        var_5 = 0;

    if ( !isdefined( var_4._id_3A5A ) || isdefined( self._id_3A5A[var_4._id_3A5A] ) || var_5 )
        return;

    var_6 = var_0 gettagorigin( level._id_A2DD[var_3][var_4._id_3A5A]._id_95A6 );
    var_7 = var_0 _meth_8181( level._id_A2DD[var_3][var_4._id_3A5A]._id_95A6 );
    self._id_3A5B[var_4._id_3A5A] = 1;
    var_8 = spawn( "script_model", var_6 );
    var_8.angles = var_7;
    var_8.origin = var_6;
    var_8 setmodel( level._id_A2DD[var_3][var_4._id_3A5A].model );
    self._id_3A5A[var_4._id_3A5A] = var_8;
    var_8 _meth_810F( #animtree );
    var_8 _meth_8055( var_0, level._id_A2DD[var_3][var_4._id_3A5A]._id_95A6, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    thread _id_45F0( var_4, var_8, level._id_A2DD[var_3][var_4._id_3A5A]._id_95A6, level._id_A2DD[var_3][var_4._id_3A5A]._id_3492, var_2 );
    return var_8;
}

_id_2196( var_0 )
{
    if ( !isdefined( self._id_8F3D ) )
        self._id_8F3D = [];

    var_1 = 0;

    if ( !isdefined( self._id_8F3D[var_0] ) )
        self._id_8F3D[var_0] = 1;
    else
        var_1 = 1;

    thread _id_2197( var_0 );
    return var_1;
}

_id_2197( var_0 )
{
    waitframe();

    if ( !isdefined( self ) )
        return;

    self._id_8F3D[var_0] = 0;
    var_1 = getarraykeys( self._id_8F3D );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        if ( self._id_8F3D[var_1[var_2]] )
            return;
    }

    self._id_8F3D = undefined;
}

_id_4936( var_0, var_1 )
{
    if ( !_id_21A5( var_1 ) )
    {
        thread _id_4910( var_0, var_1 );
        return;
    }

    self._id_A037 = common_scripts\utility::_id_0F6F( self._id_A037, var_0 );
    var_2 = var_0 [[ var_0._id_2983 ]]( self, var_1 );

    if ( !var_2 )
        thread _id_4910( var_0, var_1 );
    else
        _id_48FE( var_0, var_1 );

    self._id_A037 = common_scripts\utility::_id_0F93( self._id_A037, var_0 );
    waittillframeend;

    if ( !self._id_A037.size )
    {
        common_scripts\utility::_id_379A( "unloaded" );
        self._id_A02F = "default";
    }
}

_id_564A( var_0 )
{
    if ( isdefined( var_0._id_173D ) && _func_2A2( var_0._id_173D ) && var_0._id_173D == 1 )
        return 1;

    return 0;
}

_id_564C( var_0 )
{
    if ( !isdefined( var_0._id_173D ) )
        return 1;

    return isdefined( var_0._id_173D ) && _func_2A2( var_0._id_173D ) && var_0._id_173D == 0;
}

_id_564B( var_0 )
{
    return isdefined( var_0._id_173D ) && _func_031( var_0._id_173D ) && var_0._id_173D == "sidearm";
}

_id_43B1( var_0 )
{
    if ( isdefined( var_0 ) && var_0 )
        return "ANIMATION_LASTFRAME_THATS_FARTHEST_FROM_TESTPOS";
    else if ( isdefined( self._id_A02A ) )
        return "ANIMATION_LASTFRAME_THATS_FARTHEST_FROM_TESTPOS";

    return "ANIMATION_LASTFRAME_THATS_CLOSEST_TO_TESTPOS";
}

_id_4935( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_0._id_2983 ) )
    {
        _id_4936( var_0, var_1 );
        return;
    }

    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = _id_0E2D( self, var_1 );
    var_8 = self._id_01C8;
    var_9 = undefined;

    if ( !_id_21A5( var_1 ) && ( !isdefined( var_2 ) || var_2 != "test" ) )
    {
        thread _id_4910( var_0, var_1 );
        return;
    }

    var_9 = var_0._id_7E7F _id_43B1( var_3 );

    if ( !isdefined( var_7._id_45DF ) )
    {
        if ( _id_0325::_id_8B99( var_0, self, var_1 ) )
        {
            var_10 = self.classname;
            _id_0325::_id_6F55( var_0, self, var_1, var_9 );
            var_1 = var_0._id_A390;
            var_7 = level._id_A2CC[var_10][var_1];
        }
        else if ( !isdefined( var_7._id_1885 ) )
        {
            thread _id_4910( var_0, var_1 );
            return;
        }
    }

    if ( isdefined( var_7 ) && isdefined( var_7._id_4D0D ) && var_7._id_4D0D )
        var_0 _meth_805B();

    if ( _func_279( self ) )
        return;

    thread _id_4937( var_0 );
    self endon( "death" );

    if ( _func_0C1( var_0 ) && isalive( var_0 ) )
        var_0 endon( "death" );

    if ( isdefined( var_0._id_45D8 ) )
    {
        if ( isdefined( var_7 ) && isdefined( var_7._id_2CAC ) )
        {
            wait( var_7._id_2CAC );
            var_7._id_2CAC = undefined;
            var_0._id_2CAC = undefined;
        }

        var_0 [[ var_0._id_45D8 ]]();
    }

    if ( isdefined( var_0._id_6B97 ) )
    {
        var_0._id_6B97 = undefined;

        if ( isdefined( var_0._id_45D8 ) )
            var_0 [[ var_0._id_45D8 ]]();
    }

    var_11 = _id_441A();
    var_12 = var_0 _id_41B1();
    [var_4, var_5, var_6] = _id_0331::_id_A626( var_7._id_8C6E, var_7._id_560B, var_0._id_A390, var_12, var_7._id_45DF, var_7._id_A32E, var_7._id_9F21, var_9 );
    [var_4, var_5, var_6] = _id_0325::_id_4331( var_0, self, var_7, var_4, var_5, var_6 );

    if ( isdefined( var_5 ) )
    {
        var_11 thread _id_8629( var_5, var_7._id_A32F );
        var_15 = 0;

        if ( isdefined( var_7._id_A331 ) )
        {
            var_15 = _id_2196( var_7._id_A331 );
            var_16 = var_11 gettagorigin( var_7._id_A331 );
        }
        else
            var_16 = var_11.origin;

        if ( isdefined( var_7._id_A330 ) && !var_15 )
            thread common_scripts\utility::_id_71A9( var_7._id_A330, var_16 );

        var_15 = undefined;
    }

    var_17 = _id_02D7::_id_439B( self, var_1 );
    _id_7DED( var_1, var_17 );

    if ( isdefined( var_17 ) )
        var_0._id_0190 = 0;

    if ( isdefined( var_6 ) && isdefined( var_17 ) )
    {
        var_17 _id_02D9::_id_10CC();
        var_17 thread _id_8629( var_6, 1 );
        level thread _id_0293::_id_9251( var_17, "vehicle_anim_flag" );
    }

    var_18 = 0;

    if ( isdefined( var_7._id_45EB ) )
        var_18 = var_18 + _func_065( var_7._id_45EB );

    if ( isdefined( var_7._id_2CAC ) )
        var_18 = var_18 + var_7._id_2CAC;

    if ( isdefined( var_0._id_2CAC ) )
        var_18 = var_18 + var_0._id_2CAC;

    if ( var_18 > 0 )
    {
        thread _id_4910( var_0, var_1 );
        wait( var_18 );

        if ( !isalive( var_0 ) )
            return;
    }

    var_19 = isdefined( var_7._id_45E4 );

    if ( !var_19 && isdefined( var_0._id_9169 ) && var_0._id_9169 )
        _id_4929( var_0, var_1 );
    else if ( !var_19 && ( !isdefined( var_0._id_A345 ) || !var_0._id_A345 ) && isdefined( var_0._id_A342 ) )
        var_0 waittill( "idle" );

    var_0._id_2A9B = undefined;
    var_0._id_2A9C = undefined;
    var_0 notify( "newanim" );
    var_17 = _id_02D7::_id_439B( self, var_0._id_A390 );

    if ( isdefined( var_17 ) )
        _id_4907( var_17, var_0 );

    if ( !_id_564A( var_7 ) && !isdefined( var_0._id_2F3F ) )
        var_0 _id_0321::_id_48D8();

    if ( _func_0C1( var_0 ) )
        var_0 _meth_819E( 1 );

    var_20 = 0;

    if ( isdefined( var_7._id_1885 ) )
        var_20 = 1;
    else if ( !isdefined( var_7._id_45DF ) || !_id_30E2( self, var_0 ) && ( isdefined( var_7._id_176B ) && var_7._id_176B ) || isdefined( self._id_81E4 ) && _id_0328::_id_55EB( var_1 ) )
    {
        thread _id_4910( var_0, var_1 );
        return;
    }

    if ( var_0 _id_8B5A() )
        var_0.health = var_0._id_6C34;

    var_0._id_6C34 = undefined;

    if ( _func_0C1( var_0 ) && isalive( var_0 ) )
        var_0 endon( "death" );

    var_0._id_0013 = 0;

    if ( isdefined( var_7._id_38F7 ) )
        var_21 = var_7._id_38F7;
    else
        var_21 = var_7._id_8C6E;

    if ( var_19 && var_0._id_9169 )
        var_22 = var_7._id_45E4;
    else if ( isdefined( var_0._id_426D ) )
        var_22 = var_0._id_426D;
    else if ( isdefined( var_0._id_7435 ) && isdefined( var_7._id_7285 ) )
        var_22 = var_7._id_7285;
    else if ( isdefined( var_0._id_45E7 ) && self _meth_8283() > 1.0 )
        var_22 = var_7._id_45E7;
    else
        var_22 = var_4;

    if ( isdefined( var_7._id_A394 ) )
        self thread [[ var_7._id_A394 ]]();

    if ( !var_20 )
    {
        if ( !isdefined( var_0._id_6E52 ) )
            thread _id_4934( var_0 );

        if ( isdefined( var_7._id_3A5A ) )
        {
            if ( !isdefined( self._id_3A5A[var_7._id_3A5A] ) )
            {
                thread _id_4910( var_0, var_1 );
                var_23 = _id_45E8( var_11, var_0._id_A390, 0 );
            }
        }

        if ( isdefined( var_7._id_45F2 ) )
            var_0 thread _id_0321::play_sound_on_tag( var_7._id_45F2, "J_Wrist_RI", 1 );

        if ( isdefined( var_0._id_7435 ) && isdefined( var_7._id_7286 ) )
            var_0 thread _id_0321::_id_71AB( var_7._id_7286 );

        if ( isdefined( var_7._id_45EC ) )
            var_0 thread _id_0321::_id_7154( var_7._id_45EC );

        if ( isdefined( var_0._id_7435 ) && isdefined( var_7._id_7288 ) )
            level.player thread common_scripts\utility::_id_7153( var_7._id_7288 );

        var_0 notify( "newanim" );
        var_0 notify( "jumping_out" );
        var_24 = 0;

        if ( !_func_0C1( var_0 ) )
            var_24 = 1;

        if ( !isdefined( var_0._id_82A1 ) )
            var_0 = _id_48F6( var_0, var_1 );

        if ( !isalive( var_0 ) )
            return;

        var_0._id_78D1 = 1;

        if ( isdefined( var_7._id_7A6F ) )
            var_0 _id_0321::_id_35FF();

        if ( isdefined( var_7._id_78D1 ) )
        {
            var_0._id_78D1 = 1;

            if ( isdefined( var_7._id_78D0 ) )
                var_0._id_78D0 = var_7._id_78D0;
        }

        if ( var_24 )
        {
            self._id_7E77 = common_scripts\utility::_id_0F6F( self._id_7E77, var_0 );
            thread _id_48FC( var_0, var_1 );
            thread _id_4937( var_0 );
            var_0._id_7E7F = self;
        }

        if ( _func_0C1( var_0 ) )
            var_0 endon( "death" );

        var_0 notify( "newanim" );
        var_0 notify( "jumping_out" );

        if ( isdefined( var_7._id_5DD8 ) && var_7._id_5DD8 )
            thread _id_9148( var_0 );

        if ( isdefined( var_7._id_45E9 ) )
        {
            _id_A624( var_0, var_21, var_7._id_560B, var_1, var_22 );
            var_25 = var_21;

            if ( isdefined( var_7._id_45EA ) )
                var_25 = var_7._id_45EA;

            _id_A624( var_0, var_25, var_7._id_560B, var_1, var_7._id_45E9 );
        }
        else if ( isdefined( var_7._id_6E52 ) )
        {
            if ( !isdefined( self._id_0DD2 ) )
            {
                self._id_0DD2 = 0;
                self._id_6C41 = ( 0, 0, 0 );
                self._id_A02D = 0.5;
            }
            else
            {
                self._id_A02D = self._id_A02D + _func_0A5( 0.5, 1 );
                wait( self._id_A02D );
            }

            if ( !isdefined( self ) )
                return;

            var_26 = spawn( "script_model", self gettagorigin( var_21 ) );
            var_26.angles = ( 0, self.angles[1] + self._id_0DD2, 0 );
            self._id_0DD2 = self._id_0DD2 + 5;
            var_26 setmodel( "tag_origin" );
            var_27 = _id_0321::_id_4883( self.origin ) + ( 0, 0, self._id_A029 );
            var_26.origin = var_27 + ( _func_0A4( 10, 20 ), _func_0A4( 10, 20 ), 0 );
            var_28 = spawn( "script_model", var_26.origin );
            var_28.angles = var_26.angles;
            var_28 setmodel( self._id_A032 );
            var_28._id_0EC4 = "parachute";
            var_28 _meth_810F( level._id_80C8["parachute"] );
            var_28 _meth_805C();
            var_28 common_scripts\utility::_id_3799( "parachute_open" );

            if ( isdefined( var_7._id_6E4E ) )
                var_26 _id_6E52( var_0, var_28, self._id_A033, var_22, var_7._id_6E4E );
            else
                var_26 _id_6E52( var_0, var_28, self._id_A033, var_22 );

            var_26 delete();
        }
        else
        {
            var_29 = 0;
            var_30 = 0;
            var_31 = 0;

            if ( isdefined( var_0._id_2AE6 ) )
                var_31 = var_0._id_2AE6;

            if ( !var_31 )
            {
                if ( isdefined( var_7._id_5AF9 ) && !_id_0328::_id_5647() )
                {
                    var_32 = 20.0;
                    var_33 = 29.0;
                    var_34 = var_0 _id_4300();
                    var_35 = var_0.origin;
                    var_36 = _func_080( var_35, var_0.origin - ( 0, 0, 3000 ), self );

                    if ( var_35[2] - var_36[2] > _func_0AE( var_34 ) + var_33 )
                        var_29 = 1;
                }

                if ( isdefined( var_7._id_45E3 ) && isdefined( var_2 ) && ( var_2 == "guy_jumpout_emp_damage_function" || var_2 == "boost" || var_2 == "emp" ) )
                    var_30 = 1;
            }

            if ( var_29 && !var_31 )
            {
                var_0._id_14F1 = _id_0329::_id_5AF3;
                var_0._id_0ED5 = var_0._id_7E7F;
                var_0._id_0ED8 = var_0._id_A390;
                var_0 _meth_8195( _id_0329::_id_5AF3 );

                if ( isdefined( var_7._id_A359 ) )
                    thread _id_8629( var_7._id_A359, 0 );
            }
            else if ( var_30 || var_31 )
            {
                var_12 = var_0 _id_41B1();
                [var_38, var_39] = _id_0331::_id_A626( var_7._id_8C6E, var_7._id_560B, var_0._id_A390, var_12, var_7._id_45E3, var_7._id_A32D, undefined );
                var_0._id_0ED5 = var_0._id_7E7F;
                var_0._id_0ED8 = var_0._id_A390;

                if ( isdefined( var_39 ) )
                    thread _id_8629( var_39, 0 );

                _id_A624( var_0, var_21, var_7._id_560B, var_1, var_38 );
                var_0 _meth_8195( _id_0329::_id_1918 );
            }
            else
            {
                var_0._id_0DFD = 1;
                _id_A624( var_0, var_21, var_7._id_560B, var_1, var_22 );
            }
        }

        if ( isdefined( var_0._id_7435 ) && isdefined( var_7._id_7288 ) )
            level.player thread common_scripts\utility::_id_93D5( var_7._id_7284 );

        if ( isdefined( var_7._id_45EC ) )
            var_0 thread common_scripts\utility::_id_93D5( var_7._id_45EC );

        if ( isdefined( var_0._id_7435 ) && isdefined( var_7._id_7287 ) )
            level.player thread _id_0321::_id_71AB( var_7._id_7287 );
    }
    else if ( !_func_0C1( var_0 ) )
    {
        if ( var_0._id_340E == 1 )
        {
            var_0 delete();
            return;
        }

        var_0 = _id_0321::_id_9532( var_0 );
    }

    if ( isdefined( var_7._id_A392 ) )
        thread [[ var_7._id_A392 ]]();

    var_0 _id_2FB0();

    if ( !isalive( self ) && !isdefined( var_7._id_A035 ) )
    {
        var_0 delete();
        return;
    }

    var_0 _meth_8057();

    if ( !isdefined( var_0._id_5F6E ) )
    {
        if ( isdefined( var_0._id_6737 ) )
            var_0._id_6737 = undefined;
    }

    if ( isalive( var_0 ) )
    {
        if ( _func_0C1( var_0 ) )
        {
            if ( isdefined( var_0._id_0794._id_2F8E ) )
                var_0._id_0794._id_2F8D = var_0._id_0794._id_2F8E;
            else
                var_0._id_0794._id_2F8D = !var_0 _meth_8138();
        }

        var_0._id_3E14 = undefined;
        var_0 notify( "jumpedout" );
        var_0 _id_0321::_id_2F17();

        if ( _func_0C1( var_0 ) )
        {
            if ( isdefined( var_7._id_45F3 ) )
            {
                var_0._id_2D97 = var_7._id_45F3;
                var_0 _meth_81C6( "crouch" );
                var_0 _meth_81C6( "stand", "crouch", "prone" );
            }

            var_0 _meth_819E( 0 );
        }
    }

    if ( isdefined( var_7._id_45E5 ) && var_7._id_45E5 )
    {
        var_0 delete();
        return;
    }
}

_id_41B1()
{
    if ( isdefined( self._id_2AFE ) )
        return self._id_2AFE;

    return level.player.origin;
}

_id_6E52( var_0, var_1, var_2, var_3, var_4 )
{
    var_0 _meth_8057();
    var_5 = var_1 gettagorigin( "tag_driver" );
    var_6 = var_1 _meth_8181( "tag_driver" );
    var_0 _meth_81C2( var_5, var_6 );
    var_0 _meth_8055( var_1, "tag_driver" );
    var_1 _meth_8139( "parachute_unload", self.origin, self.angles, var_2 );

    if ( isdefined( var_4 ) )
        var_1 thread _id_6E51( "parachute_unload", "show_parachute", var_4 );
    else
        var_1 thread _id_6E51( "parachute_unload", "show_parachute" );

    var_0 _meth_8139( "parachute_unload", var_0.origin, var_0.angles, var_3 );
    level thread _id_6E4D( var_0, var_1 );
    var_1 waittillmatch( "parachute_unload", "end" );
    var_1 notify( "parachute_landed" );

    if ( isalive( var_0 ) )
        var_0 _meth_8057();
}

_id_6E50( var_0 )
{
    var_1 = anglestoforward( var_0.angles );
    var_2 = vectornormalize( common_scripts\utility::_id_3D5C( var_1 ) );
    var_3 = self.origin + var_2 * 10000;
    thread _id_0321::_id_33BB( self, var_3, 1, 0, 0, 10 );
    self _meth_82B1( var_3, 1 );
}

_id_6E4D( var_0, var_1 )
{
    var_1 endon( "parachute_landed" );

    if ( isdefined( var_0._id_5F6E ) && var_0._id_5F6E )
        return;

    if ( !_func_0C1( var_0 ) )
        var_0 _meth_82C3( 1 );

    var_2 = undefined;
    var_3 = undefined;

    for (;;)
    {
        var_0 waittill( "damage", var_2, var_3 );

        if ( !isdefined( var_2 ) )
            continue;

        if ( var_2 < 1 )
            continue;

        if ( !isdefined( var_3 ) )
            continue;

        if ( isplayer( var_3 ) )
            break;
    }

    if ( !var_1 common_scripts\utility::_id_3794( "parachute_open" ) )
    {
        var_1 notify( "rider_dead" );
        thread _id_0ECE( var_0, undefined, var_3 );
        wait 2;
        var_1 delete();
    }
    else
        _func_18B( "parachute death anim here!" );
}

_id_6E51( var_0, var_1, var_2 )
{
    self endon( "rider_dead" );
    self waittillmatch( var_0, var_1 );

    if ( isdefined( var_2 ) )
        self thread [[ var_2 ]]();

    common_scripts\utility::_id_379A( "parachute_open" );
}

_id_4921( var_0 )
{
    if ( var_0 _id_0321::_id_4B29() )
        return 0;

    if ( isdefined( var_0._id_77F1 ) )
        return 0;

    if ( !isdefined( var_0.target ) )
        return 1;

    var_1 = _func_0B6( var_0.target, "targetname" );

    if ( var_1.size > 1 )
        return 0;

    var_2 = _func_18E( var_0.target, "targetname" );

    if ( isdefined( var_2 ) && var_2.classname == "info_volume" )
    {
        var_0 _meth_81A5( var_2 );
        return 0;
    }

    return 1;
}

_id_A624( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = self;

    if ( isdefined( var_2 ) && var_2 )
        var_10 = _id_02D7::_id_439B( self, var_3 );

    return var_10 _id_0ECC( var_0, var_1, var_4, var_5, var_6, var_7, var_8, var_9 );
}

_id_0ECC( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_0 notify( "animontag_thread" );
    var_0 endon( "animontag_thread" );

    if ( !isdefined( var_5 ) )
        var_5 = "animontagdone";

    if ( isdefined( self._id_6296 ) )
        var_8 = self._id_6296;
    else
        var_8 = self;

    if ( !isdefined( var_1 ) )
    {
        var_9 = var_0.origin;
        var_10 = var_0.angles;
    }
    else
    {
        var_9 = var_8 gettagorigin( var_1 );
        var_10 = var_8 _meth_8181( var_1 );
    }

    if ( isdefined( var_0._id_78D1 ) && !isdefined( var_0._id_6700 ) )
        level thread _id_0ECD( var_0, self );

    if ( !isdefined( var_6 ) )
        var_6 = 0.2;

    if ( _func_0C0( var_2 ) )
        var_2 = common_scripts\utility::random( var_2 );

    if ( isalive( var_0 ) )
    {
        var_0 _meth_8139( var_5, var_9, var_10, var_2, undefined, undefined, var_6 );

        if ( _func_0C1( var_0 ) )
            thread _id_3222( var_0, var_8, var_5 );

        if ( isdefined( var_0._id_0DFD ) )
        {
            var_0._id_0DFD = undefined;
            var_11 = _func_065( var_2 ) - 0.25;

            if ( var_11 > 0 )
                wait( var_11 );

            var_0 _meth_813C();
            var_0._id_00D9 = 0;
            var_0 thread _id_7B41();
        }
        else
        {
            if ( isdefined( var_7 ) )
            {
                waitframe();

                if ( 0 )
                {
                    var_3 = _func_2C7( var_2 );
                    var_12 = var_0 _meth_814A( var_2 );

                    foreach ( var_14 in var_3 )
                    {
                        if ( var_14["time"] > var_12 && var_14["time"] < var_7 )
                        {

                        }
                    }
                }

                var_0 _meth_8111( var_2, var_7 );
            }

            if ( isdefined( var_3 ) )
            {
                for ( var_16 = 0; var_16 < var_3.size; var_16++ )
                {
                    _func_18C( "Vehicle_aianim.gsc::animontag's 'notetracks' parameter is being removed." );
                    _func_18B( "Vehicle_aianim.gsc::animontag's 'notetracks' parameter is being removed." );
                }
            }

            var_0 waittillmatch( var_5, "end" );
        }
    }

    var_0 notify( "anim_on_tag_done" );
    var_0._id_78D1 = undefined;
}

_id_7B41()
{
    self endon( "death" );
    wait 2;

    if ( self._id_00D9 == 0 )
        self._id_00D9 = 80;
}

_id_0ECD( var_0, var_1 )
{
    if ( isdefined( var_0._id_5F6E ) && var_0._id_5F6E )
        return;

    if ( !_func_0C1( var_0 ) )
        var_0 _meth_82C3( 1 );

    var_0 endon( "anim_on_tag_done" );

    if ( !isdefined( var_0._id_1F72 ) || !var_0._id_1F72 )
        thread _id_0ECF( var_0, var_1 );

    var_2 = undefined;
    var_3 = undefined;
    var_4 = var_1.health <= 0;

    for (;;)
    {
        if ( !var_4 && !( isdefined( var_1 ) && var_1.health > 0 ) )
            break;

        var_0 waittill( "damage", var_2, var_3 );

        if ( isdefined( var_0._id_3E1C ) )
            break;

        if ( !isdefined( var_2 ) )
            continue;

        if ( var_2 < 1 )
            continue;

        if ( !isdefined( var_3 ) )
            continue;

        if ( isplayer( var_3 ) )
            break;
    }

    if ( !isalive( var_0 ) )
        return;

    thread _id_0ECE( var_0, var_1, var_3 );
}

_id_0ECE( var_0, var_1, var_2 )
{
    var_0._id_2A9B = undefined;
    var_0._id_2AA3 = undefined;
    var_0._id_0DF9 = 1;

    if ( isdefined( var_0._id_78D0 ) )
    {
        var_3 = _func_083( var_0._id_78D0, 0, 1 );
        var_4 = _func_080( var_0.origin + ( 0, 0, 16 ), var_0.origin - ( 0, 0, 10000 ) );
        var_5 = distance( var_0.origin + ( 0, 0, 16 ), var_4 );

        if ( _func_0AE( var_3[2] + 16 ) <= _func_0AE( var_5 ) )
        {
            var_0 thread _id_0321::_id_71AB( "generic_death_falling" );
            var_0 _meth_8139( "fastrope_fall", var_0.origin, var_0.angles, var_0._id_78D0 );
            var_0 waittillmatch( "fastrope_fall", "start_ragdoll" );
        }
    }

    if ( !isdefined( var_0 ) )
        return;

    var_0._id_2A9B = undefined;
    var_0._id_2AA3 = undefined;
    var_0._id_0DF9 = 1;

    if ( var_0._id_015D == "scripted" )
        var_0 _meth_813C();

    var_0 notify( "rope_death", var_2 );
    var_0 _meth_805A( var_2.origin, var_2 );

    if ( isdefined( var_0._id_82A1 ) )
    {
        var_0 _meth_82C2();
        var_6 = _func_041( var_0._id_01D0 );
        var_7 = var_0._id_01D0;

        if ( isdefined( var_6 ) )
        {
            var_0 detach( var_6, "tag_weapon_right" );
            var_8 = var_0 gettagorigin( "tag_weapon_right" );
            var_9 = var_0 _meth_8181( "tag_weapon_right" );
            level._id_48CD = spawn( "weapon_" + var_7, ( 0, 0, 0 ) );
            level._id_48CD.angles = var_9;
            level._id_48CD.origin = var_8;
        }
    }
    else
        var_0 animscripts\shg_asm\soldier\common\shared::_id_348F();

    if ( isdefined( var_0._id_2A86 ) )
    {
        if ( isdefined( var_0._id_426E ) )
        {
            var_10 = 0.33;

            if ( isdefined( var_0._id_61BB ) )
                var_10 = var_0._id_61BB;

            var_11 = var_0 _meth_814A( var_0._id_426C );

            if ( var_11 < var_10 )
                wait( var_0._id_426E * ( var_10 - var_11 ) );

            if ( _func_279( var_0 ) )
                return;
        }

        var_12 = length( var_0._id_2A86 );
        var_13 = vectornormalize( var_1 _meth_81AB( var_0._id_2A86 ) - var_0.origin ) * var_12;
        var_0 _meth_8029( "torso_lower", var_13 );
    }
    else
        var_0 _meth_8028();
}

_id_0ECF( var_0, var_1 )
{
    var_0 endon( "anim_on_tag_done" );
    var_0 endon( "death" );
    var_1 waittill( "death", var_2, var_3, var_4 );
    var_5 = 0;

    if ( isdefined( var_0._id_61BB ) && isdefined( var_0._id_426C ) )
    {
        var_6 = var_0 _meth_814A( var_0._id_426C );

        if ( var_6 < var_0._id_61BB )
            var_5 = 1;
    }

    if ( !_func_279( var_0 ) )
    {
        if ( var_5 )
        {
            var_0 notify( "killanimscript" );
            waittillframeend;
            var_0 thread _id_2CCB();
        }

        if ( isdefined( var_2 ) )
            var_0 _meth_805A( var_0.origin, var_2 );
        else
            var_0 _meth_805A();
    }
}

_id_2CCB()
{
    waitframe();

    if ( !_func_279( self ) )
        self delete();
}

_id_3222( var_0, var_1, var_2 )
{
    var_0 endon( "newanim" );
    var_1 endon( "death" );
    var_0 endon( "death" );
    var_3 = var_0 animscripts\shared::_id_3222( var_2 );

    if ( isdefined( var_3 ) && var_3 == "finish" )
        var_0 _meth_813C();
}

_id_0EA0( var_0, var_1, var_2, var_3 )
{
    var_0 _meth_8139( "movetospot", var_1, var_2, var_3 );
    var_0 waittillmatch( "movetospot", "end" );
}

_id_493A( var_0, var_1, var_2 )
{
    if ( !isalive( var_0 ) )
        return;

    if ( isdefined( self._id_66FB ) )
        return;

    var_3 = _id_0E2D( self, var_0._id_A390 );
    var_0._id_A2DE = var_1;

    if ( isdefined( var_3._id_394E ) )
        return _id_48F7( var_0 );

    if ( isdefined( level._id_A39F ) && isdefined( level._id_A39F[self.classname] ) )
    {
        self [[ level._id_A39F[self.classname] ]]();
        return;
    }

    if ( isdefined( var_3._id_A035 ) && isdefined( self ) )
    {
        if ( isdefined( self._id_324F ) && self._id_324F )
            return;

        thread _id_4910( var_0, var_0._id_A390, 1 );
        wait( var_3._id_A035 );

        if ( isdefined( var_0 ) && isdefined( self ) )
        {
            self._id_4896 = var_0._id_A390;
            _id_0323::_id_A2C9( "unload" );
        }

        return;
    }

    if ( isdefined( var_0 ) )
    {
        if ( isdefined( var_0._id_78D1 ) && var_2 != "bm21_troops" )
            return;

        [[ level._id_47DE ]]( "MOD_RIFLE_BULLET", "torso_upper", var_0.origin );

        if ( var_2 == "bm21_troops" )
        {
            var_0._id_0013 = 1;
            var_0 _meth_805A();
        }
        else
        {
            if ( isdefined( var_3._id_2D23 ) && var_3._id_2D23 == 1 )
            {
                var_0 delete();
                return;
            }

            _id_0ECE( var_0, self, var_1 );
        }
    }
}

_id_4930( var_0, var_1 )
{
    return isdefined( _id_0E2D( self, var_1 )._id_9E97 );
}

_id_492F( var_0, var_1 )
{
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    var_2 = _id_0E2D( self, var_1 );

    if ( isdefined( var_2._id_A3D4 ) )
        thread _id_8629( var_2._id_A3D4 );

    _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_9E97 );
    thread _id_4910( var_0, var_1 );
}

_id_492D( var_0, var_1 )
{
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    var_2 = _id_0E2D( self, var_1 );

    if ( isdefined( var_2._id_A3D3 ) )
        thread _id_8629( var_2._id_A3D3 );

    _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_9E85 );
    thread _id_4910( var_0, var_1 );
}

_id_492E( var_0, var_1 )
{
    return isdefined( _id_0E2D( self, var_1 )._id_9E85 );
}

_id_492C( var_0, var_1 )
{
    var_2 = level._id_A2CC[self.classname][var_1];

    if ( isdefined( var_2._id_504D ) )
        var_0._id_A343 = var_2._id_504D;
}

_id_492B( var_0, var_1 )
{
    var_2 = level._id_A2CC[self.classname][var_1];

    if ( isdefined( var_2._id_504C ) )
        var_0._id_A343 = var_2._id_504C;
}

_id_0B23()
{
    self endon( "death" );
    self waittill( "loaded" );
    _id_0323::_id_4816( self );
}

_id_855D( var_0, var_1 )
{
    var_2 = var_0._id_829B;

    if ( isdefined( var_2 ) )
    {
        if ( var_2 >= var_1 || var_2 < 0 )
        {
            if ( gettime() < 1000 )
                waitframe();

            return undefined;
        }
    }

    if ( isdefined( var_0._id_3E14 ) )
        var_2 = var_0._id_3E14;

    if ( isdefined( var_2 ) )
        return var_2;

    if ( !isdefined( self._id_A20A ) )
        return;

    for ( var_3 = 0; var_3 < self._id_A20A.size; var_3++ )
    {
        if ( self._id_A20A[var_3] )
            continue;

        return var_3;
    }

    if ( isdefined( var_0._id_82DC ) )
    {

    }
}

_id_491B( var_0, var_1, var_2 )
{
    var_0 notify( "guy_man_turret_start" );
    var_0 endon( "death" );
    var_0 endon( "jumpedout" );
    var_0 endon( "jumping_out" );
    var_0 endon( "change_seat" );
    var_3 = _id_0E2D( self, var_1 );

    if ( !isdefined( self._id_615C ) || !isdefined( self._id_615C[var_3._id_615C] ) )
        return;

    var_0._id_0190 = 1;
    var_4 = self._id_615C[var_3._id_615C];
    var_4 endon( "death" );

    if ( !isalive( var_0 ) )
        return;

    var_4 endon( "death" );
    var_0 endon( "death" );

    if ( isdefined( var_2 ) && isdefined( var_3._id_6EAC ) )
        [[ var_3._id_6EAC ]]( self, var_0, var_1, var_4 );

    _id_032A::_id_85BC( var_4 );
    var_4 _meth_85A9( 0 );
    var_0 endon( "guy_man_turret_stop" );
    level thread _id_02D7::_id_614F( var_4, _id_0321::_id_448F() );
    var_4 _meth_806E( 1 );
    var_5 = 0;

    if ( isdefined( var_3._id_560B ) && var_3._id_560B )
    {
        var_6 = _id_031C::_id_43A0( var_4.classname );

        if ( !isdefined( var_6 ) )
            var_4 thread _id_02D8::main( var_0, var_3 );
        else
            var_5 = 1;
    }
    else
        var_5 = 1;

    if ( var_5 )
    {
        for (;;)
        {
            if ( !isdefined( var_0 _meth_8193() ) )
            {
                var_0 _meth_8189( var_4 );
                var_4 _id_031A::_id_9F0C( var_0 );
            }

            wait 1;
        }
    }
}

_id_4907( var_0, var_1 )
{
    if ( isdefined( var_0 ) )
    {
        var_2 = var_0 _meth_806D();
        var_0 _meth_806C( "manual" );
        var_1 _meth_818A();
        var_0 _meth_806C( var_2 );
        var_1 _meth_8057();
        var_3 = _id_0E2D( self, var_1._id_A390 );
        _id_A62A( var_1, var_3._id_8C6E, var_3._id_8C6F, var_3._id_5DC4, var_3._id_560B, var_3._id_7594 );
    }
}

_id_A326( var_0 )
{
    var_1 = [];

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    foreach ( var_3 in self._id_615C )
    {
        var_4 = var_3 _meth_80E2();

        if ( isdefined( var_4 ) )
        {
            if ( isplayer( var_4 ) )
            {
                if ( var_0 )
                    var_1[var_1.size] = var_4;

                continue;
            }

            var_1[var_1.size] = var_4;
        }
    }

    return var_1;
}

_id_4934( var_0 )
{
    var_0 endon( "jumpedout" );
    var_0 waittill( "death" );

    if ( isdefined( var_0 ) )
        var_0 _meth_8057();
}

_id_48F7( var_0 )
{
    if ( !isdefined( var_0._id_A390 ) )
        return;

    var_1 = var_0._id_A390;
    var_2 = _id_0E2D( self, var_1 );

    if ( !isdefined( var_2._id_394E ) )
        return;

    [[ level._id_47DE ]]( "MOD_RIFLE_BULLET", "torso_upper", var_0.origin );
    var_0._id_2A9B = var_2._id_394E;
    var_3 = self.angles;
    var_4 = var_0.origin;

    if ( isdefined( var_2._id_394F ) )
    {
        var_4 = var_4 + anglestoforward( var_3 ) * var_2._id_394F[0];
        var_4 = var_4 + anglestoright( var_3 ) * var_2._id_394F[1];
        var_4 = var_4 + anglestoup( var_3 ) * var_2._id_394F[2];
    }

    var_0 = _id_2612( var_0 );
    _id_2E3D( var_0, "weapon_" );
    var_0 _meth_82C2();
    var_0.origin = var_4;
    var_0.angles = var_3;
    var_0 _meth_8139( "deathanim", var_4, var_3, var_2._id_394E );
    var_5 = 0.3;

    if ( isdefined( var_2._id_3950 ) )
        var_5 = var_2._id_3950;

    var_6 = _func_065( var_2._id_394E );
    var_7 = gettime() + var_6 * 1000;
    wait( var_6 * var_5 );
    var_8 = ( 0, 0, 1 );
    var_9 = var_0.origin;

    if ( getdvar( "ragdoll_enable" ) == "0" )
    {
        var_0 delete();
        return;
    }

    if ( _func_0C1( var_0 ) )
        var_0 animscripts\shg_asm\soldier\common\shared::_id_348F();
    else
        _id_2E3D( var_0, "weapon_" );

    while ( !var_0 _meth_81E0() && gettime() < var_7 )
    {
        var_9 = var_0.origin;
        waitframe();
        var_8 = var_0.origin - var_9;
        var_0 _meth_8028();
    }

    waitframe();
    var_8 = var_8 * 20000;

    for ( var_10 = 0; var_10 < 3; var_10++ )
    {
        if ( isdefined( var_0 ) )
            var_9 = var_0.origin;

        waitframe();
    }

    if ( !var_0 _meth_81E0() )
        var_0 delete();
}

_id_2612( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    var_3 = spawn( "script_model", var_0.origin );
    var_3.angles = var_0.angles;
    var_3 setmodel( var_0.model );
    var_4 = var_0 getattachsize();

    for ( var_5 = 0; var_5 < var_4 && ( var_2 || var_5 < 1 ); var_5++ )
        var_3 attach( var_0 getattachmodelname( var_5 ), var_0 getattachtagname( var_5 ) );

    var_3 _meth_810F( #animtree );

    if ( isdefined( var_0.team ) )
        var_3.team = var_0.team;

    if ( !var_1 )
        var_0 delete();

    var_3 _meth_8044();
    return var_3;
}

_id_A2D8( var_0, var_1 )
{
    self _meth_810F( var_1 );
    self _meth_8146( var_0 );
}

_id_A32C( var_0 )
{
    var_1 = _id_0E2D( self, var_0 );
    return _id_A629( var_1._id_451A, var_1._id_8C6E, var_1._id_560B, var_0, var_1._id_A328 );
}

_id_A629( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = undefined;
    var_6 = undefined;
    var_7 = spawnstruct();
    var_8 = undefined;
    var_9 = undefined;

    if ( isdefined( var_2 ) && var_2 )
    {
        var_10 = _id_02D7::_id_439B( self, var_3 );
        var_5 = var_10 gettagorigin( var_1 );
        var_6 = var_10 _meth_8181( var_1 );
    }
    else
    {
        var_5 = self gettagorigin( var_1 );
        var_6 = self _meth_8181( var_1 );
    }

    var_8 = _func_06D( var_5, var_6, var_0 );
    var_9 = _func_06E( var_5, var_6, var_0 );
    var_7.origin = var_8;
    var_7.angles = var_9;
    var_7._id_A390 = var_3;
    var_7.animation = var_0;
    var_7._id_0EA6 = var_4;
    return var_7;
}

_id_55EA( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        return 1;

    var_3 = var_0.classname;
    var_4 = level._id_A3E4[var_3][var_2];

    foreach ( var_6 in var_4 )
    {
        if ( var_6 == var_1 )
            return 1;
    }

    return 0;
}

_id_55EC( var_0 )
{
    foreach ( var_2 in self._id_7FBA )
    {
        if ( !isdefined( var_2 ) )
            continue;

        if ( isdefined( var_2._id_3E14 ) && var_0 == var_2._id_3E14 )
            return 1;

        if ( isdefined( var_2._id_829B ) && var_0 == var_2._id_829B )
            return 1;
    }

    return 0;
}

_id_40B8( var_0 )
{
    var_1 = level._id_A2CC[self.classname];
    var_2 = [];
    var_3 = [];

    for ( var_4 = 0; var_4 < self._id_A20A.size; var_4++ )
    {
        if ( self._id_A20A[var_4] )
            continue;

        if ( _id_55EC( var_4 ) )
            continue;

        if ( isdefined( var_1[var_4]._id_451A ) && _id_55EA( self, var_4, var_0 ) )
        {
            var_5 = _id_0E2D( self, var_4 );

            if ( isdefined( var_5._id_451A ) && ( !_func_0C0( var_5._id_451A ) || var_5._id_451A.size > 0 ) )
                var_2[var_2.size] = var_4;
        }
        else
            var_3[var_3.size] = var_4;
    }

    var_6 = spawnstruct();
    var_6._id_13B2 = var_2;
    var_6._id_6728 = var_3;
    return var_6;
}

_id_441A()
{
    if ( isdefined( self._id_6296 ) )
        return self._id_6296;
    else
        return self;
}

_id_2E3D( var_0, var_1 )
{
    var_2 = var_0 getattachsize();
    var_3 = [];
    var_4 = [];
    var_5 = 0;

    for ( var_6 = 0; var_6 < var_2; var_6++ )
    {
        var_7 = var_0 getattachmodelname( var_6 );
        var_8 = var_0 getattachtagname( var_6 );

        if ( issubstr( var_7, var_1 ) )
        {
            var_3[var_5] = var_7;
            var_4[var_5] = var_8;
            var_5++;
        }
    }

    for ( var_6 = 0; var_6 < var_3.size; var_6++ )
        var_0 detach( var_3[var_6], var_4[var_6] );
}

_id_8B5A()
{
    if ( !_func_0C1( self ) )
        return 0;

    if ( !isdefined( self._id_6C34 ) )
        return 0;

    return !isdefined( self._id_5F6E );
}

_id_491F( var_0, var_1 )
{
    return isdefined( _id_0E2D( self, var_1 )._id_7639 );
}

_id_491E( var_0, var_1 )
{
    var_2 = _id_0E2D( self, var_1 );

    if ( !isdefined( var_2._id_7639 ) )
        return;

    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_7639 );

    for (;;)
        _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_763A );
}

_id_4911( var_0, var_1 )
{
    var_2 = _id_0E2D( self, var_1 );

    if ( !isdefined( var_2._id_5043 ) )
        return;

    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );

    for (;;)
        _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_5043 );
}

_id_4912( var_0, var_1 )
{
    return isdefined( _id_0E2D( self, var_1 )._id_5043 );
}

_id_4913( var_0, var_1 )
{
    var_2 = _id_0E2D( self, var_1 );

    if ( !isdefined( var_2._id_5043 ) )
        return;

    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    _id_A624( var_0, var_2._id_8C6E, var_2._id_560B, var_1, var_2._id_5044 );
    thread _id_4910( var_0, var_1 );
}

_id_4914( var_0, var_1 )
{
    return isdefined( _id_0E2D( self, var_1 )._id_5044 );
}

_id_9148( var_0 )
{
    self waittill( "stable_for_unlink" );

    if ( isalive( var_0 ) )
        var_0 _meth_8057();
}

_id_9B92()
{

}

_id_0E98( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "undefined";

    var_1 = [];
    var_2 = self._id_7E77;
    var_3 = undefined;
    var_4 = [];
    var_5 = [];

    if ( var_0 == "unload" && self._id_7E77.size > 1 )
    {
        var_3 = _id_0325::_id_411E( level.player );

        if ( isdefined( var_3 ) )
            var_2 = _id_0325::_id_8F1C( self, var_3 );
    }

    var_6 = _id_43B1();

    foreach ( var_8 in var_2 )
    {
        if ( !isalive( var_8 ) )
            continue;

        if ( isdefined( level._id_A2CB[var_0] ) && ![[ level._id_A2CB[var_0] ]]( var_8, var_8._id_A390 ) )
            continue;

        var_9 = _id_02D7::_id_439B( self, var_8._id_A390 );

        if ( isdefined( var_9 ) && !_id_30E2( self, var_8 ) )
            continue;

        if ( isdefined( var_3 ) )
        {
            if ( common_scripts\utility::_id_0F79( var_3["shoot"], var_8._id_A390 ) )
            {
                var_4[var_4.size] = var_8;
                continue;
            }
            else if ( common_scripts\utility::_id_0F79( var_3["exit"], var_8._id_A390 ) )
                var_5[var_5.size] = var_8;
        }

        _id_0E97( var_8, var_0 );
        var_1[var_1.size] = var_8;
    }

    if ( isdefined( var_4 ) && var_4.size > 0 )
    {
        for (;;)
        {
            var_11 = 1;

            foreach ( var_13 in var_5 )
            {
                if ( isdefined( var_13._id_7E7F ) )
                {
                    var_11 = 0;
                    continue;
                }
            }

            if ( var_11 )
                break;
            else
                waitframe();
        }

        if ( isdefined( self ) )
        {
            foreach ( var_8 in var_4 )
            {
                if ( isalive( var_8 ) && isdefined( var_8._id_A390 ) )
                {
                    _id_0E97( var_8, var_0 );
                    var_1[var_1.size] = var_8;
                }
            }
        }
    }

    return var_1;
}

_id_0E97( var_0, var_1 )
{
    if ( var_1 != "unload" || !_id_0325::_id_8B99( var_0, self, var_0._id_A390 ) )
        var_0 notify( "newanim" );

    if ( isdefined( level._id_A2CD[var_1] ) )
        thread [[ level._id_A2CD[var_1] ]]( var_0, var_0._id_A390 );
    else
        thread _id_4939( var_0, var_0._id_A390, var_1 );
}

_id_30E2( var_0, var_1 )
{
    if ( isdefined( var_0._id_82CC ) && var_0._id_82CC )
        return 1;

    if ( isdefined( var_1 ) && isdefined( var_1._id_82CC ) && var_1._id_82CC )
        return 1;

    return 0;
}

_id_4939( var_0, var_1, var_2 )
{
    var_0 endon( "newanim" );
    self endon( "death" );
    var_0 endon( "death" );
    var_3 = _id_0E2D( self, var_1 );

    if ( isdefined( var_3._id_0B3E[var_2] ) )
        thread _id_8629( var_3._id_0B3E[var_2] );

    _id_A624( var_0, var_3._id_8C6E, var_3._id_560B, var_1, var_3._id_0B3D[var_2] );
    _id_4910( var_0, var_1 );
}

_id_48FA()
{
    self._id_A345 = undefined;
    self._id_9169 = undefined;
    self._id_A390 = undefined;
    self._id_2CAC = undefined;
    self._id_7E7D = undefined;
}

_id_2D02()
{
    var_0 = self _meth_8090();
    var_1 = self _meth_8216( 1, 0, 0 );
    var_2 = distance( var_1, var_0 );
    var_3 = _func_0CE();

    foreach ( var_5 in var_3 )
    {
        if ( distance( var_5.origin, var_0 ) < var_2 )
            var_5 delete();
    }
}

_id_2FB0()
{
    if ( isdefined( self._id_7E7F ) || _func_279( self._id_7E7F ) )
        self._id_7E7F _id_48FE( self, self._id_A390 );
}

_id_48FE( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = "NONE";

    if ( var_2 != "guy_change_seats" )
    {
        waittillframeend;
        waittillframeend;
    }

    var_0 notify( "jumpedout" );

    if ( isdefined( self ) )
    {
        if ( var_2 != "guy_change_seats" || !isalive( var_0 ) )
            self._id_7E77 = common_scripts\utility::_id_0F93( self._id_7E77, var_0 );

        self._id_A20A[var_1] = 0;
    }

    var_0._id_7E7F = undefined;
    var_0._id_3401 = undefined;
    var_0 _id_48FA();
}

_id_4300()
{
    var_0 = _id_0E2D( self._id_7E7F, self._id_A390 );

    if ( !isdefined( var_0 ) )
        return undefined;

    if ( !isdefined( var_0._id_5AF9 ) )
        return undefined;

    if ( !isdefined( var_0._id_5AF7 ) )
    {
        var_1 = _id_41B1();
        [var_3, var_4] = self._id_7E7F _id_0331::_id_A626( var_0._id_8C6E, var_0._id_560B, self._id_A390, var_1, var_0._id_45DF, var_0._id_A32E, undefined );
        var_5 = _id_4231( var_3 );
        var_0._id_5AF7 = var_5[2];
    }

    return var_0._id_5AF7;
}

_id_4231( var_0, var_1, var_2 )
{
    var_3 = _id_5FA5();
    var_3 _meth_813E( var_0, 1, 0, 0 );

    if ( isdefined( var_1 ) )
        var_3 _meth_8111( var_0, var_1 );
    else
        var_3 _meth_8111( var_0, 0 );

    var_4 = var_3.origin;
    waitframe();

    if ( isdefined( var_2 ) )
        var_3 _meth_8111( var_0, var_2 );
    else
        var_3 _meth_8111( var_0, 1.0 );

    waitframe();
    var_5 = var_3.origin;
    var_6 = var_5 - var_4;
    return var_6;
}

_id_42FF( var_0 )
{
    foreach ( var_2 in self._id_7E77 )
    {
        if ( isdefined( var_2 ) )
        {
            if ( var_2._id_A390 == var_0 )
                return var_2;
        }
    }
}

_id_5FA5( var_0 )
{
    if ( isdefined( self._id_34D4 ) && ( !isdefined( var_0 ) || var_0 ) )
        var_1 = self._id_34D4;
    else
    {
        if ( isdefined( self._id_0EC4 ) )
        {
            if ( !isdefined( level._id_80C8[self._id_0EC4] ) )
            {
                level._id_80C8[self._id_0EC4] = #animtree;
                level._id_80CD[self._id_0EC4] = self.model;
            }

            if ( !isdefined( level._id_80C8[self._id_0EC4] ) )
                return;

            var_1 = _id_0321::_id_8F82( self._id_0EC4, ( 0, -300, 0 ), ( 0, 0, 0 ) );
        }
        else
        {
            var_1 = spawn( "script_model", ( 0, 0, 0 ) );
            var_1 _meth_810F( #animtree );
            var_1 setmodel( self.model );
        }

        self._id_34D4 = var_1;

        if ( isdefined( self._id_01D0 ) )
        {
            var_2 = _func_041( self._id_01D0 );
            var_1 attach( var_2, "tag_weapon_right" );
            var_1 _id_0321::_id_A0D9( self._id_01D0 );
        }

        var_1 _meth_805C();
    }

    return var_1;
}
