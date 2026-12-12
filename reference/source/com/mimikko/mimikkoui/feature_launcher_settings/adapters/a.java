package com.mimikko.mimikkoui.feature_launcher_settings.adapters;

import android.R;
import android.content.Context;
import android.support.v7.widget.RecyclerView;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import def.axm;
import def.axn;
import def.bzf;
import def.bzs;
import def.cka;
import def.ckb;
import java.util.ArrayList;
import java.util.List;
import kotlin.s;

/* compiled from: BackupListAdapter.kt */
@s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\b\u0006\u0018\u0000 )2\b\u0012\u0004\u0012\u00020\u00020\u0001:\u0005()*+,B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005J\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\bJ\u0011\u0010\u0017\u001a\u00020\b2\u0006\u0010\u0018\u001a\u00020\u0019H\u0086\u0002J\u0010\u0010\u001a\u001a\u0004\u0018\u00010\b2\u0006\u0010\u0018\u001a\u00020\u0019J\b\u0010\u001b\u001a\u00020\u0019H\u0016J\u0010\u0010\u001c\u001a\u00020\u00192\u0006\u0010\u0018\u001a\u00020\u0019H\u0016J\u0010\u0010\u001d\u001a\u00020\u00192\u0006\u0010\u001e\u001a\u00020\u0019H\u0002J\u0018\u0010\u001f\u001a\u00020\u00152\u0006\u0010 \u001a\u00020\u00022\u0006\u0010\u0018\u001a\u00020\u0019H\u0016J\u0018\u0010!\u001a\u00020\u00022\u0006\u0010\"\u001a\u00020#2\u0006\u0010\u001e\u001a\u00020\u0019H\u0016J\u000e\u0010$\u001a\u00020\u00152\u0006\u0010\u0018\u001a\u00020\u0019J\u0014\u0010%\u001a\u00020\u00152\f\u0010&\u001a\b\u0012\u0004\u0012\u00020\b0'R\u001e\u0010\u0006\u001a\u0012\u0012\u0004\u0012\u00020\b0\u0007j\b\u0012\u0004\u0012\u00020\b`\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u001e\u0010\n\u001a\u0012\u0012\u0004\u0012\u00020\u000b0\u0007j\b\u0012\u0004\u0012\u00020\u000b`\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u001c\u0010\f\u001a\u0004\u0018\u00010\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0003\u001a\u00020\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013¨\u0006-"}, aMD = {"Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter;", "Landroid/support/v7/widget/RecyclerView$Adapter;", "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Holder;", com.umeng.analytics.pro.b.M, "Landroid/content/Context;", "(Landroid/content/Context;)V", "backupList", "Ljava/util/ArrayList;", "Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/backup/MimikkoBackupManager;", "Lkotlin/collections/ArrayList;", "backupMetaLoaderList", "Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/backup/MimikkoBackupManager$MetaLoader;", "callbacks", "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Callbacks;", "getCallbacks", "()Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Callbacks;", "setCallbacks", "(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Callbacks;)V", "getContext", "()Landroid/content/Context;", "addItem", "", "backup", "get", "position", "", "getIndexOfData", "getItemCount", "getItemViewType", "getLayoutId", "viewType", "onBindViewHolder", "holder", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "removeItem", "setData", "data", "", "Callbacks", "Companion", "Holder", "ItemHolder", "MenuHolder", "launcher_settings_feature_release"}, k = 1)
/* loaded from: classes.dex */
public final class a extends RecyclerView.Adapter<c> {
    public static final int TYPE_ITEM = 1;
    public static final int cao = 0;
    public static final int cap = 2;
    public static final b caq = new b(null);
    private final ArrayList<axn> cal;
    private final ArrayList<axn.a> cam;

    @ckb
    private InterfaceC0044a can;

    @cka
    private final Context context;

    /* compiled from: BackupListAdapter.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H&J\u0010\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H&J\b\u0010\u0007\u001a\u00020\u0003H&J\u0010\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H&¨\u0006\b"}, aMD = {"Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Callbacks;", "", "openBackup", "", "openEdit", "position", "", "openRestore", "launcher_settings_feature_release"}, k = 1)
    /* renamed from: com.mimikko.mimikkoui.feature_launcher_settings.adapters.a$a, reason: collision with other inner class name */
    public interface InterfaceC0044a {
        void adR();

        void adS();

        void kl(int i);

        void km(int i);
    }

