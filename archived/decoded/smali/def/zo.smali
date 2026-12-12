.class public final Ldef/zo;
.super Ldef/zk;
.source "CnCityDict.java"


# static fields
.field static volatile aTf:Ldef/zo;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Ldef/zk;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static bq(Landroid/content/Context;)Ldef/zo;
    .locals 2

    if-eqz p0, :cond_2

    .line 27
    sget-object v0, Ldef/zo;->aTf:Ldef/zo;

    if-nez v0, :cond_1

    .line 28
    const-class v0, Ldef/zo;

    monitor-enter v0

    .line 29
    :try_start_0
    sget-object v1, Ldef/zo;->aTf:Ldef/zo;

    if-nez v1, :cond_0

    .line 30
    new-instance v1, Ldef/zo;

    invoke-direct {v1, p0}, Ldef/zo;-><init>(Landroid/content/Context;)V

    sput-object v1, Ldef/zo;->aTf:Ldef/zo;

    .line 32
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 34
    :cond_1
    :goto_0
    sget-object p0, Ldef/zo;->aTf:Ldef/zo;

    return-object p0

    .line 25
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "context == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method protected Ha()Ljava/lang/String;
    .locals 1

    const-string v0, "cncity.txt"

    return-object v0
.end method
