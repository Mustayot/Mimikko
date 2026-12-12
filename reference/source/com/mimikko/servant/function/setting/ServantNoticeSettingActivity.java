package com.mimikko.servant.function.setting;

import android.os.Bundle;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import android.view.View;
import com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity;
import com.mimikko.servant.b;
import com.mimikko.servant.utils.f;
import def.bis;
import def.bit;
import def.biw;
import def.ff;
import java.util.ArrayList;

@ff(path = "/servant/setting/random_notice")
/* loaded from: classes2.dex */
public class ServantNoticeSettingActivity extends BaseSkinActivity {
    private static final String TAG = "ServantNoticeSettingAct";

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseActivity
    protected int getLayoutId() {
        return b.l.activity_servant_notice_setting;
    }

    @Override // com.mimikko.mimikkoui.ui_toolkit_library.view.base.activities.BaseSkinActivity
    protected void o(Bundle bundle) {
        eP(true);
        super.o(bundle);
        if (bundle == null) {
            getSupportFragmentManager().beginTransaction().add(b.i.fl_container, new b()).commit();
        }
        super.o(bundle);
    }

    public static class b extends bis {
        f dhL = f.ayX();

        @Override // def.bis
        protected void afc() {
        }

        @Override // def.bis
        protected void abU() {
            boolean azj = this.dhL.azj();
            b(bit.a(getString(b.n.text_notice_random_switch), azj, true, (Object) null));
            b(bit.auS());
            ArrayList<a> arrayList = new ArrayList();
            arrayList.add(new a(b.n.text_notice_random_identity_switch, 1));
            arrayList.add(new a(b.n.text_notice_random_official_switch, 2));
            arrayList.add(new a(b.n.text_notice_random_cute_switch, 8));
            arrayList.add(new a(b.n.text_notice_random_birthday_switch, 16));
            arrayList.add(new a(b.n.text_notice_random_daily_switch, 32));
            for (a aVar : arrayList) {
                b(bit.a(getString(aVar.bVH), this.dhL.oO(aVar.flag), azj, aVar));
            }
        }

        @Override // def.bis
        public boolean a(@NonNull View view, @NonNull bit bitVar, int i) {
            if (TextUtils.equals(bitVar.title, getString(b.n.text_notice_random_switch))) {
                biw biwVar = (biw) bitVar;
                boolean z = !biwVar.checked;
                biwVar.j(view, z);
                this.dhL.fj(z);
                for (bit bitVar2 : auR()) {
                    if (bitVar2.auT() instanceof a) {
                        bitVar2.setEnable(z);
                        a(bitVar2);
                    }
                }
            } else if (bitVar.auT() instanceof a) {
                a aVar = (a) bitVar.auT();
                biw biwVar2 = (biw) bitVar;
                biwVar2.j(view, true ^ biwVar2.checked);
                this.dhL.u(aVar.flag, biwVar2.checked);
            }
            return super.a(view, bitVar, i);
        }
    }

    static class a {
        public int bVH;
        public int flag;

        public a(int i, int i2) {
            this.bVH = i;
            this.flag = i2;
        }
    }
}
