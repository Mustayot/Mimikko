.class public Ldef/cmb;
.super Ljava/lang/Object;
.source "SkinMaterialManager.java"


# static fields
.field private static volatile ehr:Ldef/cmb;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    invoke-static {p1}, Ldef/clo;->hN(Landroid/content/Context;)Ldef/clo;

    move-result-object p1

    new-instance v0, Ldef/cmc;

    invoke-direct {v0}, Ldef/cmc;-><init>()V

    invoke-virtual {p1, v0}, Ldef/clo;->a(Lskin/support/app/e;)Ldef/clo;

    return-void
.end method

.method public static bbW()Ldef/cmb;
    .locals 1

    .line 27
    sget-object v0, Ldef/cmb;->ehr:Ldef/cmb;

    return-object v0
.end method

.method public static ia(Landroid/content/Context;)Ldef/cmb;
    .locals 2

    .line 16
    sget-object v0, Ldef/cmb;->ehr:Ldef/cmb;

    if-nez v0, :cond_1

    .line 17
    const-class v0, Ldef/cmb;

    monitor-enter v0

    .line 18
    :try_start_0
    sget-object v1, Ldef/cmb;->ehr:Ldef/cmb;

    if-nez v1, :cond_0

    .line 19
    new-instance v1, Ldef/cmb;

    invoke-direct {v1, p0}, Ldef/cmb;-><init>(Landroid/content/Context;)V

    sput-object v1, Ldef/cmb;->ehr:Ldef/cmb;

    .line 21
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 23
    :cond_1
    :goto_0
    sget-object p0, Ldef/cmb;->ehr:Ldef/cmb;

    return-object p0
.end method
