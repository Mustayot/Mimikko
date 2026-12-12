.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife;
.super Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;
.source "DevelopAppLife.java"


# static fields
.field private static final aHK:I = 0xa


# instance fields
.field private final TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;-><init>()V

    const-string v0, "DevelopAppLife"

    .line 20
    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife;->TAG:Ljava/lang/String;

    return-void
.end method

.method private fI(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 65
    :cond_0
    sget-boolean v0, Ldef/ath;->bIT:Z

    if-eqz v0, :cond_1

    const-string v0, "http://dev.static001.mimikko.cn"

    goto :goto_0

    :cond_1
    const-string v0, "https://www.mimikko.cn/client/web_store"

    .line 66
    :goto_0
    sget-object v1, Ldef/ath;->bJi:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public e(Landroid/app/Application;)V
    .locals 3

    .line 26
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->e(Landroid/app/Application;)V

    const-string v0, "DevelopAppLife"

    .line 27
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " DevelopAppLife attachBaseContext="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public eU()I
    .locals 1

    const/16 v0, 0xa

    return v0
.end method

.method public enable()Z
    .locals 1

    .line 71
    invoke-static {}, Ldef/bgp;->afV()Z

    move-result v0

    return v0
.end method

.method public onCreate()V
    .locals 3

    .line 32
    invoke-super {p0}, Lcom/mimikko/mimikkoui/toolkit/applife/AppLife;->onCreate()V

    const-string v0, "DevelopAppLife"

    const-string v1, " DevelopAppLife onCreate"

    .line 33
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    invoke-static {}, Lcom/mimikko/common/network/a;->XG()V

    .line 35
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife;->aX:Landroid/app/Application;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->init(Landroid/content/Context;)V

    .line 36
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afV()Z

    move-result v0

    sput-boolean v0, Ldef/ath;->bIT:Z

    .line 38
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afX()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/ath;->bJp:Ljava/lang/String;

    .line 40
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afY()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife;->fI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/ath;->bJs:Ljava/lang/String;

    .line 41
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afZ()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife;->fI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/ath;->bJr:Ljava/lang/String;

    .line 42
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->aga()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife;->fI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/ath;->bJq:Ljava/lang/String;

    .line 44
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->agb()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife;->fI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/ath;->bJt:Ljava/lang/String;

    .line 45
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Ldef/bjo;->gM(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "settings_key_enable_left_drawer"

    sget-boolean v2, Ldef/ath;->bJv:Z

    .line 46
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Ldef/ath;->bJv:Z

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife;->aX:Landroid/app/Application;

    invoke-static {v0}, Ldef/bjo;->gM(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "settings_key_enable_game_btn"

    sget-boolean v2, Ldef/ath;->bJu:Z

    .line 49
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Ldef/ath;->bJu:Z

    .line 50
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->agc()Z

    move-result v0

    sput-boolean v0, Ldef/ath;->bJw:Z

    const-string v0, "DevelopAppLife"

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " isTestNoteHmtl = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->agc()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Ldef/ath;->bJw:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->age()I

    move-result v0

    sput v0, Ldef/atg;->bIL:I

    .line 54
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->agd()I

    move-result v0

    sput v0, Ldef/atg;->bIK:I

    const-string v0, "DevelopAppLife"

    .line 55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " SHORTCUT_MENU_ANIMATE_OUT_DURATION = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->age()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " SHORTCUT_MENU_ANIMATE_IN_DURATION "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    invoke-static {}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->afU()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/a;->agd()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 55
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
