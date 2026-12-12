package com.mimikko.servant.utils;

import android.content.Context;
import android.text.TextUtils;
import com.mimikko.servant.b;
import com.mimikko.servant.models.ActionCategory;
import io.requery.r;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* compiled from: ActionCategoryUtils.java */
/* loaded from: classes2.dex */
public class a {
    private static final Map<String, ActionCategory> djS = new HashMap();
    private static boolean abV = true;

    private static void ayH() {
        Context context = g.getContext();
        if (!abV || context == null) {
            return;
        }
        abV = false;
        synchronized (djS) {
            List<ActionCategory> b = com.mimikko.common.utils.g.b(context, b.m.action_categories_encrypt, ActionCategory.class, true);
            if (b == null) {
                throw new RuntimeException("can not parse action_categories_encrypt");
            }
            for (ActionCategory actionCategory : b) {
                djS.put(actionCategory.getMachineName(), actionCategory);
            }
        }
    }

    public static List<ActionCategory> ayI() {
        ayH();
        ArrayList arrayList = new ArrayList(djS.values());
        Collections.sort(arrayList, new Comparator() { // from class: com.mimikko.servant.utils.-$$Lambda$a$b3XVAoWeerDFMgqIX4oEE_BVu-0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                int a;
                a = a.a((ActionCategory) obj, (ActionCategory) obj2);
                return a;
            }
        });
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ int a(ActionCategory actionCategory, ActionCategory actionCategory2) {
        return actionCategory.getMachineName().compareTo(actionCategory2.getMachineName());
    }

    @r
    public static ActionCategory jO(String str) {
        ayH();
        return djS.get(str);
    }

    @r
    public static ActionCategory jP(String str) {
        ayH();
        synchronized (djS) {
            for (Map.Entry<String, ActionCategory> entry : djS.entrySet()) {
                if (TextUtils.equals(entry.getValue().getId(), str)) {
                    return entry.getValue();
                }
            }
            return null;
        }
    }

    public static String jQ(String str) {
        ActionCategory jP = jP(str);
        return jP != null ? jP.getMachineName() : "";
    }
}
