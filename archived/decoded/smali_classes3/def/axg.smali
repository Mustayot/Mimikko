.class public Ldef/axg;
.super Ldef/bis;
.source "LauncherLabFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "LauncherLabFragment"

.field public static final cdc:Z = true

.field public static final cdd:Z = true

.field public static final cde:Z = true


# instance fields
.field private cdf:Ldef/biw;

.field private cdg:Ldef/biw;

.field private cdh:Z

.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ldef/bis;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Ldef/axg;->cdh:Z

    return-void
.end method

.method private a(Ldef/biw;)V
    .locals 2

    .line 118
    invoke-virtual {p0, p1}, Ldef/axg;->c(Ldef/bit;)V

    .line 119
    iget-object v0, p0, Ldef/axg;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_enable_lock_home_key"

    iget-boolean p1, p1, Ldef/biw;->checked:Z

    invoke-static {v0, v1, p1}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method private synthetic a(Ldef/biw;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 86
    iget-boolean p2, p1, Ldef/biw;->checked:Z

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Ldef/biw;->setChecked(Z)V

    .line 87
    invoke-direct {p0, p1}, Ldef/axg;->a(Ldef/biw;)V

    return-void
.end method

.method public static synthetic lambda$VzGa5yCTonXtqNbcd3zXI621Pcc(Ldef/axg;Ldef/biw;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Ldef/axg;->a(Ldef/biw;Landroid/content/DialogInterface;I)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Ldef/bit;I)Z
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ldef/bit;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 78
    iget-object v0, p2, Ldef/bit;->title:Ljava/lang/String;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_lock_home_key:I

    invoke-virtual {p0, v1}, Ldef/axg;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 79
    check-cast p2, Ldef/biw;

    .line 80
    iget-boolean p1, p2, Ldef/biw;->checked:Z

    if-nez p1, :cond_0

    .line 81
    new-instance p1, Ldef/bfz$a;

    iget-object p3, p0, Ldef/axg;->mContext:Landroid/content/Context;

    invoke-direct {p1, p3}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    const-string p3, "\u5f00\u542f\u987b\u77e5"

    .line 82
    invoke-virtual {p1, p3}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object p1

    sget p3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->text_open_lock_home_key_tip:I

    .line 83
    invoke-virtual {p1, p3}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object p1

    const p3, 0x800003

    .line 84
    invoke-virtual {p1, p3}, Ldef/bfz$a;->nP(I)Ldef/bfz$a;

    move-result-object p1

    const p3, 0x104000a

    new-instance v0, Ldef/-$$Lambda$axg$VzGa5yCTonXtqNbcd3zXI621Pcc;

    invoke-direct {v0, p0, p2}, Ldef/-$$Lambda$axg$VzGa5yCTonXtqNbcd3zXI621Pcc;-><init>(Ldef/axg;Ldef/biw;)V

    .line 85
    invoke-virtual {p1, p3, v0}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    const/high16 p2, 0x1040000

    const/4 p3, 0x0

    .line 88
    invoke-virtual {p1, p2, p3}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 89
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Ldef/axg;->mDialog:Landroid/app/Dialog;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 91
    invoke-virtual {p2, p1}, Ldef/biw;->setChecked(Z)V

    .line 92
    invoke-direct {p0, p2}, Ldef/axg;->a(Ldef/biw;)V

    :goto_0
    return v1

    .line 95
    :cond_1
    iget-object v0, p0, Ldef/axg;->cdf:Ldef/biw;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/axg;->cdf:Ldef/biw;

    if-ne v0, p2, :cond_2

    .line 96
    iget-object p2, p0, Ldef/axg;->cdf:Ldef/biw;

    iget-boolean p2, p2, Ldef/biw;->checked:Z

    xor-int/2addr p2, v1

    .line 97
    iget-object p3, p0, Ldef/axg;->mContext:Landroid/content/Context;

    const-string v0, "settings_key_enable_scroll_wallpaper"

    invoke-static {p3, v0, p2}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 98
    iget-object p3, p0, Ldef/axg;->cdf:Ldef/biw;

    invoke-virtual {p3, p1, p2}, Ldef/biw;->j(Landroid/view/View;Z)V

    .line 99
    iget-object p1, p0, Ldef/axg;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "toggle_scroll_wallpaper"

    invoke-static {p1, p2}, Lcom/mimikko/common/settings/a;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    return v1

    .line 102
    :cond_2
    iget-object v0, p0, Ldef/axg;->cdg:Ldef/biw;

    if-eqz v0, :cond_3

    iget-object v0, p0, Ldef/axg;->cdg:Ldef/biw;

    if-ne v0, p2, :cond_3

    .line 103
    iget-object v0, p0, Ldef/axg;->cdg:Ldef/biw;

    iget-boolean v0, v0, Ldef/biw;->checked:Z

    xor-int/2addr v0, v1

    .line 104
    invoke-virtual {p0}, Ldef/axg;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-string v2, "settings_key_enable_adaptation_light_wallpaper"

    invoke-static {v1, v2, v0}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 105
    iget-object v1, p0, Ldef/axg;->cdg:Ldef/biw;

    invoke-virtual {v1, p1, v0}, Ldef/biw;->j(Landroid/view/View;Z)V

    .line 107
    :cond_3
    invoke-super {p0, p1, p2, p3}, Ldef/bis;->a(Landroid/view/View;Ldef/bit;I)Z

    move-result p1

    return p1
.end method

.method protected abU()V
    .locals 4

    .line 43
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_lock_home_key:I

    .line 44
    invoke-virtual {p0, v0}, Ldef/axg;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_lock_home_key_desc:I

    .line 45
    invoke-virtual {p0, v1}, Ldef/axg;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 43
    invoke-static {v2, v0, v1}, Ldef/bit;->b(ILjava/lang/String;Ljava/lang/String;)Ldef/biw;

    move-result-object v0

    .line 47
    iget-object v1, p0, Ldef/axg;->mContext:Landroid/content/Context;

    const-string v3, "settings_key_enable_lock_home_key"

    invoke-static {v1, v3, v2}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Ldef/biw;->setChecked(Z)V

    .line 49
    invoke-virtual {p0, v0}, Ldef/axg;->b(Ldef/bit;)V

    .line 54
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_scroll_wallpaper:I

    .line 56
    invoke-virtual {p0, v0}, Ldef/axg;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 55
    invoke-static {v2, v0, v1}, Ldef/bit;->b(ILjava/lang/String;Ljava/lang/String;)Ldef/biw;

    move-result-object v0

    iput-object v0, p0, Ldef/axg;->cdf:Ldef/biw;

    .line 57
    invoke-virtual {p0}, Ldef/axg;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v3, "settings_key_enable_scroll_wallpaper"

    invoke-static {v0, v3, v2}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    .line 59
    iget-object v3, p0, Ldef/axg;->cdf:Ldef/biw;

    invoke-virtual {v3, v0}, Ldef/biw;->setChecked(Z)V

    .line 60
    iget-object v0, p0, Ldef/axg;->cdf:Ldef/biw;

    invoke-virtual {p0, v0}, Ldef/axg;->b(Ldef/bit;)V

    .line 65
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->settings_title_adaptation_light_wallpaper:I

    .line 66
    invoke-virtual {p0, v0}, Ldef/axg;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 65
    invoke-static {v2, v0, v1}, Ldef/bit;->b(ILjava/lang/String;Ljava/lang/String;)Ldef/biw;

    move-result-object v0

    iput-object v0, p0, Ldef/axg;->cdg:Ldef/biw;

    .line 67
    invoke-virtual {p0}, Ldef/axg;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "settings_key_enable_adaptation_light_wallpaper"

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    .line 69
    iget-object v1, p0, Ldef/axg;->cdg:Ldef/biw;

    invoke-virtual {v1, v0}, Ldef/biw;->setChecked(Z)V

    .line 70
    iget-object v1, p0, Ldef/axg;->cdg:Ldef/biw;

    invoke-virtual {p0, v1}, Ldef/axg;->b(Ldef/bit;)V

    .line 71
    iput-boolean v0, p0, Ldef/axg;->cdh:Z

    const-string v0, "LauncherLabFragment"

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "previousAdaptationLightWallpaperState is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Ldef/axg;->cdh:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected afc()V
    .locals 0

    .line 36
    invoke-super {p0}, Ldef/bis;->afc()V

    return-void
.end method

.method protected dismissDialog()V
    .locals 1

    .line 111
    iget-object v0, p0, Ldef/axg;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 112
    iget-object v0, p0, Ldef/axg;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 113
    iput-object v0, p0, Ldef/axg;->mDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 124
    invoke-virtual {p0}, Ldef/axg;->dismissDialog()V

    .line 125
    invoke-super {p0}, Ldef/bis;->onDestroy()V

    return-void
.end method
