.class abstract Lio/requery/sql/as;
.super Ljava/lang/Object;
.source "PreparedQueryOperation.java"


# instance fields
.field final dJE:Lio/requery/sql/bb;

.field private final dJF:Lio/requery/sql/ad;

.field private final model:Lio/requery/meta/f;


# direct methods
.method constructor <init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lio/requery/sql/as;->dJE:Lio/requery/sql/bb;

    .line 44
    iput-object p2, p0, Lio/requery/sql/as;->dJF:Lio/requery/sql/ad;

    .line 45
    invoke-interface {p1}, Lio/requery/sql/bb;->aJK()Lio/requery/meta/f;

    move-result-object p1

    iput-object p1, p0, Lio/requery/sql/as;->model:Lio/requery/meta/f;

    return-void
.end method


# virtual methods
.method a(Ljava/lang/String;Ljava/sql/Connection;)Ljava/sql/PreparedStatement;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lio/requery/sql/as;->dJF:Lio/requery/sql/ad;

    if-eqz v0, :cond_1

    .line 51
    iget-object v0, p0, Lio/requery/sql/as;->dJE:Lio/requery/sql/bb;

    invoke-interface {v0}, Lio/requery/sql/bb;->aJL()Lio/requery/sql/aq;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/aq;->aKA()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 52
    iget-object v0, p0, Lio/requery/sql/as;->dJF:Lio/requery/sql/ad;

    invoke-interface {v0}, Lio/requery/sql/ad;->aKq()[Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-interface {p2, p1, v0}, Ljava/sql/Connection;->prepareStatement(Ljava/lang/String;[Ljava/lang/String;)Ljava/sql/PreparedStatement;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 55
    invoke-interface {p2, p1, v0}, Ljava/sql/Connection;->prepareStatement(Ljava/lang/String;I)Ljava/sql/PreparedStatement;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    .line 58
    invoke-interface {p2, p1, v0}, Ljava/sql/Connection;->prepareStatement(Ljava/lang/String;I)Ljava/sql/PreparedStatement;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method a(ILjava/sql/Statement;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lio/requery/sql/as;->dJF:Lio/requery/sql/ad;

    if-eqz v0, :cond_2

    .line 94
    invoke-interface {p2}, Ljava/sql/Statement;->getGeneratedKeys()Ljava/sql/ResultSet;

    move-result-object p2

    const/4 v0, 0x0

    .line 95
    :try_start_0
    iget-object v1, p0, Lio/requery/sql/as;->dJF:Lio/requery/sql/ad;

    invoke-interface {v1, p1, p2}, Lio/requery/sql/ad;->a(ILjava/sql/ResultSet;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_2

    .line 96
    invoke-interface {p2}, Ljava/sql/ResultSet;->close()V

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v0, p1

    .line 94
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    if-eqz p2, :cond_1

    if-eqz v0, :cond_0

    .line 96
    :try_start_2
    invoke-interface {p2}, Ljava/sql/ResultSet;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p2

    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_0
    invoke-interface {p2}, Ljava/sql/ResultSet;->close()V

    :cond_1
    :goto_1
    throw p1

    :cond_2
    :goto_2
    return-void
.end method

.method a(Ljava/sql/PreparedStatement;Lio/requery/sql/f;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 66
    :goto_0
    invoke-virtual {p2}, Lio/requery/sql/f;->count()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 67
    invoke-virtual {p2, v0}, Lio/requery/sql/f;->qK(I)Lio/requery/query/l;

    move-result-object v1

    .line 68
    invoke-virtual {p2, v0}, Lio/requery/sql/f;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    .line 69
    instance-of v3, v1, Lio/requery/meta/a;

    if-eqz v3, :cond_0

    .line 70
    move-object v3, v1

    check-cast v3, Lio/requery/meta/a;

    .line 71
    invoke-interface {v3}, Lio/requery/meta/a;->aGO()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 73
    invoke-static {v2, v3}, Lio/requery/sql/a;->a(Ljava/lang/Object;Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v2

    :cond_0
    if-nez v2, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    .line 76
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    :goto_1
    if-eqz v3, :cond_2

    .line 79
    iget-object v4, p0, Lio/requery/sql/as;->model:Lio/requery/meta/f;

    invoke-interface {v4, v3}, Lio/requery/meta/f;->aq(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 80
    iget-object v4, p0, Lio/requery/sql/as;->model:Lio/requery/meta/f;

    invoke-interface {v4, v3}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v3

    .line 81
    invoke-interface {v3}, Lio/requery/meta/r;->aHf()Lio/requery/meta/a;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 83
    invoke-interface {v3}, Lio/requery/meta/a;->aGJ()Lio/requery/proxy/y;

    move-result-object v1

    invoke-interface {v1, v2}, Lio/requery/proxy/y;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 84
    move-object v1, v3

    check-cast v1, Lio/requery/query/l;

    .line 88
    :cond_2
    iget-object v3, p0, Lio/requery/sql/as;->dJE:Lio/requery/sql/bb;

    invoke-interface {v3}, Lio/requery/sql/bb;->aJJ()Lio/requery/sql/ak;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    invoke-interface {v3, v1, p1, v0, v2}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/PreparedStatement;ILjava/lang/Object;)V

    goto :goto_0

    :cond_3
    return-void
.end method
