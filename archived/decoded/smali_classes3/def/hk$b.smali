.class public final Ldef/hk$b;
.super Ldef/aah;
.source "LauncherLogExtensions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# static fields
.field private static volatile akD:[Ldef/hk$b;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 82
    invoke-direct {p0}, Ldef/aah;-><init>()V

    .line 83
    invoke-virtual {p0}, Ldef/hk$b;->sH()Ldef/hk$b;

    return-void
.end method

.method public static i(Ldef/zy;)Ldef/hk$b;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    new-instance v0, Ldef/hk$b;

    invoke-direct {v0}, Ldef/hk$b;-><init>()V

    invoke-virtual {v0, p0}, Ldef/hk$b;->h(Ldef/zy;)Ldef/hk$b;

    move-result-object p0

    return-object p0
.end method

.method public static k([B)Ldef/hk$b;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/aaf;
        }
    .end annotation

    .line 112
    new-instance v0, Ldef/hk$b;

    invoke-direct {v0}, Ldef/hk$b;-><init>()V

    invoke-static {v0, p0}, Ldef/aah;->a(Ldef/aah;[B)Ldef/aah;

    move-result-object p0

    check-cast p0, Ldef/hk$b;

    return-object p0
.end method

.method public static sG()[Ldef/hk$b;
    .locals 2

    .line 71
    sget-object v0, Ldef/hk$b;->akD:[Ldef/hk$b;

    if-nez v0, :cond_1

    .line 72
    sget-object v0, Ldef/aae;->aZP:Ljava/lang/Object;

    monitor-enter v0

    .line 74
    :try_start_0
    sget-object v1, Ldef/hk$b;->akD:[Ldef/hk$b;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 75
    new-array v1, v1, [Ldef/hk$b;

    sput-object v1, Ldef/hk$b;->akD:[Ldef/hk$b;

    .line 77
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 79
    :cond_1
    :goto_0
    sget-object v0, Ldef/hk$b;->akD:[Ldef/hk$b;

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

    .line 65
    invoke-virtual {p0, p1}, Ldef/hk$b;->h(Ldef/zy;)Ldef/hk$b;

    move-result-object p1

    return-object p1
.end method

.method public h(Ldef/zy;)Ldef/hk$b;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    :cond_0
    invoke-virtual {p1}, Ldef/zy;->IR()I

    move-result v0

    if-eqz v0, :cond_1

    .line 101
    invoke-static {p1, v0}, Ldef/aak;->b(Ldef/zy;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :cond_1
    return-object p0
.end method

.method public sH()Ldef/hk$b;
    .locals 1

    const/4 v0, -0x1

    .line 87
    iput v0, p0, Ldef/hk$b;->aZR:I

    return-object p0
.end method
