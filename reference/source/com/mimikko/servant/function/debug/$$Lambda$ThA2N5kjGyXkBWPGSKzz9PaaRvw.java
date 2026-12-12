package com.mimikko.servant.function.debug;

import io.reactivex.functions.Function;
import java.io.File;

/* compiled from: lambda */
/* renamed from: com.mimikko.servant.function.debug.-$$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw, reason: invalid class name */
/* loaded from: classes.dex */
public final /* synthetic */ class $$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw implements Function {
    public static final /* synthetic */ $$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw INSTANCE = new $$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw();

    private /* synthetic */ $$Lambda$ThA2N5kjGyXkBWPGSKzz9PaaRvw() {
    }

    @Override // io.reactivex.functions.Function
    public final Object apply(Object obj) {
        return ((File) obj).getName();
    }
}
