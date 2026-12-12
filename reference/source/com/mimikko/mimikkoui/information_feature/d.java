package com.mimikko.mimikkoui.information_feature;

import android.content.Context;
import android.text.TextUtils;
import com.google.gson.e;
import com.mimikko.common.bean.ShareInfo;
import com.mimikko.mimikkoui.information_feature.beans.RemoteShareInfo;
import def.ath;
import def.atr;
import def.bgl;
import def.bzs;
import def.cka;
import def.ckb;
import kotlin.s;

/* compiled from: Util.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0016\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\bJ\u0010\u0010\t\u001a\u00020\u00042\u0006\u0010\n\u001a\u00020\u0004H\u0002J\u0016\u0010\u000b\u001a\u00020\u00042\u0006\u0010\f\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\bJ\u0012\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u000f\u001a\u00020\u0004H\u0002J\u0018\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u000f\u001a\u00020\u00042\b\u0010\u0012\u001a\u0004\u0018\u00010\u0013J&\u0010\u0014\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0015\u001a\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u00042\u0006\u0010\u0017\u001a\u00020\u0004J\"\u0010\u0018\u001a\u00020\u00112\u0006\u0010\u0015\u001a\u00020\u00042\u0006\u0010\u0019\u001a\u00020\u000e2\b\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0002J\u0016\u0010\u001a\u001a\u00020\u00112\u0006\u0010\u001b\u001a\u00020\u00042\u0006\u0010\u0012\u001a\u00020\u0013J\u0016\u0010\u001c\u001a\u00020\u00112\u0006\u0010\u000f\u001a\u00020\u00042\u0006\u0010\u0012\u001a\u00020\u0013R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u001d"}, aMD = {"Lcom/mimikko/mimikkoui/information_feature/Util;", "", "()V", "TAG", "", "buildAmwayDetailUrl", "amwayId", "shared", "", "buildGamesDetailUrl", "id", "buildNewsDetailUrl", "newsId", "fromShareInfoJson", "Lcom/mimikko/mimikkoui/information_feature/beans/RemoteShareInfo;", "jsonShareInfo", "shareAmwayDetail", "", com.umeng.analytics.pro.b.M, "Landroid/content/Context;", "shareDailyShareDetail", "url", "title", "coverImage", "shareDetailPage", "remoteShareInfo", "shareGamesDetail", "shareInfo", "shareNewsDetail", "information_feature_release"}, k = 1)
/* loaded from: classes2.dex */
public final class d {

    @cka
    public static final String TAG = "InformationUtils";
    public static final d chQ = new d();

    private d() {
    }

    private final RemoteShareInfo ge(String str) {
        try {
            return (RemoteShareInfo) new e().e(str, RemoteShareInfo.class);
        } catch (Exception e) {
            bgl.d(TAG, "fromShareInfoJson failure,  jsonShareInfo=" + str + ' ' + e);
            return null;
        }
    }

    @cka
    public final String i(@cka String str, boolean z) {
        bzs.j(str, "amwayId");
        return ath.bJq + "?dayRecommendId=" + str + "&isShare=" + z;
    }

    public final void c(@cka String str, @ckb Context context) {
        bzs.j(str, "jsonShareInfo");
        RemoteShareInfo ge = ge(str);
        if (ge == null || TextUtils.isEmpty(ge.getId())) {
            bgl.d(TAG, "shareAmwayDetail jsonShareInfo is null");
            return;
        }
        String id = ge.getId();
        if (id == null) {
            bzs.aPe();
        }
        a(i(id, true), ge, context);
    }

    @cka
    public final String j(@cka String str, boolean z) {
        bzs.j(str, "newsId");
        return ath.bJr + "?newsId=" + str + "&isShare=" + z;
    }

    public final void d(@cka String str, @cka Context context) {
        bzs.j(str, "jsonShareInfo");
        bzs.j(context, com.umeng.analytics.pro.b.M);
        RemoteShareInfo ge = ge(str);
        if (ge == null || TextUtils.isEmpty(ge.getId())) {
            bgl.e(TAG, "shareNewsDetail share failure remoteShareInfo is " + ge);
            return;
        }
        String id = ge.getId();
        if (id == null) {
            bzs.aPe();
        }
        a(j(id, true), ge, context);
    }

    private final void a(String str, RemoteShareInfo remoteShareInfo, Context context) {
        ShareInfo shareInfo = new ShareInfo();
        shareInfo.setTitle(remoteShareInfo.getTitle());
        shareInfo.setDescription(remoteShareInfo.getDescription());
        shareInfo.ev(remoteShareInfo.getPictureUrl());
        shareInfo.ew(str);
        bgl.d(TAG, "shareDetailPage:" + shareInfo);
        atr.XL().eA("/share/main").c("shareInfo", shareInfo).cn(context);
    }

    private final String gf(String str) {
        return ath.bJt + "game/" + str;
    }

    public final void e(@cka String str, @cka Context context) {
        bzs.j(str, "shareInfo");
        bzs.j(context, com.umeng.analytics.pro.b.M);
        RemoteShareInfo ge = ge(str);
        if (ge == null || TextUtils.isEmpty(ge.getId())) {
            bgl.e(TAG, "shareGamesDetail share failure remoteShareInfo is " + ge);
            return;
        }
        String id = ge.getId();
        if (id == null) {
            bzs.aPe();
        }
        a(gf(id), ge, context);
    }

    public final void c(@cka Context context, @cka String str, @cka String str2, @cka String str3) {
        bzs.j(context, com.umeng.analytics.pro.b.M);
        bzs.j(str, "url");
        bzs.j(str2, "title");
        bzs.j(str3, "coverImage");
        ShareInfo shareInfo = new ShareInfo();
        shareInfo.setDescription("   ");
        shareInfo.ew(str);
        shareInfo.ev(str3);
        shareInfo.setTitle(str2);
        atr.XL().eA("/share/main").c("shareInfo", shareInfo).cn(context);
    }
}
