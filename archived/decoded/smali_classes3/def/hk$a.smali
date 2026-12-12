.class public final Ldef/hk$a;
.super Ldef/aah;
.source "LauncherLogExtensions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field private static volatile akC:[Ldef/hk$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ldef/aah;-><init>()V

    .line 26
    invoke-virtual {p0}, Ldef/hk$a;->sF()Ldef/hk$a;

    return-void
.end method

.method public static g(Ldef/zy;)Ldef/hk$a;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    new-instance v0, Ldef/hk$a;

    invoke-direct {v0}, Ldef/hk$a;-><init>()V

    invoke-virtual {v0, p0}, Ldef/hk$a;->f(Ldef/zy;)Ldef/hk$a;

    move-result-object p0

    return-object p0
.end method

.method public static j([B)Ldef/hk$a;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/aaf;
        }
    .end annotation

    .line 55
    new-instance v0, Ldef/hk$a;

    invoke-direct {v0}, Ldef/hk$a;-><init>()V

    invoke-static {v0, p0}, Ldef/aah;->a(Ldef/aah;[B)Ldef/aah;

    move-result-object p0

    check-cast p0, Ldef/hk$a;

    return-object p0
.end method

.method public static sE()[Ldef/hk$a;
    .locals 2

    .line 14
    sget-object v0, Ldef/hk$a;->akC:[Ldef/hk$a;

    if-nez v0, :cond_1

    .line 15
    sget-object v0, Ldef/aae;->aZP:Ljava/lang/Object;

    monitor-enter v0

    .line 17
    :try_start_0
    sget-object v1, Ldef/hk$a;->akC:[Ldef/hk$a;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 18
    new-array v1, v1, [Ldef/hk$a;

    sput-object v1, Ldef/hk$a;->akC:[Ldef/hk$a;

    .line 20
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 22
    :cond_1
    :goto_0
    sget-object v0, Ldef/hk$a;->akC:[Ldef/hk$a;

    return-object v0
.end method


# virtual methods
.method public synthetic c(Ldef/zy;)Ldef/aah;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 8
    invoke-virtual {p0, p1}, Ldef/hk$a;->f(Ldef/zy;)Ldef/hk$a;

    move-result-object p1

    return-object p1
.end method

.method public f(Ldef/zy;)Ldef/hk$a;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    :cond_0
    invoke-virtual {p1}, Ldef/zy;->IR()I

    move-result v0

    if-eqz v0, :cond_1

    .line 44
    invoke-static {p1, v0}, Ldef/aak;->b(Ldef/zy;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :cond_1
    return-object p0
.end method

.method public sF()Ldef/hk$a;
    .locals 1

    const/4 v0, -0x1

    .line 30
    iput v0, p0, Ldef/hk$a;->aZR:I

    return-object p0
.end method
