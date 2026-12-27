// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_4F37()
{
    if ( !isdefined( level._id_47E2 ) )
        level._id_47E2 = 0;

    if ( !isdefined( level._id_47E3 ) )
        level._id_47E3 = [];

    _id_064A();
}

_id_4F2E()
{
    _id_4F34();
    _id_4F36();
    _id_4F2C();
}

_id_4F34( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    thread _id_02BF::_id_5EC6( "dynamic" );
    self._id_00CA = 1;
    self._id_00CE = 1;
    self._id_019F = self;
}

_id_4F33()
{
    thread _id_02BF::_id_5EC6( "dynamic" );
    self._id_00CA = 0;
    self._id_00CE = 0;
    self._id_019F = undefined;

    if ( isdefined( self._id_5F6E ) && self._id_5F6E )
        thread _id_0321::_id_93D8();
}

_id_4F36()
{
    self._id_4F2A = 0;
    level._id_47E3[level._id_47E3.size] = self;
}

_id_4F2C()
{
    var_0 = "headtracking_idle_1";

    if ( isdefined( self.animation ) )
        var_0 = self.animation;

    if ( !isdefined( self._id_0EC4 ) )
        self._id_0EC4 = "generic";

    thread _id_0293::_id_0E0D( self, var_0 );
    self._id_4F2B = var_0;
}

_id_4F30()
{
    _id_02BF::_id_85B0( "headlook_tuning_angry" );
    self _meth_8146( self._id_4F2B, 1.0, 1, 1.1 );
}

_id_4F2F()
{
    _id_02BF::_id_85B0( "headlook_tuning_aloof" );
    self _meth_8146( self._id_4F2B, 1.0, 1, 0.9 );
}

_id_4F31()
{
    _id_02BF::_id_85B0( "headlook_tuning_nervous" );
    self _meth_8146( self._id_4F2B, 1.0, 1, 1 );
}

_id_4F32()
{
    thread _id_02BF::_id_5EC6();
    wait 1;
    var_0 = 200;
    var_1 = 30;
    var_2 = 10;

    for (;;)
    {
        _id_02BF::_id_85AD( "position" );
        var_3 = ( 0, var_1, 0 );
        _id_02BF::_id_84CD( self gettagorigin( "tag_eye" ) + _func_112( anglestoforward( self.angles ), var_3 ) * var_0 );
        wait 1;
        var_3 = ( 0, -1 * var_1, 0 );
        _id_02BF::_id_84CD( self gettagorigin( "tag_eye" ) + _func_112( anglestoforward( self.angles ), var_3 ) * var_0 );
        wait 1;
        var_3 = ( var_2, 0, 0 );
        _id_02BF::_id_84CD( self gettagorigin( "tag_eye" ) + _func_112( anglestoforward( self.angles ), var_3 ) * var_0 );
        wait 1;
        var_3 = ( -1 * var_2, 0, 0 );
        _id_02BF::_id_84CD( self gettagorigin( "tag_eye" ) + _func_112( anglestoforward( self.angles ), var_3 ) * var_0 );
        wait 1;
        var_3 = ( -1 * var_2, var_1, 0 );
        _id_02BF::_id_84CD( self gettagorigin( "tag_eye" ) + _func_112( anglestoforward( self.angles ), var_3 ) * var_0 );
        wait 1;
        var_3 = ( var_2, var_1, 0 );
        _id_02BF::_id_84CD( self gettagorigin( "tag_eye" ) + _func_112( anglestoforward( self.angles ), var_3 ) * var_0 );
        wait 1;
        var_3 = ( var_2, -1 * var_1, 0 );
        _id_02BF::_id_84CD( self gettagorigin( "tag_eye" ) + _func_112( anglestoforward( self.angles ), var_3 ) * var_0 );
        wait 1;
        var_3 = ( -1 * var_2, -1 * var_1, 0 );
        _id_02BF::_id_84CD( self gettagorigin( "tag_eye" ) + _func_112( anglestoforward( self.angles ), var_3 ) * var_0 );
        wait 1;
    }
}

_id_4F2D( var_0 )
{
    var_1 = 2;
    var_2 = [ "headlook_tuning_default", "headlook_tuning_nervous", "headlook_tuning_angry", "headlook_tuning_aloof" ];

    for (;;)
    {
        var_3 = _func_0A4( 0, var_0.size );
        var_4 = _func_0A4( 0, var_0.size );

        if ( var_0[var_3] _id_4F35() )
        {
            foreach ( var_6 in var_0 )
            {
                var_6 _id_02BF::_id_85AD( "player" );
                var_6 _id_02BF::_id_851A( "face2" );
            }

            var_0[var_3] thread _id_4BF1( var_1 );
            wait( var_1 );

            foreach ( var_6 in var_0 )
            {
                if ( var_6 != var_0[var_3] )
                    var_6 _id_02BF::_id_84CD( var_0[var_3] geteye() );
            }
        }
        else if ( var_3 == var_4 )
        {
            foreach ( var_6 in var_0 )
            {
                var_6 _id_02BF::_id_85AD( "player" );
                var_6 _id_02BF::_id_851A( "face2" );
            }

            var_0[var_3] thread _id_4BF1( var_1 );
            wait( var_1 );

            foreach ( var_6 in var_0 )
            {
                if ( var_6 != var_0[var_3] )
                    var_6 _id_02BF::_id_84CD( var_0[var_3] geteye() );
            }
        }
        else
        {
            var_0[var_3] thread _id_4BF1( var_1 );

            foreach ( var_6 in var_0 )
            {
                if ( var_6 != var_0[var_3] )
                {
                    var_6 _id_02BF::_id_84CD( var_0[var_3] geteye() );
                    continue;
                }

                var_6 _id_02BF::_id_84CD( var_0[var_4] geteye() );
            }

            wait( var_1 );

            if ( _func_0A3( 100 ) > 50 )
                var_0[var_4] _id_02BF::_id_4BE2( 2, 15 );
            else
                var_0[var_4] _id_02BF::_id_4BE2( 1, 0, 10 );
        }

        wait 2.5;
    }
}

_id_4F35()
{
    if ( randomint( 100 ) <= level._id_47E2 && distance( level.player geteye(), self geteye() ) < 800 )
        return 1;

    return 0;
}

#using_animtree("generic_human");

_id_4BF1( var_0 )
{
    var_1 = _id_0293::_id_455D();
    self _meth_8146( var_1, 1, 0.2, 1 );
    wait( var_0 );
    self _meth_813D( %scripted_talking, 0.2 );
    self _meth_813D( %scripted_talking_no_sgx, 0.2 );
}

_id_2960()
{
    self waittill( "death" );
}

_id_064A()
{
    level._id_80C5["generic"]["headtracking_idle_1"][0] = %headtracking_stubborn_idle;
    level._id_80C5["generic"]["headtracking_idle_2"][0] = %headtracking_stand_exposed_idle;
    level._id_80C5["generic"]["headtracking_coverCrouch_idle"][0] = %headtracking_cornercrr_over_idle;
    level._id_80C5["generic"]["headtracking_cornerstndl_look_idle"][0] = %headtracking_cornerstndl_look_idle;
    level._id_80C5["generic"]["headlook_walk_1"][0] = %headlook_walk_f;
    level._id_80C5["generic"]["headlook_walk_2"][0] = %patrol_investigate_walk;
}
