.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;
.super Ljava/lang/Object;
.source "LauncherSettingMaster.java"


# static fields
.field private static volatile cek:Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;


# instance fields
.field private cej:Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static agf()Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;
    .locals 2

    .line 27
    sget-object v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->cek:Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;

    if-nez v0, :cond_1

    .line 28
    const-class v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;

    monitor-enter v0

    .line 29
    :try_start_0
    sget-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->cek:Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;

    if-nez v1, :cond_0

    .line 30
    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;-><init>()V

    sput-object v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->cek:Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;

    .line 32
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 34
    :cond_1
    :goto_0
    sget-object v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->cek:Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;

    return-object v0
.end method


# virtual methods
.method public agg()Ljava/lang/String;
    .locals 1

    .line 38
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->agh()Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "IMimikkoAppListService == null"

    .line 40
    invoke-static {v0}, Ldef/bjm;->e(Ljava/lang/String;)V

    const-string v0, ""

    return-object v0

    .line 43
    :cond_0
    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;->getAppIconPerRow()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public agh()Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->cej:Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;

    if-nez v0, :cond_0

    .line 84
    const-class v0, Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;

    invoke-static {v0}, Ldef/bhj;->ac(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->cej:Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->cej:Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;

    return-object v0
.end method

.method public dL(Landroid/content/Context;)I
    .locals 2

    const-string v0, "settings_key_dock_bar"

    const/4 v1, 0x0

    .line 90
    invoke-static {p1, v0, v1}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public kI(I)V
    .locals 1

    .line 47
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->agh()Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "IMimikkoAppListService == null"

    .line 49
    invoke-static {p1}, Ldef/bjm;->e(Ljava/lang/String;)V

    return-void

    .line 52
    :cond_0
    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;->setAppIconsPerRow(I)V

    return-void
.end method

.method public kJ(I)V
    .locals 1

    .line 56
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->agh()Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "IMimikkoAppListService == null"

    .line 58
    invoke-static {p1}, Ldef/bjm;->e(Ljava/lang/String;)V

    return-void

    .line 61
    :cond_0
    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;->setAppListIconTextColor(I)V

    return-void
.end method

.method public setAppListTextSize(I)V
    .locals 1

    .line 65
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->agh()Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "IMimikkoAppListService == null"

    .line 67
    invoke-static {p1}, Ldef/bjm;->e(Ljava/lang/String;)V

    return-void

    .line 70
    :cond_0
    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;->setAppListTextSize(I)V

    return-void
.end method

.method public setRowsPerPage(I)V
    .locals 1

    .line 74
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->agh()Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "IMimikkoAppListService == null"

    .line 76
    invoke-static {p1}, Ldef/bjm;->e(Ljava/lang/String;)V

    return-void

    .line 79
    :cond_0
    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService;->setRowsPerPage(I)V

    return-void
.end method

.method public t(Landroid/content/Context;I)V
    .locals 1

    const-string v0, "settings_key_dock_bar"

    .line 94
    invoke-static {p1, v0, p2}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    .line 95
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "changed_hotseat_drawable"

    invoke-static {p1, p2}, Lcom/mimikko/common/settings/a;->a(Landroid/content/ContentResolver;Ljava/lang/String;)Landroid/os/Bundle;

    return-void
.end method
