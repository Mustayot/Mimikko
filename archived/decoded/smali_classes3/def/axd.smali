.class public Ldef/axd;
.super Ldef/bis;
.source "DesktopSettingFragment.java"

# interfaces
.implements Ldef/biv$a;


# static fields
.field private static final ccE:I = 0x4b

.field private static final ccF:I = 0x7d


# instance fields
.field private ccA:I

.field private ccB:I

.field private ccC:I

.field private ccD:I

.field private ccG:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ccH:I

.field private ccx:Ldef/bip;

.field private ccy:Ldef/biv;

.field private ccz:Ldef/biv;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ldef/bis;-><init>()V

    return-void
.end method

.method private synthetic a(ILandroid/content/DialogInterface;I)V
    .locals 1

    if-eq p3, p1, :cond_1

    if-gez p3, :cond_0

    goto :goto_0

    .line 120
    :cond_0
    iget-object p1, p0, Ldef/axd;->ccG:Landroid/util/SparseArray;

    invoke-virtual {p1, p3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p1

    .line 121
    invoke-virtual {p0}, Ldef/axd;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    const-string v0, "settings_key_desktop_grid_size_id"

    invoke-static {p3, v0, p1}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    .line 122
    iget-object p3, p0, Ldef/axd;->ccx:Ldef/bip;

    iget-object v0, p0, Ldef/axd;->ccG:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p3, p1}, Ldef/bip;->setValue(Ljava/lang/String;)V

    .line 123
    iget-object p1, p0, Ldef/axd;->ccx:Ldef/bip;

    invoke-virtual {p0, p1}, Ldef/axd;->c(Ldef/bit;)V

    .line 124
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 125
    invoke-direct {p0}, Ldef/axd;->aff()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private afd()V
    .locals 8

    .line 78
    invoke-virtual {p0}, Ldef/axd;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 79
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$c;->grid_size_values:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v1

    .line 80
    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$c;->grid_size_entries:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 81
    new-instance v3, Landroid/util/SparseArray;

    array-length v4, v1

    invoke-direct {v3, v4}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v3, p0, Ldef/axd;->ccG:Landroid/util/SparseArray;

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 82
    :goto_0
    array-length v5, v1

    if-ge v4, v5, :cond_0

    .line 83
    iget-object v5, p0, Ldef/axd;->ccG:Landroid/util/SparseArray;

    aget v6, v1, v4

    aget-object v7, v2, v4

    invoke-virtual {v5, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 85
    :cond_0
    invoke-virtual {p0}, Ldef/axd;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-string v2, "settings_key_desktop_grid_size_id"

    const/4 v4, 0x2

    invoke-static {v1, v2, v4}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ldef/axd;->ccH:I

    .line 87
    iget-object v1, p0, Ldef/axd;->mContext:Landroid/content/Context;

    invoke-static {v1}, Ldef/bhk;->gq(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 88
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$c;->large_grid_size_values:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    .line 89
    array-length v1, v0

    :goto_1
    if-ge v3, v1, :cond_1

    aget v2, v0, v3

    .line 90
    iget-object v4, p0, Ldef/axd;->ccG:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->remove(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method private afe()V
    .locals 4

    .line 107
    iget-object v0, p0, Ldef/axd;->ccG:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ldef/ib;->af(II)Ldef/ib;

    move-result-object v0

    new-instance v1, Ldef/-$$Lambda$axd$lO9KUKwAyXXn2B58IPzI3cnPStQ;

    invoke-direct {v1, p0}, Ldef/-$$Lambda$axd$lO9KUKwAyXXn2B58IPzI3cnPStQ;-><init>(Ldef/axd;)V

    .line 108
    invoke-virtual {v0, v1}, Ldef/ib;->j(Ldef/is;)Ldef/ib;

    move-result-object v0

    .line 109
    invoke-virtual {v0}, Ldef/ib;->ve()Ljava/util/List;

    move-result-object v0

    .line 110
    invoke-virtual {p0}, Ldef/axd;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-string v2, "settings_key_desktop_grid_size_id"

    const/4 v3, 0x2

    invoke-static {v1, v2, v3}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    .line 112
    iget-object v2, p0, Ldef/axd;->ccG:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v1

    .line 114
    new-instance v2, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axd;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 115
    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_grid_size:I

    invoke-virtual {v2, v3}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v2

    new-instance v3, Ldef/-$$Lambda$axd$I3YUL3wEeFnCY99jIsfhk-cyt-E;

    invoke-direct {v3, p0, v1}, Ldef/-$$Lambda$axd$I3YUL3wEeFnCY99jIsfhk-cyt-E;-><init>(Ldef/axd;I)V

    .line 116
    invoke-virtual {v2, v0, v1, v3}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    const/4 v2, 0x0

    .line 127
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 128
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 129
    invoke-virtual {v0}, Ldef/bfz;->show()V

    return-void
.end method

.method private aff()V
    .locals 2

    .line 133
    iget-object v0, p0, Ldef/axd;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "method_reload_launcher"

    invoke-static {v0, v1}, Lcom/mimikko/common/settings/a;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    return-void
.end method

.method private c(Ldef/biv;)V
    .locals 2

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ldef/biv;->getProgress()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Ldef/biv;->summary:Ljava/lang/String;

    return-void
.end method

.method public static synthetic lambda$I3YUL3wEeFnCY99jIsfhk-cyt-E(Ldef/axd;ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Ldef/axd;->a(ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$lO9KUKwAyXXn2B58IPzI3cnPStQ(Ldef/axd;Ljava/lang/Integer;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Ldef/axd;->n(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic n(Ljava/lang/Integer;)Ljava/lang/String;
    .locals 1

    .line 108
    iget-object v0, p0, Ldef/axd;->ccG:Landroid/util/SparseArray;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public a(Ldef/biv;)V
    .locals 1
    .param p1    # Ldef/biv;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 138
    iget-object v0, p0, Ldef/axd;->ccy:Ldef/biv;

    if-ne p1, v0, :cond_0

    .line 139
    invoke-virtual {p1}, Ldef/biv;->getProgress()I

    move-result v0

    iput v0, p0, Ldef/axd;->ccC:I

    goto :goto_0

    .line 140
    :cond_0
    iget-object v0, p0, Ldef/axd;->ccz:Ldef/biv;

    if-ne p1, v0, :cond_1

    .line 141
    invoke-virtual {p1}, Ldef/biv;->getProgress()I

    move-result v0

    iput v0, p0, Ldef/axd;->ccD:I

    .line 143
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Ldef/axd;->c(Ldef/biv;)V

    return-void
.end method

.method public a(Landroid/view/View;Ldef/bit;I)Z
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 98
    iget-object p1, p0, Ldef/axd;->ccx:Ldef/bip;

    if-ne p2, p1, :cond_0

    .line 99
    invoke-direct {p0}, Ldef/axd;->afe()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected abU()V
    .locals 7

    .line 55
    invoke-virtual {p0}, Ldef/axd;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/utils/h;->cv(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "settings_key_desktop_icon_size_scale"

    const/16 v2, 0x64

    .line 57
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ldef/axd;->ccA:I

    iput v1, p0, Ldef/axd;->ccC:I

    const-string v1, "settings_key_desktop_icon_text_size_scale"

    .line 58
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ldef/axd;->ccB:I

    iput v0, p0, Ldef/axd;->ccD:I

    .line 60
    :cond_0
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_menu_desktop_settings_20dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_grid_size:I

    .line 61
    invoke-virtual {p0, v1}, Ldef/axd;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_grid_size_desc:I

    .line 62
    invoke-virtual {p0, v2}, Ldef/axd;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ldef/axd;->ccG:Landroid/util/SparseArray;

    iget v4, p0, Ldef/axd;->ccH:I

    .line 63
    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 60
    invoke-static {v0, v1, v2, v3}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    iput-object v0, p0, Ldef/axd;->ccx:Ldef/bip;

    .line 64
    iget-object v0, p0, Ldef/axd;->ccx:Ldef/bip;

    invoke-virtual {p0, v0}, Ldef/axd;->b(Ldef/bit;)V

    const/4 v1, 0x0

    .line 65
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->drawer_app_icon_scale:I

    .line 66
    invoke-virtual {p0, v0}, Ldef/axd;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Ldef/axd;->ccA:I

    const/16 v4, 0x4b

    const/16 v5, 0x7d

    move-object v6, p0

    .line 65
    invoke-static/range {v1 .. v6}, Ldef/bit;->a(ILjava/lang/String;IIILdef/biv$a;)Ldef/biv;

    move-result-object v0

    iput-object v0, p0, Ldef/axd;->ccy:Ldef/biv;

    .line 68
    iget-object v0, p0, Ldef/axd;->ccy:Ldef/biv;

    invoke-direct {p0, v0}, Ldef/axd;->c(Ldef/biv;)V

    .line 69
    iget-object v0, p0, Ldef/axd;->ccy:Ldef/biv;

    invoke-virtual {p0, v0}, Ldef/axd;->b(Ldef/bit;)V

    .line 70
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->drawer_app_icon_text_scale:I

    .line 71
    invoke-virtual {p0, v0}, Ldef/axd;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Ldef/axd;->ccB:I

    .line 70
    invoke-static/range {v1 .. v6}, Ldef/bit;->a(ILjava/lang/String;IIILdef/biv$a;)Ldef/biv;

    move-result-object v0

    iput-object v0, p0, Ldef/axd;->ccz:Ldef/biv;

    .line 73
    iget-object v0, p0, Ldef/axd;->ccz:Ldef/biv;

    invoke-direct {p0, v0}, Ldef/axd;->c(Ldef/biv;)V

    .line 74
    iget-object v0, p0, Ldef/axd;->ccz:Ldef/biv;

    invoke-virtual {p0, v0}, Ldef/axd;->b(Ldef/bit;)V

    return-void
.end method

.method protected afc()V
    .locals 1

    const/4 v0, 0x0

    .line 37
    invoke-virtual {p0, v0}, Ldef/axd;->eN(Z)V

    .line 38
    invoke-direct {p0}, Ldef/axd;->afd()V

    return-void
.end method

.method public onPause()V
    .locals 3

    .line 43
    invoke-super {p0}, Ldef/bis;->onPause()V

    .line 44
    iget v0, p0, Ldef/axd;->ccA:I

    iget v1, p0, Ldef/axd;->ccC:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Ldef/axd;->ccB:I

    iget v1, p0, Ldef/axd;->ccD:I

    if-eq v0, v1, :cond_1

    .line 45
    :cond_0
    invoke-virtual {p0}, Ldef/axd;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/utils/h;->cv(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "settings_key_desktop_icon_size_scale"

    .line 46
    iget v2, p0, Ldef/axd;->ccC:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "settings_key_desktop_icon_text_size_scale"

    .line 47
    iget v2, p0, Ldef/axd;->ccD:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 48
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 49
    invoke-direct {p0}, Ldef/axd;->aff()V

    :cond_1
    return-void
.end method
