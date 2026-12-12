.class public Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "EyeShieldSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;,
        Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/eys_shield/settings"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "EyeShieldSettingActivit"


# instance fields
.field private mDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    return-void
.end method

.method private synthetic aK(Landroid/view/View;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->abS()V

    return-void
.end method

.method private abS()V
    .locals 3

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->mDialog:Landroid/app/Dialog;

    if-nez v0, :cond_1

    .line 72
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_use_rule_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 73
    invoke-static {}, Ldef/eg;->eH()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 74
    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_vivo_setting_rule:I

    .line 75
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/eyeshield/setting/-$$Lambda$EyeShieldSettingActivity$BOgd1mnlM27Y8XSM17aSL3YUFP0;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/-$$Lambda$EyeShieldSettingActivity$BOgd1mnlM27Y8XSM17aSL3YUFP0;-><init>(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;)V

    .line 74
    invoke-static {v1, v2}, Ldef/bho;->a(Ljava/lang/String;Ldef/bho$a;)Landroid/text/SpannableStringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    .line 76
    invoke-virtual {v1, v2, v0}, Landroid/text/SpannableStringBuilder;->insert(ILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-object v0, v1

    .line 79
    :cond_0
    new-instance v1, Ldef/bfz$a;

    invoke-direct {v1, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v2, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_use_rule_title:I

    .line 80
    invoke-virtual {v1, v2}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v1

    .line 81
    invoke-virtual {v1, v0}, Ldef/bfz$a;->n(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const v1, 0x800003

    .line 82
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nP(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$m;->know:I

    const/4 v2, 0x0

    .line 83
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object v0

    .line 84
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->mDialog:Landroid/app/Dialog;

    .line 86
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_2
    return-void
.end method

.method private synthetic i(Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    .line 75
    new-instance p1, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$a;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$a;-><init>(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;)V

    return-object p1
.end method

.method public static synthetic lambda$BOgd1mnlM27Y8XSM17aSL3YUFP0(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->i(Ljava/lang/CharSequence;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$xL32kU1BuYRJd1RDaF_YIeZfwfI(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->aK(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 52
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$l;->activity_settings_fragment:I

    return v0
.end method

.method protected o(Landroid/os/Bundle;)V
    .locals 3

    if-nez p1, :cond_0

    .line 58
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 59
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/eyeshield/d$i;->fl_container:I

    new-instance v2, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;

    invoke-direct {v2}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity$b;-><init>()V

    .line 60
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 63
    :cond_0
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->o(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 64
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->eP(Z)V

    .line 65
    sget p1, Lcom/mimikko/mimikkoui/eyeshield/d$h;->ic_eye_shield_help_18dp:I

    new-instance v0, Lcom/mimikko/mimikkoui/eyeshield/setting/-$$Lambda$EyeShieldSettingActivity$xL32kU1BuYRJd1RDaF_YIeZfwfI;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/eyeshield/setting/-$$Lambda$EyeShieldSettingActivity$xL32kU1BuYRJd1RDaF_YIeZfwfI;-><init>(Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;)V

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->c(ILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 93
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 96
    iput-object v0, p0, Lcom/mimikko/mimikkoui/eyeshield/setting/EyeShieldSettingActivity;->mDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method
