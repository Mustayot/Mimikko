.class public final Ldef/apy;
.super Ljava/lang/Object;
.source "UpdateLogDBOperation.java"


# instance fields
.field private b:Landroid/content/Context;

.field private bCC:Ldef/apn;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/apy;->b:Landroid/content/Context;

    iget-object p1, p0, Ldef/apy;->b:Landroid/content/Context;

    invoke-static {p1}, Ldef/apy;->bO(Landroid/content/Context;)Ldef/apn;

    move-result-object p1

    iput-object p1, p0, Ldef/apy;->bCC:Ldef/apn;

    return-void
.end method

.method private static bO(Landroid/content/Context;)Ldef/apn;
    .locals 2

    :try_start_0
    new-instance v0, Ldef/apn;

    const-class v1, Ldef/apu;

    invoke-static {v1}, Ldef/apn;->V(Ljava/lang/Class;)Ldef/apm;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/apn;-><init>(Landroid/content/Context;Ldef/apm;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string v0, "UpdateLogDB"

    const-string v1, "getDB"

    invoke-static {p0, v0, v1}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method


# virtual methods
.method public final VK()Ldef/apz;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldef/apy;->bCC:Ldef/apn;

    if-nez v1, :cond_0

    iget-object v1, p0, Ldef/apy;->b:Landroid/content/Context;

    invoke-static {v1}, Ldef/apy;->bO(Landroid/content/Context;)Ldef/apn;

    move-result-object v1

    iput-object v1, p0, Ldef/apy;->bCC:Ldef/apn;

    :cond_0
    const-string v1, "1=1"

    iget-object v2, p0, Ldef/apy;->bCC:Ldef/apn;

    const-class v3, Ldef/apz;

    invoke-virtual {v2, v1, v3}, Ldef/apn;->g(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/apz;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "UpdateLogDB"

    const-string v3, "getUpdateLog"

    invoke-static {v1, v2, v3}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-object v0
.end method

.method public final a(Ldef/apz;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Ldef/apy;->bCC:Ldef/apn;

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/apy;->b:Landroid/content/Context;

    invoke-static {v0}, Ldef/apy;->bO(Landroid/content/Context;)Ldef/apn;

    move-result-object v0

    iput-object v0, p0, Ldef/apy;->bCC:Ldef/apn;

    :cond_1
    const-string v0, "1=1"

    iget-object v1, p0, Ldef/apy;->bCC:Ldef/apn;

    const-class v2, Ldef/apz;

    invoke-virtual {v1, v0, v2}, Ldef/apn;->g(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    iget-object v1, p0, Ldef/apy;->bCC:Ldef/apn;

    invoke-virtual {v1, v0, p1}, Ldef/apn;->a(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_3
    :goto_0
    iget-object v0, p0, Ldef/apy;->bCC:Ldef/apn;

    invoke-virtual {v0, p1}, Ldef/apn;->a(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    const-string v0, "UpdateLogDB"

    const-string v1, "updateLog"

    invoke-static {p1, v0, v1}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
