.class public Lio/requery/sql/az;
.super Ljava/lang/Object;
.source "ResultSetIterator.java"

# interfaces
.implements Lio/requery/util/d;
.implements Lio/requery/util/h;
.implements Ljava/sql/Wrapper;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/util/d<",
        "TE;>;",
        "Lio/requery/util/h<",
        "TE;>;",
        "Ljava/sql/Wrapper;"
    }
.end annotation


# instance fields
.field private closed:Z

.field private final dGK:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final dJT:Z

.field private final dJU:Z

.field private dJV:Z

.field private final dJh:Lio/requery/sql/ay;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/ay<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final dJi:Ljava/sql/ResultSet;

.field private position:I


# direct methods
.method constructor <init>(Lio/requery/sql/ay;Ljava/sql/ResultSet;Ljava/util/Set;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/ay<",
            "TE;>;",
            "Ljava/sql/ResultSet;",
            "Ljava/util/Set<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;ZZ)V"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/sql/ay;

    iput-object p1, p0, Lio/requery/sql/az;->dJh:Lio/requery/sql/ay;

    .line 58
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/sql/ResultSet;

    iput-object p1, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    .line 59
    iput-object p3, p0, Lio/requery/sql/az;->dGK:Ljava/util/Set;

    .line 60
    iput-boolean p4, p0, Lio/requery/sql/az;->dJT:Z

    .line 61
    iput-boolean p5, p0, Lio/requery/sql/az;->dJU:Z

    return-void
.end method

.method private static a(Ljava/lang/AutoCloseable;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 187
    :try_start_0
    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 4

    .line 158
    iget-object v0, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    monitor-enter v0

    .line 159
    :try_start_0
    iget-boolean v1, p0, Lio/requery/sql/az;->closed:Z

    if-nez v1, :cond_2

    .line 161
    iget-boolean v1, p0, Lio/requery/sql/az;->dJT:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 163
    :try_start_1
    iget-object v1, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    invoke-interface {v1}, Ljava/sql/ResultSet;->getStatement()Ljava/sql/Statement;

    move-result-object v1
    :try_end_1
    .catch Ljava/sql/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    :cond_0
    move-object v1, v2

    .line 167
    :goto_0
    :try_start_2
    iget-object v3, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    invoke-static {v3}, Lio/requery/sql/az;->a(Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v1, :cond_1

    .line 171
    :try_start_3
    invoke-interface {v1}, Ljava/sql/Statement;->getConnection()Ljava/sql/Connection;

    move-result-object v3
    :try_end_3
    .catch Ljava/sql/SQLException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v2, v3

    .line 174
    :catch_1
    :try_start_4
    invoke-static {v1}, Lio/requery/sql/az;->a(Ljava/lang/AutoCloseable;)V

    .line 175
    iget-boolean v1, p0, Lio/requery/sql/az;->dJU:Z

    if-eqz v1, :cond_1

    .line 176
    invoke-static {v2}, Lio/requery/sql/az;->a(Ljava/lang/AutoCloseable;)V

    :cond_1
    const/4 v1, 0x1

    .line 179
    iput-boolean v1, p0, Lio/requery/sql/az;->closed:Z

    .line 181
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 205
    instance-of v0, p1, Lio/requery/sql/az;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 206
    check-cast p1, Lio/requery/sql/az;

    .line 207
    iget-object p1, p1, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    iget-object v0, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    if-ne p1, v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method public get(I)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    if-ltz p1, :cond_2

    .line 119
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    add-int/lit8 v1, p1, 0x1

    invoke-interface {v0, v1}, Ljava/sql/ResultSet;->absolute(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 120
    iput p1, p0, Lio/requery/sql/az;->position:I

    .line 121
    iget-object p1, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    invoke-interface {p1}, Ljava/sql/ResultSet;->rowDeleted()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 124
    :cond_0
    iget-object p1, p0, Lio/requery/sql/az;->dJh:Lio/requery/sql/ay;

    iget-object v0, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    iget-object v1, p0, Lio/requery/sql/az;->dGK:Ljava/util/Set;

    invoke-interface {p1, v0, v1}, Lio/requery/sql/ay;->a(Ljava/sql/ResultSet;Ljava/util/Set;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 126
    :cond_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 129
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 115
    :cond_2
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public hasNext()Z
    .locals 3

    .line 66
    iget-boolean v0, p0, Lio/requery/sql/az;->closed:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 70
    :cond_0
    iget-boolean v0, p0, Lio/requery/sql/az;->dJV:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    .line 74
    :cond_1
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    invoke-interface {v0}, Ljava/sql/ResultSet;->next()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 75
    iput-boolean v2, p0, Lio/requery/sql/az;->dJV:Z

    return v2

    .line 78
    :cond_2
    invoke-virtual {p0}, Lio/requery/sql/az;->close()V
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :catch_0
    return v1
.end method

.method public hashCode()I
    .locals 3

    const/4 v0, 0x1

    .line 214
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isWrapperFor(Ljava/lang/Class;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 200
    iget-object v0, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    invoke-interface {v0, p1}, Ljava/sql/ResultSet;->isWrapperFor(Ljava/lang/Class;)Z

    move-result p1

    return p1
.end method

.method public next()Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 89
    iget-boolean v0, p0, Lio/requery/sql/az;->closed:Z

    if-nez v0, :cond_2

    .line 93
    :try_start_0
    iget-boolean v0, p0, Lio/requery/sql/az;->dJV:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 95
    iget-object v0, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    invoke-interface {v0}, Ljava/sql/ResultSet;->next()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 96
    :cond_0
    iput-boolean v1, p0, Lio/requery/sql/az;->dJV:Z

    .line 97
    invoke-virtual {p0}, Lio/requery/sql/az;->close()V

    .line 98
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    .line 101
    :cond_1
    :goto_0
    iget-object v0, p0, Lio/requery/sql/az;->dJh:Lio/requery/sql/ay;

    iget-object v2, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    iget-object v3, p0, Lio/requery/sql/az;->dGK:Ljava/util/Set;

    invoke-interface {v0, v2, v3}, Lio/requery/sql/ay;->a(Ljava/sql/ResultSet;Ljava/util/Set;)Ljava/lang/Object;

    move-result-object v0

    .line 102
    iget v2, p0, Lio/requery/sql/az;->position:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lio/requery/sql/az;->position:I

    .line 103
    iput-boolean v1, p0, Lio/requery/sql/az;->dJV:Z
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 106
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    .line 107
    invoke-virtual {v1, v0}, Ljava/util/NoSuchElementException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 108
    throw v1

    .line 90
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public position()I
    .locals 1

    .line 135
    iget v0, p0, Lio/requery/sql/az;->position:I

    return v0
.end method

.method public remove()V
    .locals 2

    .line 141
    :try_start_0
    iget-object v0, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    invoke-interface {v0}, Ljava/sql/ResultSet;->isBeforeFirst()Z

    move-result v0

    if-nez v0, :cond_1

    .line 144
    iget-object v0, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    invoke-interface {v0}, Ljava/sql/ResultSet;->getConcurrency()I

    move-result v0

    const/16 v1, 0x3f0

    if-ne v0, v1, :cond_0

    .line 145
    iget-object v0, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    invoke-interface {v0}, Ljava/sql/ResultSet;->deleteRow()V

    return-void

    .line 147
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 142
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
    :try_end_0
    .catch Ljava/sql/SQLFeatureNotSupportedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 152
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_1
    move-exception v0

    .line 150
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public unwrap(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 195
    iget-object v0, p0, Lio/requery/sql/az;->dJi:Ljava/sql/ResultSet;

    invoke-interface {v0, p1}, Ljava/sql/ResultSet;->unwrap(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
