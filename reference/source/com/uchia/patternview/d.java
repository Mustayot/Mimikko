package com.uchia.patternview;

import com.uchia.patternview.rules.enums.PatternType;
import kotlin.s;

@s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, k = 3)
/* loaded from: classes2.dex */
public final /* synthetic */ class d {
    public static final /* synthetic */ int[] dBf = new int[PatternType.values().length];

    static {
        dBf[PatternType.Gesture.ordinal()] = 1;
        dBf[PatternType.Number.ordinal()] = 2;
    }
}
