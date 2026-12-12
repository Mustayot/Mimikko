.class public Ldef/axk;
.super Ldef/bis;
.source "ScrollSettingFragment.java"


# instance fields
.field private cdU:Ldef/biw;

.field private cdV:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private cdW:I

.field private cdu:Ldef/bip;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ldef/bis;-><init>()V

    return-void
.end method

.method private synthetic a(ILjava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    if-eq p4, p1, :cond_1

    if-ltz p4, :cond_1

    .line 86
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-le p4, p1, :cond_0

    goto :goto_0

    .line 89
    :cond_0
    iget-object p1, p0, Ldef/axk;->cdV:Landroid/util/SparseArray;

    invoke-virtual {p1, p4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p1

    .line 90
    invoke-virtual {p0}, Ldef/axk;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const-string p4, "settings_key_effect_type"

    invoke-static {p2, p4, p1}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    .line 92
    iput p1, p0, Ldef/axk;->cdW:I

    .line 93
    iget-object p2, p0, Ldef/axk;->cdu:Ldef/bip;

    iget-object p4, p0, Ldef/axk;->cdV:Landroid/util/SparseArray;

    invoke-virtual {p4, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p1}, Ldef/bip;->setValue(Ljava/lang/String;)V

    .line 94
    iget-object p1, p0, Ldef/axk;->cdu:Ldef/bip;

    invoke-virtual {p0, p1}, Ldef/axk;->c(Ldef/bit;)V

    .line 95
    invoke-interface {p3}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private afT()V
    .locals 4

    .line 77
    iget-object v0, p0, Ldef/axk;->cdV:Landroid/util/SparseArray;

    iget v1, p0, Ldef/axk;->cdW:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    .line 78
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 79
    :goto_0
    iget-object v3, p0, Ldef/axk;->cdV:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 80
    iget-object v3, p0, Ldef/axk;->cdV:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 83
    :cond_0
    new-instance v2, Ldef/bfz$a;

    invoke-virtual {p0}, Ldef/axk;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 84
    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_transition_effect_dialog_title:I

    invoke-virtual {v2, v3}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v2

    new-instance v3, Ldef/-$$Lambda$axk$Rc2uhiAfTL71p6LsfeUQloKwZX8;

    invoke-direct {v3, p0, v0, v1}, Ldef/-$$Lambda$axk$Rc2uhiAfTL71p6LsfeUQloKwZX8;-><init>(Ldef/axk;ILjava/util/List;)V

    .line 85
    invoke-virtual {v2, v1, v0, v3}, Ldef/bfz$a;->a(Ljava/util/List;ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->cancel:I

    const/4 v2, 0x0

    .line 97
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 98
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 99
    invoke-virtual {v0}, Ldef/bfz;->show()V

    return-void
.end method

.method public static synthetic lambda$Rc2uhiAfTL71p6LsfeUQloKwZX8(Ldef/axk;ILjava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Ldef/axk;->a(ILjava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Ldef/bit;I)Z
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 65
    iget-object v0, p0, Ldef/axk;->cdu:Ldef/bip;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/axk;->cdu:Ldef/bip;

    if-ne p2, v0, :cond_0

    .line 66
    invoke-direct {p0}, Ldef/axk;->afT()V

    goto :goto_0

    .line 67
    :cond_0
    iget-object v0, p0, Ldef/axk;->cdU:Ldef/biw;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/axk;->cdU:Ldef/biw;

    if-ne p2, v0, :cond_1

    .line 68
    iget-object p2, p0, Ldef/axk;->cdU:Ldef/biw;

    iget-boolean p2, p2, Ldef/biw;->checked:Z

    const/4 p3, 0x1

    xor-int/2addr p2, p3

    .line 69
    invoke-virtual {p0}, Ldef/axk;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "settings_key_servant_effect_enable"

    invoke-static {v0, v1, p2}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 70
    iget-object v0, p0, Ldef/axk;->cdU:Ldef/biw;

    invoke-virtual {v0, p1, p2}, Ldef/biw;->j(Landroid/view/View;Z)V

    return p3

    .line 73
    :cond_1
    :goto_0
    invoke-super {p0, p1, p2, p3}, Ldef/bis;->a(Landroid/view/View;Ldef/bit;I)Z

    move-result p1

    return p1
.end method

.method protected abU()V
    .locals 5

    .line 46
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_menu_transition_effect_20dp:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_scroll_setting_effect:I

    .line 47
    invoke-virtual {p0, v1}, Ldef/axk;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_scroll_setting_effect_desc:I

    .line 48
    invoke-virtual {p0, v2}, Ldef/axk;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ldef/axk;->cdV:Landroid/util/SparseArray;

    iget v4, p0, Ldef/axk;->cdW:I

    .line 49
    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 46
    invoke-static {v0, v1, v2, v3}, Ldef/bit;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ldef/bip;

    move-result-object v0

    iput-object v0, p0, Ldef/axk;->cdu:Ldef/bip;

    .line 50
    iget-object v0, p0, Ldef/axk;->cdu:Ldef/bip;

    invoke-virtual {p0, v0}, Ldef/axk;->b(Ldef/bit;)V

    .line 52
    invoke-virtual {p0}, Ldef/axk;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "settings_key_servant_effect_enable"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    .line 56
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_menu_transition_servant_effect:I

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_transition_servant_effect:I

    .line 57
    invoke-virtual {p0, v2}, Ldef/axk;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_transition_servant_effect_desc:I

    .line 58
    invoke-virtual {p0, v3}, Ldef/axk;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 56
    invoke-static {v1, v2, v3}, Ldef/bit;->b(ILjava/lang/String;Ljava/lang/String;)Ldef/biw;

    move-result-object v1

    iput-object v1, p0, Ldef/axk;->cdU:Ldef/biw;

    .line 59
    iget-object v1, p0, Ldef/axk;->cdU:Ldef/biw;

    invoke-virtual {v1, v0}, Ldef/biw;->setChecked(Z)V

    .line 60
    iget-object v0, p0, Ldef/axk;->cdU:Ldef/biw;

    invoke-virtual {p0, v0}, Ldef/axk;->b(Ldef/bit;)V

    return-void
.end method

.method protected afc()V
    .locals 7

    const/4 v0, 0x0

    .line 33
    invoke-virtual {p0, v0}, Ldef/axk;->eN(Z)V

    .line 34
    invoke-virtual {p0}, Ldef/axk;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 35
    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$c;->transition_effect_values:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    .line 36
    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$c;->transition_effect_entries:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 37
    new-instance v3, Landroid/util/SparseArray;

    array-length v4, v2

    invoke-direct {v3, v4}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v3, p0, Ldef/axk;->cdV:Landroid/util/SparseArray;

    const/4 v3, 0x0

    .line 38
    :goto_0
    array-length v4, v2

    if-ge v3, v4, :cond_0

    .line 39
    iget-object v4, p0, Ldef/axk;->cdV:Landroid/util/SparseArray;

    aget v5, v2, v3

    aget-object v6, v1, v3

    invoke-virtual {v4, v5, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 41
    :cond_0
    invoke-virtual {p0}, Ldef/axk;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-string v3, "settings_key_effect_type"

    aget v0, v2, v0

    invoke-static {v1, v3, v0}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ldef/axk;->cdW:I

    return-void
.end method
