// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    self endon( "death" );
    self endon( "killanimscript" );
    animscripts\shg_asm\asm_interface::_id_1078();
    animscripts\shg_asm\soldier\common\shared::_id_7B42( 0 );
    animscripts\shg_asm\blackboard::_id_177A( 0, "grenade_throw_vec", undefined );
    var_0 = animscripts\shg_asm\blackboard::_id_1772( "grenade_throw_at_position" );

    if ( !isdefined( var_0 ) )
        return;

    if ( !isdefined( animscripts\shg_asm\blackboard::_id_1772( "smoke_grenade_type" ) ) )
    {
        if ( self._id_00B2 == 0 )
            self._id_00B2 = 1;
    }

    var_1 = animscripts\shg_asm\soldier\common\shared::_id_4248( 0 );
    var_2 = animscripts\shg_asm\asm_interface::_id_104B();
    var_2 = animscripts\shg_asm\asm_interface::_id_1077( var_2 );
    var_3 = var_2 + "_grenade";

    if ( !animscripts\shg_asm\asm_interface::_id_1076( var_3 ) )
    {
        if ( self._id_0794._id_7587 == "stand" )
        {
            var_3 = "exposed_grenade";
            var_1 = "exposed";
        }
        else
        {
            var_3 = "exposed_crouch_grenade";
            var_1 = "exposed_crouch";
        }
    }

    var_4 = animscripts\shg_asm\blackboard::_id_1772( "smoke_grenade_type" );

    if ( animscripts\shg_asm\soldier\common\shared::_id_216E( var_0 ) )
        animscripts\shg_asm\soldier\common\shared::_id_30F1( var_3, self._id_010D, var_1, var_4, 1 );
    else
    {

    }
}

_id_0085()
{
    animscripts\shg_asm\blackboard::_id_177C( "grenade_throw_at_position", undefined );
    animscripts\shg_asm\blackboard::_id_177C( "smoke_grenade_type", undefined );
    animscripts\shg_asm\asm_interface::_id_103B();
}
