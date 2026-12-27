// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    self setmodel( "mp_body_cloak_test" );
    self attach( "mp_head_cloak_test", "", 1 );
    self.headmodel = "mp_head_cloak_test";
    self _meth_8348( "mp_viewhands_cloak_test" );
    self._id_A600 = "american";
    self _meth_83E1( "vestlight" );
}

precache()
{
    precachemodel( "mp_body_cloak_test" );
    precachemodel( "mp_head_cloak_test" );
    precachemodel( "mp_viewhands_cloak_test" );
}
