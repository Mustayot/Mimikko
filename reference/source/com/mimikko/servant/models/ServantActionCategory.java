package com.mimikko.servant.models;

import io.requery.m;

@Deprecated
/* loaded from: classes2.dex */
public interface ServantActionCategory {
    @m
    String getId();

    String getMachineName();

    String getName();

    int getPriority();
}
