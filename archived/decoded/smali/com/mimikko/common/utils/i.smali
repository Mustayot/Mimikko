.class public Lcom/mimikko/common/utils/i;
.super Ljava/lang/Object;
.source "SystemAlarmUtils.java"


# static fields
.field private static bMj:Landroid/os/Vibrator;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static XS()V
    .locals 1

    .line 26
    sget-object v0, Lcom/mimikko/common/utils/i;->bMj:Landroid/os/Vibrator;

    if-eqz v0, :cond_0

    .line 27
    sget-object v0, Lcom/mimikko/common/utils/i;->bMj:Landroid/os/Vibrator;

    invoke-virtual {v0}, Landroid/os/Vibrator;->cancel()V

    :cond_0
    return-void
.end method

.method public static declared-synchronized cw(Landroid/content/Context;)V
    .locals 3

    const-class v0, Lcom/mimikko/common/utils/i;

    monitor-enter v0

    :try_start_0
    const-string v1, "vibrator"

    .line 20
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Vibrator;

    sput-object p0, Lcom/mimikko/common/utils/i;->bMj:Landroid/os/Vibrator;

    const/4 p0, 0x2

    .line 21
    new-array p0, p0, [J

    fill-array-data p0, :array_0

    .line 22
    sget-object v1, Lcom/mimikko/common/utils/i;->bMj:Landroid/os/Vibrator;

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/os/Vibrator;->vibrate([JI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    .line 19
    monitor-exit v0

    throw p0

    :array_0
    .array-data 8
        0x3e8
        0x7d0
    .end array-data
.end method
