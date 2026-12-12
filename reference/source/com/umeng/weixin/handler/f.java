package com.umeng.weixin.handler;

import com.umeng.socialize.bean.SHARE_MEDIA;

/* loaded from: classes2.dex */
/* synthetic */ class f {
    static final /* synthetic */ int[] a = new int[SHARE_MEDIA.values().length];

    static {
        try {
            a[SHARE_MEDIA.WEIXIN.ordinal()] = 1;
        } catch (NoSuchFieldError unused) {
        }
        try {
            a[SHARE_MEDIA.WEIXIN_CIRCLE.ordinal()] = 2;
        } catch (NoSuchFieldError unused2) {
        }
        try {
            a[SHARE_MEDIA.WEIXIN_FAVORITE.ordinal()] = 3;
        } catch (NoSuchFieldError unused3) {
        }
    }
}
