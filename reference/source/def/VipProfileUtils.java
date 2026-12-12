/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmc
 * 原始类名 : VipProfileUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.TypedArray;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import com.mimikko.user.b;
import com.mimikko.user.beans.VipPrivilegeItem;
import com.mimikko.user.beans.VipRuleBean;
import com.mimikko.user.beans.VipViewProfile;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* compiled from: VipProfileUtils.java */
/* loaded from: classes3.dex */
public class VipProfileUtils {
    public static List<VipViewProfile> dvN;
    public static List<VipPrivilegeItem> dvO;

    public static List<VipViewProfile> hp(@NonNull Context context) {
        if (dvN == null) {
            ArrayList arrayList = new ArrayList();
            TypedArray obtainTypedArray = context.getResources().obtainTypedArray(b.c.vip_view_profiles);
            int length = obtainTypedArray.length();
            for (int i = 0; i < length; i += 9) {
                arrayList.add(new VipViewProfile(obtainTypedArray.getInteger(i, 0), obtainTypedArray.getColor(i + 1, 0), obtainTypedArray.getColor(i + 2, 0), obtainTypedArray.getColor(i + 3, 0), obtainTypedArray.getResourceId(i + 4, 0), obtainTypedArray.getColor(i + 5, 0), obtainTypedArray.getColor(i + 6, 0), obtainTypedArray.getColor(i + 7, 0), obtainTypedArray.getBoolean(i + 8, true)));
            }
            obtainTypedArray.recycle();
            dvN = Collections.unmodifiableList(arrayList);
        }
        return dvN;
    }

    public static VipViewProfile T(@NonNull Context context, int i) {
        List<VipViewProfile> hp = hp(context);
        for (VipViewProfile vipViewProfile : hp) {
            if (vipViewProfile.level == i) {
                return vipViewProfile;
            }
        }
        return hp.get(0);
    }

    public static List<VipPrivilegeItem> hq(@NonNull Context context) {
        List b;
        if (dvO == null) {
            String string = bjv.getPrefs(context).getString(bju.cZj, null);
            if (TextUtils.isEmpty(string) || (b = com.mimikko.common.utils.g.k(string, VipPrivilegeItem.class)) == null) {
                b = com.mimikko.common.utils.g.b(context, b.p.default_vip_privilege, VipPrivilegeItem.class);
            }
            dvO = Collections.unmodifiableList(b);
        }
        return dvO;
    }

    private static VipRuleBean aDd() {
        VipRuleBean vipRuleBean = new VipRuleBean();
        vipRuleBean.level = 0;
        vipRuleBean.energys = 100;
        vipRuleBean.hourEnergys = 2;
        vipRuleBean.exp = 50;
        vipRuleBean.repairSigns = 0;
        vipRuleBean.coin = 2;
        return vipRuleBean;
    }

    public static List<VipPrivilegeItem> bH(@Nullable List<VipRuleBean> list) {
        ArrayList arrayList = new ArrayList();
        if (list == null || list.isEmpty()) {
            return arrayList;
        }
        VipRuleBean vipRuleBean = list.get(0);
        if (vipRuleBean.level > 0) {
            vipRuleBean = aDd();
        }
        arrayList.add(new VipPrivilegeItem());
        for (int i = 1; i < list.size(); i++) {
            VipRuleBean vipRuleBean2 = list.get(i);
            VipPrivilegeItem vipPrivilegeItem = new VipPrivilegeItem();
            vipPrivilegeItem.level = vipRuleBean2.level;
            vipPrivilegeItem.remarkDays = (vipRuleBean2.upRules == null || vipRuleBean2.upRules.isEmpty()) ? 0 : vipRuleBean2.upRules.get(0).maxProcess;
            vipPrivilegeItem.maxEnergy = vipRuleBean2.energys - vipRuleBean.energys;
            vipPrivilegeItem.hourEnergy = vipRuleBean2.hourEnergys - vipRuleBean.hourEnergys;
            vipPrivilegeItem.extraExp = vipRuleBean2.exp - vipRuleBean.exp;
            vipPrivilegeItem.resignCardCount = vipRuleBean2.repairSigns - vipRuleBean.repairSigns;
            vipPrivilegeItem.extraCoins = vipRuleBean2.coin - vipRuleBean.coin;
            vipPrivilegeItem.coinPercent = (vipPrivilegeItem.extraCoins * 100) / vipRuleBean.coin;
            vipPrivilegeItem.lovePercent = (vipPrivilegeItem.hourEnergy * 100) / vipRuleBean.hourEnergys;
            vipPrivilegeItem.expPercent = (vipPrivilegeItem.extraExp * 100) / vipRuleBean.exp;
            arrayList.add(vipPrivilegeItem);
        }
        return arrayList;
    }

    public static boolean i(@NonNull Context context, @NonNull List<VipRuleBean> list) {
        List<VipPrivilegeItem> bH = bH(list);
        if (bH.isEmpty() || hq(context).equals(bH)) {
            return false;
        }
        dvO = Collections.unmodifiableList(bH);
        bjv.getPrefs(context).edit().putString(bju.cZj, com.mimikko.common.utils.g.W(bH)).apply();
        return true;
    }

    public static VipPrivilegeItem U(@NonNull Context context, int i) {
        List<VipPrivilegeItem> hq = hq(context);
        for (VipPrivilegeItem vipPrivilegeItem : hq) {
            if (vipPrivilegeItem.level == i) {
                return vipPrivilegeItem;
            }
        }
        return hq.get(0);
    }

    public static VipPrivilegeItem hr(@NonNull Context context) {
        return hq(context).get(r1.size() - 1);
    }
}
