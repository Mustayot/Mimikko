package com.mimikko.user;

import android.content.Context;
import com.mimikko.common.AppBaseLife;
import com.mimikko.mimikkoui.task.e;
import com.mimikko.user.function.main.UserCenterActivity;
import def.atr;

/* loaded from: classes2.dex */
public class UserAppLife extends AppBaseLife {
    @Override // com.mimikko.common.AppBaseLife, com.mimikko.mimikkoui.toolkit.applife.AppLife, com.mimikko.mimikkoui.toolkit.applife.a
    public void onCreate() {
        super.onCreate();
        com.mimikko.mimikkoui.task.b.asG().a(new e() { // from class: com.mimikko.user.-$$Lambda$UserAppLife$YonJ4O4-8GA-TMGH9rcLVwzaGh8
            @Override // com.mimikko.mimikkoui.task.e
            public final void goTaskCenter(Context context) {
                UserAppLife.dx(context);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void dx(Context context) {
        atr.XL().eA("/user/center").Q("which_tab", UserCenterActivity.dqV).cn(context);
    }
}
