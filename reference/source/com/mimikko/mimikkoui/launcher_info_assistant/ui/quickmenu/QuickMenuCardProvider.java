package com.mimikko.mimikkoui.launcher_info_assistant.ui.quickmenu;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.support.annotation.DrawableRes;
import android.support.annotation.NonNull;
import android.support.annotation.StringRes;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.quickmenu.QuickMenuCardProvider;
import com.mimikko.mimikkoui.launcher_info_assistent.providers.BaseServiceCardProvider;
import com.mimikko.mimikkoui.launcher_info_assistent.providers.c;
import def.ath;
import def.atr;
import def.bak;
import def.bgl;
import def.bgo;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class QuickMenuCardProvider extends BaseServiceCardProvider {
    private static final String TAG = "QuickMenuCardProvider";
    public static final int cwr = 0;
    public static final int cws = 1;
    public static final int cwt = 2;
    public static final int cwu = 3;
    public static final int cwv = 4;
    private List<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> chM;

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.BaseServiceCardProvider, com.mimikko.mimikkoui.launcher_info_assistent.providers.IServiceCardProvider
    public boolean a(com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar) {
        return false;
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.IServiceCardProvider
    public int getSpanCount() {
        return 2;
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.IServiceCardProvider
    public int getType() {
        return 2;
    }

    private com.mimikko.mimikkoui.launcher_info_assistent.providers.b a(@NonNull Context context, int i, @DrawableRes int i2, @StringRes int i3, @StringRes int i4, String str, boolean z) {
        String string = context.getString(i3);
        return new a(getType(), i, i2, string, context.getString(bak.o.service_card_quick_menu_title) + " - " + string, context.getString(i4), str, z);
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.IServiceCardProvider
    public List<com.mimikko.mimikkoui.launcher_info_assistent.providers.b> eg(Context context) {
        if (this.chM == null) {
            this.chM = new ArrayList();
            this.chM.add(a(context, 0, bak.h.ic_card_entry_news, bak.o.service_card_quick_menu_news, bak.o.service_card_quick_menu_news_desc, "/information/newscenter", true));
            this.chM.add(a(context, 1, bak.h.ic_card_entry_wallpaper, bak.o.service_card_quick_menu_wallpaper, bak.o.service_card_quick_menu_wallpaper_desc, "/wallpaper/main", true));
            this.chM.add(a(context, 2, bak.h.ic_card_entry_bangumi, bak.o.service_card_quick_menu_bangumi, bak.o.service_card_quick_menu_bangumi_desc, "/bangumi/main", true));
            this.chM.add(a(context, 3, bak.h.ic_card_entry_schedule, bak.o.service_card_quick_menu_schedule, bak.o.service_card_quick_menu_schedule_desc, "/schedule/alltasks", false));
            if (ath.bJu) {
                this.chM.add(a(context, 4, bak.h.ic_card_entry_game_news, bak.o.service_card_quick_menu_game_news, bak.o.service_card_quick_menu_game_news_desc, "/information/games", true));
            }
        }
        return this.chM;
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.IServiceCardProvider
    public c c(Context context, ViewGroup viewGroup) {
        View inflate = LayoutInflater.from(context).inflate(bak.l.item_service_card_quick_menu, viewGroup, false);
        bgl.d(TAG, "createCardView: ");
        return new b(inflate);
    }

    @Override // com.mimikko.mimikkoui.launcher_info_assistent.providers.IServiceCardProvider
    public void a(c cVar, com.mimikko.mimikkoui.launcher_info_assistent.providers.b bVar) {
        bgl.d(TAG, "bindCardView: title=" + bVar.title);
        final Context context = cVar.cyh.getContext();
        b bVar2 = (b) cVar;
        bVar2.cwx.setText(bVar.title);
        bVar2.cwx.setCompoundDrawablesWithIntrinsicBounds(bgo.getDrawable(context, bVar.iconResId), (Drawable) null, (Drawable) null, (Drawable) null);
        final a aVar = (a) bVar;
        cVar.cyh.setOnClickListener(new View.OnClickListener() { // from class: com.mimikko.mimikkoui.launcher_info_assistant.ui.quickmenu.-$$Lambda$QuickMenuCardProvider$NoLLF1gBBATBhUty8dEp86oakUk
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                QuickMenuCardProvider.a(QuickMenuCardProvider.a.this, context, view);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(a aVar, Context context, View view) {
        atr.XL().eA(aVar.path).jm(aVar.cww ? 268468224 : -1).bh(bak.a.activity_open_enter, bak.a.activity_open_exit).cn(context);
    }

    static class a extends com.mimikko.mimikkoui.launcher_info_assistent.providers.b {
        public final boolean cww;
        public final String path;

        public a(int i, int i2, int i3, String str, String str2, String str3, String str4, boolean z) {
            super(i, i2, i3, str, str2, str3);
            this.path = str4;
            this.cww = z;
        }
    }

    static class b extends c {
        private TextView cwx;

        public b(View view) {
            super(view);
            this.cwx = (TextView) view.findViewById(bak.i.icon_title);
        }
    }
}
