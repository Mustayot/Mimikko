.class public final Ldef/apx;
.super Ljava/lang/Object;
.source "SDKDBOperation.java"


# instance fields
.field private b:Landroid/content/Context;

.field private bCC:Ldef/apn;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/apx;->b:Landroid/content/Context;

    iget-object p1, p0, Ldef/apx;->b:Landroid/content/Context;

    invoke-static {p1, p2}, Ldef/apx;->e(Landroid/content/Context;Z)Ldef/apn;

    move-result-object p1

    iput-object p1, p0, Ldef/apx;->bCC:Ldef/apn;

    return-void
.end method

.method private static e(Landroid/content/Context;Z)Ldef/apn;
    .locals 2

    :try_start_0
    new-instance v0, Ldef/apn;

    const-class v1, Ldef/apu;

    invoke-static {v1}, Ldef/apn;->V(Ljava/lang/Class;)Ldef/apm;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ldef/apn;-><init>(Landroid/content/Context;Ldef/apm;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    if-nez p1, :cond_0

    const-string p1, "SDKDB"

    const-string v0, "getDB"

    invoke-static {p0, p1, v0}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    :goto_1
    return-object v0
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldef/ast;",
            ">;"
        }
    .end annotation

    :try_start_0
    invoke-static {}, Ldef/ast;->g()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldef/apx;->bCC:Ldef/apn;

    const-class v2, Ldef/ast;

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Ldef/apn;->a(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final a(Ldef/ast;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Ldef/apx;->bCC:Ldef/apn;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/apx;->b:Landroid/content/Context;

    invoke-static {v0, v1}, Ldef/apx;->e(Landroid/content/Context;Z)Ldef/apn;

    move-result-object v0

    iput-object v0, p0, Ldef/apx;->bCC:Ldef/apn;

    :cond_1
    invoke-virtual {p1}, Ldef/ast;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/ast;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Ldef/apx;->bCC:Ldef/apn;

    const-class v3, Ldef/ast;

    invoke-virtual {v2, v0, v3}, Ldef/apn;->g(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/ast;

    invoke-virtual {v3, p1}, Ldef/ast;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    :goto_0
    if-eqz v1, :cond_5

    iget-object v1, p0, Ldef/apx;->bCC:Ldef/apn;

    invoke-virtual {v1, v0, p1}, Ldef/apn;->a(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_5
    return-void

    :cond_6
    :goto_1
    iget-object v0, p0, Ldef/apx;->bCC:Ldef/apn;

    invoke-virtual {v0, p1}, Ldef/apn;->a(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    const-string v0, "SDKDB"

    const-string v1, "insert"

    invoke-static {p1, v0, v1}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    return-void
.end method
