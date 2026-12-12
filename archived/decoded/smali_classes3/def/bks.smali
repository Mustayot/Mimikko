.class public Ldef/bks;
.super Ljava/lang/Object;
.source "WakeLockUtil.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "WakeLockUtil"

.field public static final ddL:Z = true

.field private static ddM:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static axi()V
    .locals 2

    const-string v0, "WakeLockUtil"

    const-string v1, "releaseWakeLock"

    .line 32
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    sget-object v0, Ldef/bks;->ddM:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_1

    .line 34
    sget-object v0, Ldef/bks;->ddM:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 36
    :try_start_0
    sget-object v0, Ldef/bks;->ddM:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 38
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_0
    :goto_0
    const/4 v0, 0x0

    .line 41
    sput-object v0, Ldef/bks;->ddM:Landroid/os/PowerManager$WakeLock;

    :cond_1
    return-void
.end method

.method public static gT(Landroid/content/Context;)V
    .locals 2

    const-string v0, "WakeLockUtil"

    const-string v1, "acquireWakeLock"

    .line 20
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    sget-object v0, Ldef/bks;->ddM:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_0

    const-string v0, "power"

    .line 22
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    const v0, 0x20000001

    const-string v1, "HEMSService"

    .line 23
    invoke-virtual {p0, v0, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    sput-object p0, Ldef/bks;->ddM:Landroid/os/PowerManager$WakeLock;

    .line 24
    sget-object p0, Ldef/bks;->ddM:Landroid/os/PowerManager$WakeLock;

    if-eqz p0, :cond_0

    .line 25
    sget-object p0, Ldef/bks;->ddM:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    :cond_0
    return-void
.end method

.method public static gU(Landroid/content/Context;)V
    .locals 1

    const-string v0, "power"

    .line 46
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 47
    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 49
    invoke-static {}, Ldef/bks;->axi()V

    goto :goto_0

    .line 51
    :cond_0
    invoke-static {p0}, Ldef/bks;->gT(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method public static gV(Landroid/content/Context;)Z
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "power"

    .line 62
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 63
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    if-eqz v0, :cond_0

    .line 65
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
