.class Lio/requery/sql/at;
.super Ljava/lang/Object;
.source "PreparedStatementCache.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/requery/sql/at$a;
    }
.end annotation


# instance fields
.field private closed:Z

.field private final dJG:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/sql/PreparedStatement;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(I)V
    .locals 7

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v6, Lio/requery/sql/at$1;

    const/high16 v3, 0x3f400000    # 0.75f

    const/4 v4, 0x1

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lio/requery/sql/at$1;-><init>(Lio/requery/sql/at;IFZI)V

    iput-object v6, p0, Lio/requery/sql/at;->dJG:Ljava/util/LinkedHashMap;

    return-void
.end method

.method static synthetic a(Lio/requery/sql/at;)Ljava/util/LinkedHashMap;
    .locals 0

    .line 30
    iget-object p0, p0, Lio/requery/sql/at;->dJG:Ljava/util/LinkedHashMap;

    return-object p0
.end method

.method static synthetic a(Lio/requery/sql/at;Ljava/sql/PreparedStatement;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lio/requery/sql/at;->b(Ljava/sql/PreparedStatement;)V

    return-void
.end method

.method private b(Ljava/sql/PreparedStatement;)V
    .locals 1

    .line 116
    :try_start_0
    invoke-interface {p1}, Ljava/sql/PreparedStatement;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 117
    instance-of v0, p1, Lio/requery/sql/at$a;

    if-eqz v0, :cond_0

    .line 118
    check-cast p1, Lio/requery/sql/at$a;

    .line 119
    invoke-virtual {p1}, Lio/requery/sql/at$a;->aKJ()V
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 123
    invoke-virtual {p1}, Ljava/sql/SQLException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/sql/PreparedStatement;)Ljava/sql/PreparedStatement;
    .locals 2

    .line 88
    instance-of v0, p2, Lio/requery/sql/at$a;

    if-nez v0, :cond_0

    .line 89
    new-instance v0, Lio/requery/sql/at$a;

    invoke-direct {v0, p0, p1, p2}, Lio/requery/sql/at$a;-><init>(Lio/requery/sql/at;Ljava/lang/String;Ljava/sql/PreparedStatement;)V

    move-object p2, v0

    .line 91
    :cond_0
    iget-object v0, p0, Lio/requery/sql/at;->dJG:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 92
    :try_start_0
    iget-boolean v1, p0, Lio/requery/sql/at;->closed:Z

    if-eqz v1, :cond_1

    const/4 p1, 0x0

    .line 93
    monitor-exit v0

    return-object p1

    .line 95
    :cond_1
    iget-object v1, p0, Lio/requery/sql/at;->dJG:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    monitor-exit v0

    return-object p2

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public close()V
    .locals 3

    .line 102
    iget-object v0, p0, Lio/requery/sql/at;->dJG:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 103
    :try_start_0
    iget-boolean v1, p0, Lio/requery/sql/at;->closed:Z

    if-eqz v1, :cond_0

    .line 104
    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 106
    iput-boolean v1, p0, Lio/requery/sql/at;->closed:Z

    .line 107
    iget-object v1, p0, Lio/requery/sql/at;->dJG:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/sql/PreparedStatement;

    .line 108
    invoke-direct {p0, v2}, Lio/requery/sql/at;->b(Ljava/sql/PreparedStatement;)V

    goto :goto_0

    .line 110
    :cond_1
    iget-object v1, p0, Lio/requery/sql/at;->dJG:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    .line 111
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public mC(Ljava/lang/String;)Ljava/sql/PreparedStatement;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lio/requery/sql/at;->dJG:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 76
    :try_start_0
    iget-boolean v1, p0, Lio/requery/sql/at;->closed:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 77
    monitor-exit v0

    return-object v2

    .line 79
    :cond_0
    iget-object v1, p0, Lio/requery/sql/at;->dJG:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/sql/PreparedStatement;

    if-eqz p1, :cond_1

    .line 80
    invoke-interface {p1}, Ljava/sql/PreparedStatement;->isClosed()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 81
    monitor-exit v0

    return-object v2

    .line 83
    :cond_1
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 84
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
