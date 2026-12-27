// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_52A0()
{
    if ( !anim._id_A20B )
        return;

    if ( !isdefined( self._id_0794._id_292E ) )
    {
        self._id_0794._id_292E = 0;
        self._id_0794._id_5056 = anim._id_0BB2;
        self._id_39A2 = [];
        self._id_399F = 0;
    }
}

_id_8078( var_0 )
{
    var_1 = undefined;
    var_2 = undefined;

    switch ( self._id_A600 )
    {
        case "xslice":
        case "pmc":
        case "czech":
        case "french":
        case "delta":
        case "taskforce":
        case "seal":
        case "american":
            var_3 = "friendly";
            var_2 = anim._id_688E;
            break;
        default:
            var_3 = "enemy";
            var_2 = anim._id_688A;
    }

    var_1 = 1 + self getentitynumber() % var_2;
    var_3 = var_3 + "_" + var_1;
    var_4 = undefined;
    var_5 = 0;

    switch ( var_0 )
    {
        case "meleeattack":
        case "meleecharge":
            var_6 = 0.5;
            break;
        case "flashbang":
            var_6 = 0.7;
            break;
        case "pain":
            var_6 = 0.9;
            break;
        case "pain_small":
            var_6 = 0.9;
            break;
        case "melee_death":
        case "dogdeathlongplr":
        case "dogdeathshortplr":
        case "dogdeathlong":
        case "dogdeathshort":
        case "death":
            var_5 = 1;
            var_6 = 1.0;
            break;
        default:
            var_6 = 0.3;
            break;
    }

    var_7 = undefined;

    if ( isdefined( self._id_402F ) )
    {
        var_7 = self._id_402F + "_" + var_0 + "_" + var_3;

        if ( !_func_344( var_7 ) )
            var_7 = "generic_" + var_0 + "_" + var_3;
    }
    else
        var_7 = "generic_" + var_0 + "_" + var_3;

    if ( var_5 )
        thread common_scripts\utility::_id_71A9( var_7, self gettagorigin( "j_head" ) );
    else
        thread _id_7497( var_4, var_7, var_6 );
}

_id_86AD( var_0 )
{
    self._id_0794._id_5056 = var_0;
}

_id_86AC( var_0 )
{
    if ( !anim._id_A20B )
        return;

    self._id_0794._id_5056 = var_0;
    _id_74A9();
}

_id_807B( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    thread _id_7497( var_0, var_1, var_2, var_3, var_4, var_5 );
}

_id_220A( var_0 )
{
    return;
}

isimportancelessthancurrent( var_0 )
{
    var_1 = undefined;
    var_0 = getimportancefloatsafe( var_0 );

    if ( isdefined( self._id_0794._id_292E ) )
        var_1 = self._id_0794._id_292E;
    else
        var_1 = 0;

    if ( var_0 < var_1 )
        return 1;
    else
        return 0;
}

getimportancefloatsafe( var_0 )
{
    if ( _func_031( var_0 ) )
    {
        switch ( var_0 )
        {
            case "any":
                var_0 = 0.1;
                break;
            case "pain":
                var_0 = 0.9;
                break;
            case "death":
                var_0 = 1.0;
                break;
            case "DDS_IMPORTANCE":
                var_0 = 0.5;
                break;
        }
    }

    return var_0;
}

_id_74A9()
{
    return;
}

#using_animtree("generic_human");

clearfaceanim()
{
    var_0 = _func_2C3( self._id_0794.facialanim );
    var_1 = 0.2;

    if ( var_0 == %scripted_talking )
        self _meth_813D( var_0, var_1 );

    self _meth_813D( self._id_0794.facialanim, var_1 );
    self._id_0794.facialanim = undefined;
}

