// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( isdefined( level._id_0659 ) )
        return;

    level._id_0659 = 1;
    level._id_506B = 0;
    level._id_0655 = [ "J_SpineLower", "J_SpineUpper", "J_Head", "J_Shoulder_LE", "J_Shoulder_RI", "J_Elbow_LE", "J_Elbow_RI", "J_Wrist_LE", "J_Wrist_RI", "J_Ankle_LE", "J_Ankle_RI", "J_Knee_LE", "J_Knee_RI" ];
    _id_5101();
}

_id_5101()
{
    level._effect["fire_onEnt_01"] = loadfx( "vfx/fire/man_on_fire_01" );
    level._effect["fire_onEnt_01_grit"] = loadfx( "vfx/fire/man_on_fire_01_grit" );
    level._effect["fire_onEnt_02"] = loadfx( "vfx/fire/fire_lp_s" );
}

_id_50E1()
{
    for (;;)
    {
        if ( !isalive( self ) )
            return;

        self waittill( "damage", var_0, var_1, var_2, var_3, var_4 );

        if ( isdefined( var_4 ) && ( var_4 == "MOD_BURNED" || var_4 == "MOD_BURNED_OVER_TIME" ) )
        {
            if ( _id_2139() && !common_scripts\utility::_id_562E( self._id_0657 ) )
            {
                _id_50DF();
                continue;
            }

            if ( isdefined( self._id_50DE ) )
            {
                _id_50DF( self._id_50DE );
                continue;
            }

            _id_50DF( 5 );
        }
    }
}

_id_50DF( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    self endon( "incendiary_stop_ai_burn_" + var_1 );
    var_2 = common_scripts\utility::_id_8FFC();
    var_2 _meth_8055( self, "tag_origin", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_3 = "fire_onEnt_01";
    var_4 = "fire_onEnt_01_grit";

    if ( isdefined( self._id_296C ) )
        var_3 = self._id_296C;

    if ( isdefined( self._id_296D ) )
        var_4 = self._id_296D;

    var_5 = level._effect[var_3];
    var_6 = level._effect[var_4];
    var_7 = level._id_0655.size;
    var_8 = [];

    if ( !isdefined( self._id_50E0 ) )
        self._id_50E0 = [];

    if ( !isdefined( self._id_50E0[var_1] ) )
        self._id_50E0[var_1] = [];

    for ( var_9 = 0; var_9 < var_7; var_9++ )
    {
        var_10 = level._id_0655[var_9];

        if ( self _meth_8445( var_10 ) > -1 )
        {
            var_11 = common_scripts\utility::_id_8FFC();
            var_11 _meth_8055( self, var_10, ( 0, 0, 0 ), ( 0, 0, 0 ) );
            _func_147( var_5, var_11, "tag_origin" );
            _func_147( var_6, self, var_10 );
            var_11._id_3F73 = var_5;
            var_11._id_4875 = var_6;
            var_11._id_95AA = var_10;
            var_8 = common_scripts\utility::_id_0F6F( var_8, var_11 );
            self._id_50E0[var_1] = var_8;
            waitframe();
        }
    }

    if ( isdefined( var_0 ) )
        wait( var_0 );
    else
    {
        var_12 = undefined;

        for (;;)
        {
            self waittill( "death" );
            var_12 = var_2 _meth_83F2();

            if ( !isdefined( var_12 ) )
                break;

            if ( _func_388( var_12 ) )
                break;
        }

        if ( isdefined( var_12 ) && _func_388( var_12 ) )
        {
            foreach ( var_11 in var_8 )
                var_11 _meth_8057();

            wait 5.0;
        }
    }

    var_2 delete();
    _id_50E2( var_1, var_8 );

    if ( isdefined( self ) && common_scripts\utility::_id_562E( self._id_0657 ) )
        self _meth_8059( self.health, self.origin, level.player, self, "MOD_BURNED" );
}

_id_2139()
{
    if ( getdvarint( "4762" ) && isdefined( self._id_0F48 ) && self._id_0F48 == "soldier" )
        return 1;
    else
        return 0;
}

_id_50E2( var_0, var_1 )
{
    self notify( "incendiary_stop_ai_burn_" + var_0 );

    if ( !isdefined( var_1 ) )
        var_1 = self._id_50E0[var_0];

    if ( isdefined( var_1 ) )
    {
        var_1 = common_scripts\utility::_id_0FA0( var_1 );

        foreach ( var_3 in var_1 )
        {
            _func_148( var_3._id_3F73, var_3, "TAG_ORIGIN" );
            var_3 delete();
        }
    }

    if ( isdefined( self._id_50E0 ) && isdefined( self._id_50E0[var_0] ) )
        self._id_50E0[var_0] = undefined;
}
