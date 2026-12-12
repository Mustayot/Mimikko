.class public final Ldef/apv;
.super Ljava/lang/Object;
.source "LogDBOperation.java"


# instance fields
.field private bCC:Ldef/apn;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_0
    new-instance v0, Ldef/apn;

    const-class v1, Ldef/apu;

    invoke-static {v1}, Ldef/apn;->V(Ljava/lang/Class;)Ldef/apm;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ldef/apn;-><init>(Landroid/content/Context;Ldef/apm;)V

    iput-object v0, p0, Ldef/apv;->bCC:Ldef/apn;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private i(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Ldef/apw;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Ldef/apw;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Ldef/apv;->bCC:Ldef/apn;

    invoke-virtual {v0, p1, p2}, Ldef/apn;->f(Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public final a(Ldef/apw;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Ldef/apw;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/apw;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldef/apv;->bCC:Ldef/apn;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Ldef/apn;->a(Ljava/lang/String;Ljava/lang/Class;Z)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/apw;

    invoke-virtual {p1}, Ldef/apw;->a()I

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {v1}, Ldef/apw;->c()I

    move-result p1

    add-int/2addr p1, v3

    invoke-virtual {v1, p1}, Ldef/apw;->b(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {v1, v2}, Ldef/apw;->b(I)V

    :goto_0
    iget-object p1, p0, Ldef/apv;->bCC:Ldef/apn;

    invoke-virtual {p1, v0, v1, v3}, Ldef/apn;->a(Ljava/lang/String;Ljava/lang/Object;Z)V

    return-void

    :cond_3
    :goto_1
    iget-object v0, p0, Ldef/apv;->bCC:Ldef/apn;

    invoke-virtual {v0, p1, v3}, Ldef/apn;->a(Ljava/lang/Object;Z)V

    return-void
.end method

.method public final b(Ldef/apw;)V
    .locals 2

    :try_start_0
    invoke-virtual {p1}, Ldef/apw;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/apw;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ldef/apv;->bCC:Ldef/apn;

    invoke-virtual {v1, v0, p1}, Ldef/apn;->a(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "LogDB"

    const-string v1, "updateLogInfo"

    invoke-static {p1, v0, v1}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final f(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Ldef/apw;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    invoke-direct {p0, p1, p2}, Ldef/apv;->i(Ljava/lang/String;Ljava/lang/Class;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string p2, "LogDB"

    const-string v0, "delLog"

    invoke-static {p1, p2, v0}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final g(ILjava/lang/Class;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Class<",
            "+",
            "Ldef/apw;",
            ">;)",
            "Ljava/util/List<",
            "+",
            "Ldef/apw;",
            ">;"
        }
    .end annotation

    :try_start_0
    invoke-static {p1}, Ldef/apw;->iV(I)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Ldef/apv;->bCC:Ldef/apn;

    invoke-virtual {v0, p1, p2}, Ldef/apn;->g(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "LogDB"

    const-string v0, "ByState"

    invoke-static {p1, p2, v0}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public final h(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Ldef/apw;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    invoke-direct {p0, p1, p2}, Ldef/apv;->i(Ljava/lang/String;Ljava/lang/Class;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
