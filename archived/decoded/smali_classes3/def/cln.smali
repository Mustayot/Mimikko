.class public Ldef/cln;
.super Ljava/lang/Object;
.source "SkinCardViewManager.java"


# static fields
.field private static volatile egf:Ldef/cln;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {p1}, Ldef/clo;->hN(Landroid/content/Context;)Ldef/clo;

    move-result-object p1

    new-instance v0, Lskin/support/app/b;

    invoke-direct {v0}, Lskin/support/app/b;-><init>()V

    invoke-virtual {p1, v0}, Ldef/clo;->a(Lskin/support/app/e;)Ldef/clo;

    return-void
.end method

.method public static bba()Ldef/cln;
    .locals 1

    .line 26
    sget-object v0, Ldef/cln;->egf:Ldef/cln;

    return-object v0
.end method

.method public static hM(Landroid/content/Context;)Ldef/cln;
    .locals 2

    .line 15
    sget-object v0, Ldef/cln;->egf:Ldef/cln;

    if-nez v0, :cond_1

    .line 16
    const-class v0, Ldef/cln;

    monitor-enter v0

    .line 17
    :try_start_0
    sget-object v1, Ldef/cln;->egf:Ldef/cln;

    if-nez v1, :cond_0

    .line 18
    new-instance v1, Ldef/cln;

    invoke-direct {v1, p0}, Ldef/cln;-><init>(Landroid/content/Context;)V

    sput-object v1, Ldef/cln;->egf:Ldef/cln;

    .line 20
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 22
    :cond_1
    :goto_0
    sget-object p0, Ldef/cln;->egf:Ldef/cln;

    return-object p0
.end method