    public a(@cka Context context) {
        bzs.j(context, com.umeng.analytics.pro.b.M);
        this.context = context;
        this.cal = new ArrayList<>();
        this.cam = new ArrayList<>();
    }

    @cka
    public final Context getContext() {
        return this.context;
    }

    public final void a(@ckb InterfaceC0044a interfaceC0044a) {
        this.can = interfaceC0044a;
    }

    @ckb
    public final InterfaceC0044a adQ() {
        return this.can;
    }

    public final void setData(@cka List<? extends axn> list) {
        bzs.j(list, "data");
        this.cal.clear();
        for (axn axnVar : list) {
            this.cal.add(axnVar);
            this.cam.add(new axn.a(axnVar));
        }
    }

    @ckb
    public final axn kj(int i) {
        if (i < 0 || i >= this.cal.size()) {
            return null;
        }
        return this.cal.get(i);
    }

    public final void a(@cka axn axnVar) {
        bzs.j(axnVar, "backup");
        this.cal.add(0, axnVar);
        this.cam.add(0, new axn.a(axnVar));
        notifyDataSetChanged();
    }

    public final void removeItem(int i) {
        this.cal.remove(i);
        this.cam.remove(i);
        notifyItemRemoved(i + 1);
    }

    @cka
    public final axn kk(int i) {
        axn axnVar = this.cal.get(i);
        bzs.f(axnVar, "backupList[position]");
        return axnVar;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    @cka
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public c onCreateViewHolder(@cka ViewGroup viewGroup, int i) {
        bzs.j(viewGroup, "parent");
        View inflate = LayoutInflater.from(viewGroup.getContext()).inflate(getLayoutId(i), viewGroup, false);
        switch (i) {
            case 0:
                bzs.f(inflate, "view");
                return new e(this, inflate);
            case 1:
                bzs.f(inflate, "view");
                return new d(this, inflate);
            default:
                bzs.f(inflate, "view");
                return new c(inflate);
        }
    }

    private final int getLayoutId(int i) {
        switch (i) {
            case 0:
                return b.l.backup_menu;
            case 1:
                return b.l.backup_item;
            default:
                return b.l.backup_blank;
        }
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemCount() {
        if (this.cal.isEmpty()) {
            return 2;
        }
        return this.cal.size() + 1;
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void onBindViewHolder(@cka c cVar, int i) {
        bzs.j(cVar, "holder");
        cVar.kn(i);
    }

    @Override // android.support.v7.widget.RecyclerView.Adapter
    public int getItemViewType(int i) {
        if (i != 0) {
            return this.cal.isEmpty() ? 2 : 1;
        }
        return 0;
    }

    /* compiled from: BackupListAdapter.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0000\b\u0016\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0010\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0016¨\u0006\t"}, aMD = {"Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Holder;", "Landroid/support/v7/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "(Landroid/view/View;)V", "bind", "", "position", "", "launcher_settings_feature_release"}, k = 1)
    public static class c extends RecyclerView.ViewHolder {
        public void kn(int i) {
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public c(@cka View view) {
            super(view);
            bzs.j(view, "itemView");
        }
    }

    /* compiled from: BackupListAdapter.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\b\u0086\u0004\u0018\u00002\u00020\u00012\u00020\u0002B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u0004H\u0016¨\u0006\t"}, aMD = {"Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$MenuHolder;", "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Holder;", "Landroid/view/View$OnClickListener;", "itemView", "Landroid/view/View;", "(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter;Landroid/view/View;)V", "onClick", "", "v", "launcher_settings_feature_release"}, k = 1)
    public final class e extends c implements View.OnClickListener {
        final /* synthetic */ a cau;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public e(a aVar, @cka View view) {
            super(view);
            bzs.j(view, "itemView");
            this.cau = aVar;
            e eVar = this;
            view.findViewById(b.i.action_new_backup).setOnClickListener(eVar);
            view.findViewById(b.i.action_restore_backup).setOnClickListener(eVar);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(@cka View view) {
            InterfaceC0044a adQ;
            bzs.j(view, "v");
            int id = view.getId();
            if (id == b.i.action_new_backup) {
                InterfaceC0044a adQ2 = this.cau.adQ();
                if (adQ2 != null) {
                    adQ2.adS();
                    return;
                }
                return;
            }
            if (id != b.i.action_restore_backup || (adQ = this.cau.adQ()) == null) {
                return;
            }
            adQ.adR();
        }
    }

    /* compiled from: BackupListAdapter.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\b\u0086\u0004\u0018\u00002\u00020\u00012\u00020\u00022\u00020\u00032\u00020\u0004B\r\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0002\u0010\u0007J\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u0010\u0010\u0015\u001a\u00020\u00122\u0006\u0010\u0016\u001a\u00020\u0006H\u0016J\u0012\u0010\u0017\u001a\u00020\u00182\b\u0010\u0016\u001a\u0004\u0018\u00010\u0006H\u0016J\b\u0010\u0019\u001a\u00020\u0012H\u0016R\u0016\u0010\b\u001a\n \t*\u0004\u0018\u00010\u00060\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\"\u0010\f\u001a\u0004\u0018\u00010\u000b2\b\u0010\n\u001a\u0004\u0018\u00010\u000b@BX\u0082\u000e¢\u0006\b\n\u0000\"\u0004\b\r\u0010\u000eR\u0016\u0010\u000f\u001a\n \t*\u0004\u0018\u00010\u00100\u0010X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001a"}, aMD = {"Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$ItemHolder;", "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Holder;", "Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/backup/MimikkoBackupManager$MetaLoader$Callback;", "Landroid/view/View$OnClickListener;", "Landroid/view/View$OnLongClickListener;", "itemView", "Landroid/view/View;", "(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter;Landroid/view/View;)V", "backupItem", "kotlin.jvm.PlatformType", "value", "Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/backup/MimikkoBackupManager$MetaLoader;", "mMetaLoader", "setMMetaLoader", "(Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/backup/MimikkoBackupManager$MetaLoader;)V", "title", "Landroid/widget/TextView;", "bind", "", "position", "", "onClick", "v", "onLongClick", "", "onMetaLoaded", "launcher_settings_feature_release"}, k = 1)
    public final class d extends c implements View.OnClickListener, View.OnLongClickListener, axn.a.InterfaceC0140a {
        private final TextView car;
        private axn.a cas;
        private final View cat;
        final /* synthetic */ a cau;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public d(a aVar, @cka View view) {
            super(view);
            bzs.j(view, "itemView");
            this.cau = aVar;
            this.car = (TextView) view.findViewById(R.id.title);
            this.cat = view.findViewById(b.i.backup_item);
            this.cat.setOnClickListener(this);
            this.cat.setOnLongClickListener(this);
        }

        private final void a(axn.a aVar) {
            axn.a aVar2 = this.cas;
            if (aVar2 != null) {
                aVar2.a((axn.a.InterfaceC0140a) null);
            }
            if (aVar != null) {
                aVar.a(this);
            }
            this.cas = aVar;
        }

        @Override // com.mimikko.mimikkoui.feature_launcher_settings.adapters.a.c
        public void kn(int i) {
            a((axn.a) this.cau.cam.get(i - 1));
            axn.a aVar = this.cas;
            if (aVar != null) {
                aVar.aeY();
            }
            View view = this.cat;
            bzs.f(view, "backupItem");
            view.setEnabled(false);
            TextView textView = this.car;
            bzs.f(textView, "title");
            textView.setText(this.cau.getContext().getString(b.m.backup_loading));
        }

        @Override // def.axn.a.InterfaceC0140a
        public void adT() {
            String string;
            axm ago;
            View view = this.cat;
            bzs.f(view, "backupItem");
            view.setEnabled(true);
            TextView textView = this.car;
            bzs.f(textView, "title");
            axn.a aVar = this.cas;
            if (aVar == null || (ago = aVar.ago()) == null || (string = ago.getName()) == null) {
                string = this.cau.getContext().getString(b.m.backup_invalid);
            }
            textView.setText(string);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(@cka View view) {
            bzs.j(view, "v");
            InterfaceC0044a adQ = this.cau.adQ();
            if (adQ != null) {
                adQ.km(getAdapterPosition() - 1);
            }
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(@ckb View view) {
            InterfaceC0044a adQ = this.cau.adQ();
            if (adQ != null) {
                adQ.kl(getAdapterPosition() - 1);
            }
            return true;
        }
    }

    /* compiled from: BackupListAdapter.kt */
    @s(aMA = {1, 1, 13}, aMB = {1, 0, 3}, aMC = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0007"}, aMD = {"Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/BackupListAdapter$Companion;", "", "()V", "TYPE_BLANK", "", "TYPE_ITEM", "TYPE_MENU", "launcher_settings_feature_release"}, k = 1)
    public static final class b {
        private b() {
        }

        public /* synthetic */ b(bzf bzfVar) {
            this();
        }
    }
}