_id_7497( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( self._id_0794._id_292E ) )
        self._id_0794._id_292E = 0;

    if ( !isdefined( var_3 ) )
        var_3 = "";

    if ( !anim._id_A20B )
    {
        if ( !isdefined( var_0 ) && !isdefined( var_1 ) )
        {
            if ( isdefined( var_3 ) )
            {
                wait 0;
                self._id_39A0 = "failed";
                self notify( var_3 );
            }

            {

            }
        }
        else
        {
            self endon( "death" );
            var_2 = getimportancefloatsafe( var_2 );

            if ( var_2 >= self._id_0794._id_292E )
            {
                if ( isdefined( self._id_0794.facialanim ) )
                    clearfaceanim();

                self notify( "end current face" );
                self endon( "end current face" );

                if ( isdefined( self._id_0794._id_292F ) )
                {
                    self._id_39A0 = "interrupted";
                    self notify( self._id_0794._id_292F );
                }

                self._id_0794._id_39A7 = 1;
                self._id_0794._id_39AA = 1;
                self._id_0794._id_292E = var_2;
                self._id_0794._id_292F = var_3;
                var_6 = 0;

                if ( isdefined( var_0 ) && _func_031( var_0 ) && var_0 == "auto" )
                {
                    var_0 = _func_2CB( #animtree, var_1 );

                    if ( !isdefined( var_0 ) )
                    {
                        var_0 = _id_0293::_id_455D();
                        var_6 = 1;
                    }
                    else
                    {

                    }
                }

                if ( isdefined( var_0 ) )
                {
                    _id_0293::_id_2F78();
                    self._id_0794.facialanim = var_0;
                    self _meth_8107( "animscript faceanim", var_0, 1, 0.1, 1 );

                    if ( !var_6 )
                    {
                        self._id_0794._id_39A7 = 0;
                        thread _id_A69F();
                    }
                }

                if ( isdefined( var_1 ) )
                {
                    playfacethread_soundalias( var_0, var_1, var_2, var_3 );

                    if ( isalive( self ) && _func_344( var_1 ) )
                    {
                        self._id_0794._id_39AA = 0;
                        thread _id_A69E( var_3 );
                    }
                }
                else
                {

                }

                while ( !self._id_0794._id_39A7 || !self._id_0794._id_39AA )
                    self waittill( "animscript facedone" );

                self._id_0794._id_292E = 0;
                self._id_0794._id_2930 = undefined;
                self._id_0794._id_292F = undefined;

                if ( isdefined( var_3 ) )
                {
                    self._id_39A0 = "finished";
                    self notify( var_3 );
                }

                if ( isdefined( self._id_0794.facialanim ) )
                {
                    clearfaceanim();
                    return;
                }
            }
        }
    }
    else
    {
        playfacethread_soundalias( var_0, var_1, var_2, var_3 );
        _id_7496( var_0, var_1, var_2, var_3, var_4, var_5 );
    }
}

playfacethread_soundalias( var_0, var_1, var_2, var_3 )
{
    if ( !_func_344( var_1 ) )
    {
        wait 0;
        self notify( var_3 );
    }

    _id_0363::_id_8D51( self, 1, var_1, append_facesound_notify_prefix( var_3 ) );
}

