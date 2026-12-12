package com.mimikko.servant.function.debug;

import com.mimikko.servant.models.ActionCategory;
import io.reactivex.functions.Function;

/* compiled from: lambda */
/* renamed from: com.mimikko.servant.function.debug.-$$Lambda$IyS_Pd5lSGbduv2pRQVb-3Hc4Jw, reason: invalid class name */
/* loaded from: classes.dex */
public final /* synthetic */ class $$Lambda$IyS_Pd5lSGbduv2pRQVb3Hc4Jw implements Function {
    public static final /* synthetic */ $$Lambda$IyS_Pd5lSGbduv2pRQVb3Hc4Jw INSTANCE = new $$Lambda$IyS_Pd5lSGbduv2pRQVb3Hc4Jw();

    private /* synthetic */ $$Lambda$IyS_Pd5lSGbduv2pRQVb3Hc4Jw() {
    }

    @Override // io.reactivex.functions.Function
    public final Object apply(Object obj) {
        return ((ActionCategory) obj).getMachineName();
    }
}
