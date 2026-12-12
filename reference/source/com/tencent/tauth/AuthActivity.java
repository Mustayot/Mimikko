package com.tencent.tauth;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import com.tencent.connect.common.AssistActivity;
import com.umeng.qq.tencent.IUiListener;
import com.umeng.qq.tencent.JsonUtil;
import com.umeng.qq.tencent.UIListenerManager;
import com.umeng.qq.tencent.Wifig;
import com.umeng.socialize.utils.DeviceConfig;
import def.bkm;

/* loaded from: classes2.dex */
public class AuthActivity extends Activity {
    public static final String ACTION_KEY = "action";
    public static final String ACTION_SHARE_PRIZE = "sharePrize";
    private static int a;

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (getIntent() == null) {
            finish();
            return;
        }
        Uri uri = null;
        try {
            uri = getIntent().getData();
        } catch (Exception unused) {
        }
        a(uri);
    }

    private void a(Uri uri) {
        String str;
        if (uri != null && uri.toString() != null && !uri.toString().equals("")) {
            String uri2 = uri.toString();
            Bundle a2 = JsonUtil.a(uri2.substring(uri2.indexOf(bkm.dbu) + 1));
            if (a2 == null) {
                finish();
                return;
            }
            String string = a2.getString("action");
            if (string == null) {
                finish();
                return;
            }
            if (!string.equals("shareToQQ") && !string.equals("shareToQzone") && !string.equals("sendToMyComputer") && !string.equals("shareToTroopBar")) {
                if (string.equals("addToQQFavorites")) {
                    Intent intent = getIntent();
                    intent.putExtras(a2);
                    intent.putExtra("key_action", "action_share");
                    IUiListener listnerWithAction = UIListenerManager.getInstance().getListnerWithAction(string);
                    if (listnerWithAction != null) {
                        UIListenerManager.getInstance().handleDataToListener(intent, listnerWithAction);
                    }
                    finish();
                    return;
                }
                if (string.equals(ACTION_SHARE_PRIZE)) {
                    Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage(getPackageName());
                    try {
                        str = JsonUtil.d(a2.getString("response")).getString("activityid");
                    } catch (Exception unused) {
                        str = "";
                    }
                    if (!TextUtils.isEmpty(str)) {
                        launchIntentForPackage.putExtra(ACTION_SHARE_PRIZE, true);
                        Bundle bundle = new Bundle();
                        bundle.putString("activityid", str);
                        launchIntentForPackage.putExtras(bundle);
                    }
                    startActivity(launchIntentForPackage);
                    finish();
                    return;
                }
                finish();
                return;
            }
            if (string.equals("shareToQzone") && DeviceConfig.getAppVersion("com.tencent.mobileqq", this) != null && Wifig.c(this, "5.2.0") < 0) {
                a++;
                if (a == 2) {
                    a = 0;
                    finish();
                    return;
                }
            }
            Intent intent2 = new Intent(this, (Class<?>) AssistActivity.class);
            intent2.putExtras(a2);
            intent2.setFlags(603979776);
            startActivity(intent2);
            finish();
            return;
        }
        finish();
    }
}
