.class public Ldef/avy;
.super Ljava/lang/Object;
.source "VivoResolverUtil.java"


# static fields
.field public static bUO:Ldef/avi;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static abJ()Z
    .locals 2

    .line 51
    invoke-static {}, Ldef/avy;->abo()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const-string v0, "HongLi"

    const-string v1, "isVivoMobileForOpenDskSwitch ()"

    .line 52
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static abK()Z
    .locals 2

    .line 95
    invoke-static {}, Ldef/avy;->abo()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const-string v0, "HongLi"

    const-string v1, "needToastGuideVivo() =  true"

    .line 96
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static abL()V
    .locals 2

    const-string v0, "HongLi"

    const-string v1, "cancelOpenDskSwitchForVivoGuideToast()"

    .line 103
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    sget-object v0, Ldef/avy;->bUO:Ldef/avi;

    if-eqz v0, :cond_0

    .line 105
    sget-object v0, Ldef/avy;->bUO:Ldef/avi;

    invoke-virtual {v0}, Ldef/avi;->release()V

    const/4 v0, 0x0

    .line 106
    sput-object v0, Ldef/avy;->bUO:Ldef/avi;

    :cond_0
    return-void
.end method

.method private static abo()Z
    .locals 2

    const-string v0, "vivo"

    .line 59
    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "HongLi"

    const-string v1, "isSpecialVivo()"

    .line 60
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static du(Landroid/content/Context;)V
    .locals 2

    .line 26
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.iqoo.secure.DEFAULTAPPSETTING"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.DEFAULT"

    .line 27
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 28
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static dv(Landroid/content/Context;)Z
    .locals 3

    const-string v0, "HongLi"

    const-string v1, "isVivoOpenDskSwitch()"

    .line 32
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 33
    invoke-static {}, Ldef/avy;->abJ()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 34
    sget-boolean v0, Ldef/avr;->Jw:Z

    if-eqz v0, :cond_0

    const-string v0, "HongLi"

    const-string v1, "LauncherApplication.sIsShow19 = true"

    .line 35
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/avq;->dc(Landroid/content/Context;)V

    .line 38
    :cond_0
    invoke-static {p0}, Ldef/avq;->dh(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "HongLi"

    .line 39
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "currentHome = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "android"

    .line 40
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "HongLi"

    const-string v0, "!\"android\".equals(currentHome) = true"

    .line 41
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string p0, "HongLi"

    const-string v0, "isVivoOpenDskSwitch() = true"

    .line 42
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    :cond_1
    const-string p0, "HongLi"

    const-string v0, "isVivoOpenDskSwitch() = false"

    .line 46
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public static final o(Landroid/app/Activity;)V
    .locals 4

    const-string v0, "HongLi"

    const-string v1, "guideOpenDskSwitchForVivo()"

    .line 68
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    :try_start_0
    sget-object v0, Ldef/avy;->bUO:Ldef/avi;

    if-eqz v0, :cond_0

    const-string v0, "HongLi"

    const-string v1, "sVivoOpenDskSwitchToast != null"

    .line 71
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    sget-object v0, Ldef/avy;->bUO:Ldef/avi;

    invoke-virtual {v0}, Ldef/avi;->release()V

    const/4 v0, 0x0

    .line 73
    sput-object v0, Ldef/avy;->bUO:Ldef/avi;

    .line 75
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.settings.SETTINGS.SUB_SETTINGS"

    .line 76
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "extra"

    const-string v2, "fragment:com.vivo.settings.DesktopUsageRightsFragment"

    .line 77
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x83

    .line 78
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    const-string v0, "HongLi"

    const-string v1, "Send Intent with Launcher.RESULT_DEFAULT_LAUNCHER_DESK_VIVO_SWITCH"

    .line 79
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 81
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_first:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->set_defdsk_vivo_dsk_switch_step1:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 82
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_second:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->set_defdsk_vivo_dsk_switch_step2:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_third:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->set_defdsk_vivo_dsk_switch_step3:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 84
    new-instance v1, Ldef/avh;

    invoke-direct {v1, p0}, Ldef/avh;-><init>(Landroid/content/Context;)V

    .line 85
    invoke-virtual {v1, v0}, Ldef/avh;->s(Ljava/util/ArrayList;)V

    .line 86
    new-instance v0, Ldef/avi;

    invoke-virtual {v1}, Ldef/avh;->aaz()Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/avi;-><init>(Landroid/content/Context;Landroid/view/View;)V

    sput-object v0, Ldef/avy;->bUO:Ldef/avi;

    .line 87
    sget-object p0, Ldef/avy;->bUO:Ldef/avi;

    invoke-virtual {p0}, Ldef/avi;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 90
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