_id_7496( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    _id_52A0();

    if ( !isdefined( var_0 ) && !isdefined( var_1 ) )
    {
        if ( isdefined( var_3 ) )
        {
            wait 0;
            self._id_39A0 = "failed";
            self notify( var_3 );
        }

        {

        }
    }
    else
    {
        self endon( "death" );
        var_2 = getimportancefloatsafe( var_2 );

        if ( var_2 <= self._id_0794._id_292E && ( isdefined( var_4 ) && var_4 == "wait" ) )
        {
            var_6 = self._id_39A2.size;
            var_7 = self._id_399F + 1;
            self._id_39A2[var_6]["facialanim"] = var_0;
            self._id_39A2[var_6]["soundAlias"] = var_1;
            self._id_39A2[var_6]["importance"] = var_2;
            self._id_39A2[var_6]["notifyString"] = var_3;
            self._id_39A2[var_6]["waitOrNot"] = var_4;
            self._id_39A2[var_6]["timeToWait"] = var_5;
            self._id_39A2[var_6]["notifyNum"] = var_7;
            thread _id_7494( "animscript face stop waiting " + self._id_39A2[var_6]["notifyNum"], "Face done waiting", "Face done waiting" );

            if ( isdefined( var_5 ) )
                thread _id_7495( var_5, "Face done waiting", "Face done waiting" );

            self waittill( "Face done waiting" );
            var_6 = undefined;

            for ( var_8 = 0; var_8 < self._id_39A2.size; var_8++ )
            {
                if ( self._id_39A2[var_8]["notifyNum"] == var_7 )
                {
                    var_6 = var_8;
                    break;
                }
            }

            if ( self._id_0794._id_39A1 == "notify" )
                _id_7497( self._id_39A2[var_6]["facialanim"], self._id_39A2[var_6]["soundAlias"], self._id_39A2[var_6]["importance"], self._id_39A2[var_6]["notifyString"] );
            else if ( isdefined( var_3 ) )
            {
                self._id_39A0 = "failed";
                self notify( var_3 );
            }

            for ( var_8 = var_6 + 1; var_8 < self._id_39A2.size; var_8++ )
            {
                self._id_39A2[var_8 - 1]["facialanim"] = self._id_39A2[var_8]["facialanim"];
                self._id_39A2[var_8 - 1]["soundAlias"] = self._id_39A2[var_8]["soundAlias"];
                self._id_39A2[var_8 - 1]["importance"] = self._id_39A2[var_8]["importance"];
                self._id_39A2[var_8 - 1]["notifyString"] = self._id_39A2[var_8]["notifyString"];
                self._id_39A2[var_8 - 1]["waitOrNot"] = self._id_39A2[var_8]["waitOrNot"];
                self._id_39A2[var_8 - 1]["timeToWait"] = self._id_39A2[var_8]["timeToWait"];
                self._id_39A2[var_8 - 1]["notifyNum"] = self._id_39A2[var_8]["notifyNum"];
            }

            self._id_39A2[self._id_39A2.size - 1] = undefined;
        }
        else
        {
            if ( var_2 >= self._id_0794._id_292E )
            {
                self notify( "end current face" );
                self endon( "end current face" );

                if ( isdefined( var_3 ) )
                {
                    if ( isdefined( self._id_0794._id_292F ) )
                    {
                        self._id_39A0 = "interrupted";
                        self notify( self._id_0794._id_292F );
                    }
                }

                self._id_0794._id_292E = var_2;
                self._id_0794._id_2930 = var_1;
                self._id_0794._id_292F = var_3;
                self._id_0794._id_39A7 = 1;
                self._id_0794._id_39AA = 1;
                var_9 = 0;

                if ( isdefined( var_0 ) && var_0 == "auto" )
                {
                    var_0 = _func_2CB( #animtree, var_1 );

                    if ( !isdefined( var_0 ) )
                    {
                        var_0 = _id_0293::_id_455D();
                        var_9 = 1;
                    }
                    else
                    {

                    }
                }

                if ( isdefined( var_0 ) )
                {
                    _id_0293::_id_2F78();
                    self _meth_8107( "animscript faceanim", var_0, 1, 0.1, 1 );

                    if ( !var_9 )
                    {
                        self._id_0794._id_39A7 = 0;
                        thread _id_A69F();
                    }
                }
                else
                    _id_0293::_id_2F78( 0 );

                if ( isdefined( var_1 ) )
                {
                    self._id_0794._id_39AA = 0;
                    thread _id_A69E( "" );
                }

                while ( !self._id_0794._id_39A7 || !self._id_0794._id_39AA )
                    self waittill( "animscript facedone" );

                if ( var_9 )
                    self _meth_813D( var_0, 0.1 );

                self._id_0794._id_292E = 0;
                self._id_0794._id_2930 = undefined;
                self._id_0794._id_292F = undefined;

                if ( isdefined( var_3 ) )
                {
                    self._id_39A0 = "finished";
                    self notify( var_3 );
                }

                if ( isdefined( self._id_39A2 ) && self._id_39A2.size > 0 )
                {
                    var_10 = 0;
                    var_11 = 1;

                    for ( var_8 = 0; var_8 < self._id_39A2.size; var_8++ )
                    {
                        if ( self._id_39A2[var_8]["importance"] > var_10 )
                        {
                            var_10 = self._id_39A2[var_8]["importance"];
                            var_11 = var_8;
                        }
                    }

                    self notify( "animscript face stop waiting " + self._id_39A2[var_11]["notifyNum"] );
                    return;
                }

                if ( _func_0C1( self ) )
                {
                    _id_74A9();
                    return;
                }

                return;
                return;
            }

            if ( isdefined( var_3 ) )
            {
                self._id_39A0 = "failed";
                self notify( var_3 );
            }
        }
    }
}

isplayingfacesound()
{
    if ( !isdefined( self._id_0794 ) || !isdefined( self._id_0794._id_39A7 ) )
        return 0;

    return !self._id_0794._id_39AA;
}

_id_A69F()
{
    self endon( "death" );
    self endon( "end current face" );
    animscripts\shared::_id_3222( "animscript faceanim" );
    self._id_0794._id_39A7 = 1;
    self notify( "animscript facedone" );
    _id_0293::_id_2F78( 1 );
}

append_facesound_notify_prefix( var_0 )
{
    return "animscript facesound" + var_0;
}

_id_A69E( var_0 )
{
    self endon( "death" );
    self endon( "end current face" );
    self waittill( append_facesound_notify_prefix( var_0 ) );
    self notify( var_0 );
    self notify( "animscript facedone" );
    self._id_0794._id_39AA = 1;
}

_id_7494( var_0, var_1, var_2 )
{
    self endon( "death" );
    self endon( var_2 );
    self waittill( var_0 );
    self._id_0794._id_39A1 = "notify";
    self notify( var_1 );
}

_id_7495( var_0, var_1, var_2 )
{
    self endon( "death" );
    self endon( var_2 );
    wait( var_0 );
    self._id_0794._id_39A1 = "time";
    self notify( var_1 );
}

_id_5314()
{
    anim._id_688E = 8;
    anim._id_688A = 8;
    _id_52B7();
}

_id_52B7()
{
    anim._id_39A3 = [];
    anim._id_39A3["pain"] = [ %facial_pain_1, %facial_pain_2, %facial_pain_3, %facial_pain_4 ];
    anim._id_39A3["aim"] = [ %facial_aim_1, %facial_aim_2 ];
    anim._id_39A3["run"] = [ %facial_run_1, %facial_run_2 ];
    anim._id_39A3["corner_stand_L"] = [ %facial_corner_stand_l_1, %facial_corner_stand_l_2 ];
    anim._id_39A3["corner_stand_R"] = [ %facial_corner_stand_r_1, %facial_corner_stand_r_2 ];
    anim._id_39A3["death"] = [ %facial_death_1, %facial_death_2, %facial_death_3, %facial_death_4 ];
    anim._id_39A3["idle"] = [ %facial_idle_1, %facial_idle_2, %facial_idle_3 ];
    anim._id_39A3["pain_blend"] = [ %facial_pain_blend_1, %facial_pain_blend_2, %facial_pain_blend_3, %facial_pain_blend_4 ];
    anim._id_39A3["aim_blend"] = [ %facial_aim_blend_1, %facial_aim_blend_2 ];
    anim._id_39A3["run_blend"] = [ %facial_run_blend_1, %facial_run_blend_2 ];
    anim._id_39A3["corner_stand_L_blend"] = [ %facial_corner_stand_l_blend_1, %facial_corner_stand_l_blend_2 ];
    anim._id_39A3["corner_stand_R_blend"] = [ %facial_corner_stand_r_blend_1, %facial_corner_stand_r_blend_2 ];
    anim._id_39A3["death_blend"] = [ %facial_death_blend_1, %facial_death_blend_2, %facial_death_blend_3, %facial_death_blend_4 ];
    anim._id_39A3["idle_blend"] = [ %facial_idle_blend_1, %facial_idle_blend_2, %facial_idle_blend_3 ];
}

_id_0EBF( var_0 )
{
    return _func_066( var_0, "facial_override" );
}

_id_7498( var_0, var_1, var_2 )
{
    if ( !isdefined( self._id_39A8 ) )
        thread _id_39A6();

    if ( isdefined( self._id_167B ) && self._id_167B )
    {
        self _meth_813D( %head, 0.2 );
        self _meth_813D( %s2_head_add, 0.2 );
        return;
    }

    if ( isdefined( var_0 ) && _id_0EBF( var_0 ) )
    {
        self _meth_813D( %head, 0.2 );
        self _meth_813D( %s2_head_add, 0.2 );
        return;
    }

    if ( isdefined( self.headmodel ) && _func_38C( self.headmodel ) )
        var_1 = var_1 + "_blend";

    if ( !isdefined( anim._id_39A3[var_1] ) )
        return;

    if ( isdefined( var_2 ) && var_2 >= 0 && var_2 < anim._id_39A3[var_1].size )
        var_3 = var_2;
    else
        var_3 = randomint( anim._id_39A3[var_1].size );

    var_4 = anim._id_39A3[var_1][var_3];
    self _meth_813E( var_4 );

    if ( var_1 == "death" )
        thread _id_367A();

    return var_3;
}

_id_367A()
{
    wait 1.0;

    if ( isdefined( self ) )
    {
        self _meth_813D( %head, 0.2 );
        self _meth_813D( %s2_head_add, 0.2 );
    }
}

_id_4188()
{
    if ( self _meth_8445( "jnt_eyelid_TL" ) == -1 || self _meth_8445( "tag_eye" ) == -1 )
        return;

    if ( self _meth_8445( "jnt_eyelid_TR" ) == -1 )
        return;

    var_0 = self _meth_8181( "tag_eye" );
    var_1 = self _meth_8181( "jnt_eyelid_TR" );
    var_2 = self _meth_8181( "jnt_eyelid_TL" );
    var_3 = _func_0DD( _func_0AE( var_0[0] - var_1[0] ) );
    var_4 = _func_0DD( _func_0AE( var_0[0] - var_2[0] ) );

    if ( !isdefined( self._id_76BD ) )
        self._id_76BD = var_3;

    if ( !isdefined( self._id_76BE ) )
        self._id_76BE = var_4;

    if ( !isdefined( self._id_3994 ) )
        self._id_3994 = 0;

    if ( _func_0DD( var_3 - self._id_76BD ) > 5 || _func_0DD( var_4 - self._id_76BE ) > 5 )
    {
        self._id_76BD = var_3;
        self._id_76BE = var_4;
    }
    else
        self._id_3994++;

    if ( isdefined( self._id_3994 ) && self._id_3994 > 4 && isdefined( self._id_015D ) && self._id_015D != "scripted" )
    {
        var_5 = _id_7498( undefined, "idle", undefined );

        if ( isdefined( var_5 ) )
            wait( _func_065( anim._id_39A3["idle"][var_5] ) );

        self._id_3994 = 0;
    }
}

_id_39A6()
{
    self endon( "death" );
    self endon( "killanimscript" );
    self._id_39A8 = 1;

    for (;;)
    {
        _id_4188();
        wait 0.35;
    }
}
