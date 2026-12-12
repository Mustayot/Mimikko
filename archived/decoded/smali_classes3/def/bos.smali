.class public Ldef/bos;
.super Ljava/lang/Object;
.source "LoggingListener.java"

# interfaces
.implements Lio/requery/proxy/r;
.implements Lio/requery/proxy/s;
.implements Lio/requery/proxy/t;
.implements Lio/requery/proxy/u;
.implements Lio/requery/proxy/v;
.implements Lio/requery/proxy/w;
.implements Lio/requery/proxy/x;
.implements Lio/requery/sql/bj;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/proxy/r<",
        "Ljava/lang/Object;",
        ">;",
        "Lio/requery/proxy/s<",
        "Ljava/lang/Object;",
        ">;",
        "Lio/requery/proxy/t<",
        "Ljava/lang/Object;",
        ">;",
        "Lio/requery/proxy/u<",
        "Ljava/lang/Object;",
        ">;",
        "Lio/requery/proxy/v<",
        "Ljava/lang/Object;",
        ">;",
        "Lio/requery/proxy/w<",
        "Ljava/lang/Object;",
        ">;",
        "Lio/requery/proxy/x<",
        "Ljava/lang/Object;",
        ">;",
        "Lio/requery/sql/bj;"
    }
.end annotation


# instance fields
.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "requery"

    .line 44
    invoke-direct {p0, v0}, Ldef/bos;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Ldef/bos;->tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Ljava/sql/Statement;)V
    .locals 1

    .line 113
    iget-object p1, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string v0, "afterExecuteQuery"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public a(Ljava/sql/Statement;I)V
    .locals 3

    .line 93
    iget-object p1, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string v0, "afterExecuteUpdate %d"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public a(Ljava/sql/Statement;Ljava/lang/String;)V
    .locals 3

    .line 98
    iget-object p1, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string v0, "beforeExecuteUpdate sql: %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public a(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V
    .locals 2

    .line 88
    iget-object p1, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string p3, "beforeExecuteUpdate sql: %s"

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-static {p3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public a(Ljava/sql/Statement;[I)V
    .locals 0

    .line 103
    iget-object p1, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string p2, "afterExecuteBatchUpdate"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public b(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V
    .locals 2

    .line 108
    iget-object p1, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string p3, "beforeExecuteQuery sql: %s"

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-static {p3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bA(Ljava/lang/Object;)V
    .locals 4

    .line 78
    iget-object v0, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string v1, "preDelete %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bB(Ljava/lang/Object;)V
    .locals 4

    .line 83
    iget-object v0, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string v1, "preUpdate %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bv(Ljava/lang/Object;)V
    .locals 4

    .line 53
    iget-object v0, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string v1, "postLoad %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bw(Ljava/lang/Object;)V
    .locals 4

    .line 58
    iget-object v0, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string v1, "postInsert %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bx(Ljava/lang/Object;)V
    .locals 4

    .line 63
    iget-object v0, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string v1, "postDelete %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public by(Ljava/lang/Object;)V
    .locals 4

    .line 68
    iget-object v0, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string v1, "postUpdate %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bz(Ljava/lang/Object;)V
    .locals 4

    .line 73
    iget-object v0, p0, Ldef/bos;->tag:Ljava/lang/String;

    const-string v1, "preInsert %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
