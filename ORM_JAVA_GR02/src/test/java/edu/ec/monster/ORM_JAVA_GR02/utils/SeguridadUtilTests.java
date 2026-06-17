package edu.ec.monster.ORM_JAVA_GR02.utils;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;

class SeguridadUtilTests {

    @Test
    void passwordFuerteDebeCumplirEstandar() {
        assertTrue(SeguridadUtil.esPasswordFuerte("Monster1!"));
    }

    @Test
    void passwordFuerteDebeRechazarValoresDebiles() {
        assertFalse(SeguridadUtil.esPasswordFuerte(null));
        assertFalse(SeguridadUtil.esPasswordFuerte("Mon1!"));
        assertFalse(SeguridadUtil.esPasswordFuerte("monster1!"));
        assertFalse(SeguridadUtil.esPasswordFuerte("MONSTER1!"));
        assertFalse(SeguridadUtil.esPasswordFuerte("Monster!!"));
        assertFalse(SeguridadUtil.esPasswordFuerte("Monster12"));
    }
}
