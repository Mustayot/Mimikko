.class final Ldef/aqg;
.super Ljava/lang/Object;
.source "DexFileManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Landroid/content/Context;

.field private synthetic b:Ljava/lang/String;

.field private synthetic c:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Ldef/aqg;->a:Landroid/content/Context;

    iput-object p2, p0, Ldef/aqg;->b:Ljava/lang/String;

    iput-object p3, p0, Ldef/aqg;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    :try_start_0
    new-instance v0, Ldef/apn;

    iget-object v1, p0, Ldef/aqg;->a:Landroid/content/Context;

    invoke-static {}, Ldef/aqk;->VN()Ldef/aqk;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ldef/apn;-><init>(Landroid/content/Context;Ldef/apm;)V

    iget-object v1, p0, Ldef/aqg;->b:Ljava/lang/String;

    invoke-static {v1}, Ldef/aql;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Ldef/aql;

    invoke-virtual {v0, v1, v2}, Ldef/apn;->g(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/aql;

    invoke-virtual {v2}, Ldef/aql;->d()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ldef/aqg;->c:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ldef/aql;->a()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ldef/aqg;->a:Landroid/content/Context;

    invoke-static {v3, v0, v2}, Ldef/aqb;->c(Landroid/content/Context;Ldef/apn;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    const-string v1, "FileManager"

    const-string v2, "clearUnSuitableV"

    invoke-static {v0, v1, v2}, Ldef/atb;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
