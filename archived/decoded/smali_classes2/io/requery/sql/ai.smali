.class Lio/requery/sql/ai;
.super Ljava/lang/Object;
.source "LoggingListener.java"

# interfaces
.implements Lio/requery/sql/bj;
.implements Lio/requery/sql/w;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/sql/bj;",
        "Lio/requery/sql/w<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final bjE:Ljava/util/logging/Logger;

.field private final dJx:Ljava/util/logging/Level;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "requery"

    .line 29
    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sget-object v1, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;

    invoke-direct {p0, v0, v1}, Lio/requery/sql/ai;-><init>(Ljava/util/logging/Logger;Ljava/util/logging/Level;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/logging/Logger;Ljava/util/logging/Level;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    .line 34
    iput-object p2, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    return-void
.end method


# virtual methods
.method public a(Ljava/sql/Statement;)V
    .locals 2

    .line 109
    iget-object p1, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v0, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v1, "afterExecuteQuery"

    invoke-virtual {p1, v0, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/sql/Statement;I)V
    .locals 4

    .line 84
    iget-object p1, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v0, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v1, "afterExecuteUpdate {0}"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v3, 0x0

    aput-object p2, v2, v3

    invoke-virtual {p1, v0, v1, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a(Ljava/sql/Statement;Ljava/lang/String;)V
    .locals 5

    .line 89
    iget-object v0, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v1, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v2, "beforeExecuteUpdate {0} sql:\n{1})"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 p1, 0x1

    aput-object p2, v3, p1

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz p3, :cond_0

    .line 74
    invoke-virtual {p3}, Lio/requery/sql/f;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 75
    iget-object v3, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v4, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v5, "beforeExecuteUpdate {0} sql:\n{1} \n({2})"

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p1, v6, v1

    aput-object p2, v6, v0

    aput-object p3, v6, v2

    invoke-virtual {v3, v4, v5, v6}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 78
    :cond_0
    iget-object p3, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v3, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v4, "beforeExecuteUpdate {0} sql:\n{1}"

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    aput-object p2, v2, v0

    invoke-virtual {p3, v3, v4, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public a(Ljava/sql/Statement;[I)V
    .locals 1

    .line 94
    iget-object p1, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object p2, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v0, "afterExecuteBatchUpdate"

    invoke-virtual {p1, p2, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz p3, :cond_0

    .line 99
    invoke-virtual {p3}, Lio/requery/sql/f;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 100
    iget-object v3, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v4, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v5, "beforeExecuteQuery {0} sql:\n{1} \n({2})"

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p1, v6, v1

    aput-object p2, v6, v0

    aput-object p3, v6, v2

    invoke-virtual {v3, v4, v5, v6}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 103
    :cond_0
    iget-object p3, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v3, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v4, "beforeExecuteQuery {0} sql:\n{1}"

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    aput-object p2, v2, v0

    invoke-virtual {p3, v3, v4, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public bA(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v1, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v2, "preDelete {0}"

    invoke-virtual {v0, v1, v2, p1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public bB(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v1, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v2, "preUpdate {0}"

    invoke-virtual {v0, v1, v2, p1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public bv(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v1, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v2, "postLoad {0}"

    invoke-virtual {v0, v1, v2, p1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public bw(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v1, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v2, "postInsert {0}"

    invoke-virtual {v0, v1, v2, p1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public bx(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v1, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v2, "postDelete {0}"

    invoke-virtual {v0, v1, v2, p1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public by(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v1, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v2, "postUpdate {0}"

    invoke-virtual {v0, v1, v2, p1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public bz(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lio/requery/sql/ai;->bjE:Ljava/util/logging/Logger;

    iget-object v1, p0, Lio/requery/sql/ai;->dJx:Ljava/util/logging/Level;

    const-string v2, "preInsert {0}"

    invoke-virtual {v0, v1, v2, p1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
