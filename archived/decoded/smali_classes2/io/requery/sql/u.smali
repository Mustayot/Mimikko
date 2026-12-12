.class Lio/requery/sql/u;
.super Ljava/lang/Object;
.source "EntityReader.java"

# interfaces
.implements Lio/requery/proxy/z;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:TS;S:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/proxy/z<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final cache:Lio/requery/f;

.field private final dCW:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final dFa:Z

.field private final dFb:Z

.field private final dIA:Lio/requery/sql/s;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/sql/s<",
            "TS;>;"
        }
    .end annotation
.end field

.field private final dIB:Lio/requery/ae;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/ae<",
            "TS;>;"
        }
    .end annotation
.end field

.field private final dIC:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "TE;*>;"
        }
    .end annotation
.end field

.field private final dID:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/query/l<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final dIE:[Lio/requery/meta/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lio/requery/meta/a<",
            "TE;*>;"
        }
    .end annotation
.end field

.field private final mapping:Lio/requery/sql/ak;


# direct methods
.method constructor <init>(Lio/requery/meta/r;Lio/requery/sql/s;Lio/requery/ae;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/r<",
            "TE;>;",
            "Lio/requery/sql/s<",
            "TS;>;",
            "Lio/requery/ae<",
            "TS;>;)V"
        }
    .end annotation

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/r;

    iput-object v0, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    .line 89
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/sql/s;

    iput-object p2, p0, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    .line 90
    invoke-static {p3}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/ae;

    iput-object p2, p0, Lio/requery/sql/u;->dIB:Lio/requery/ae;

    .line 91
    iget-object p2, p0, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {p2}, Lio/requery/sql/s;->aJH()Lio/requery/f;

    move-result-object p2

    iput-object p2, p0, Lio/requery/sql/u;->cache:Lio/requery/f;

    .line 92
    iget-object p2, p0, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {p2}, Lio/requery/sql/s;->aJJ()Lio/requery/sql/ak;

    move-result-object p2

    iput-object p2, p0, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    .line 93
    invoke-interface {p1}, Lio/requery/meta/r;->aHc()Z

    move-result p2

    iput-boolean p2, p0, Lio/requery/sql/u;->dFb:Z

    .line 94
    invoke-interface {p1}, Lio/requery/meta/r;->xU()Z

    move-result p2

    iput-boolean p2, p0, Lio/requery/sql/u;->dFa:Z

    .line 96
    new-instance p2, Ljava/util/LinkedHashSet;

    invoke-direct {p2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 97
    new-instance p3, Ljava/util/LinkedHashSet;

    invoke-direct {p3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 98
    invoke-interface {p1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    .line 100
    invoke-interface {v1}, Lio/requery/meta/a;->aGP()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-interface {v1}, Lio/requery/meta/a;->aGS()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v2, 0x1

    .line 101
    :goto_2
    invoke-interface {v1}, Lio/requery/meta/a;->aGT()Z

    move-result v3

    if-nez v3, :cond_0

    if-nez v2, :cond_3

    invoke-interface {v1}, Lio/requery/meta/a;->aGO()Z

    move-result v2

    if-nez v2, :cond_0

    .line 102
    :cond_3
    invoke-interface {v1}, Lio/requery/meta/a;->aGW()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 103
    invoke-direct {p0, v1}, Lio/requery/sql/u;->o(Lio/requery/meta/a;)Lio/requery/query/l;

    move-result-object v2

    .line 104
    invoke-virtual {p2, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 106
    :cond_4
    move-object v2, v1

    check-cast v2, Lio/requery/query/l;

    invoke-virtual {p2, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 108
    :goto_3
    invoke-virtual {p3, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 111
    :cond_5
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p2

    iput-object p2, p0, Lio/requery/sql/u;->dID:Ljava/util/Set;

    .line 113
    invoke-interface {p1}, Lio/requery/meta/r;->aHf()Lio/requery/meta/a;

    move-result-object p1

    invoke-static {p1}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object p1

    iput-object p1, p0, Lio/requery/sql/u;->dIC:Lio/requery/meta/n;

    .line 115
    new-instance p1, Lio/requery/sql/u$1;

    invoke-direct {p1, p0}, Lio/requery/sql/u$1;-><init>(Lio/requery/sql/u;)V

    invoke-static {p3, p1}, Lio/requery/sql/a;->a(Ljava/util/Collection;Ldef/btt;)[Lio/requery/meta/a;

    move-result-object p1

    iput-object p1, p0, Lio/requery/sql/u;->dIE:[Lio/requery/meta/a;

    return-void
.end method

.method private a(Lio/requery/query/ay;Ldef/btu;)Ldef/btu;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Q:TS;>(",
            "Lio/requery/query/ay<",
            "+",
            "Lio/requery/query/aj<",
            "TQ;>;>;",
            "Ldef/btu<",
            "Lio/requery/meta/a;",
            ">;)",
            "Ldef/btu<",
            "+",
            "Lio/requery/query/aj<",
            "TQ;>;>;"
        }
    .end annotation

    if-eqz p2, :cond_1

    .line 348
    invoke-interface {p2}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/meta/a;

    .line 349
    invoke-interface {p2}, Lio/requery/meta/a;->aGI()Lio/requery/query/Order;

    move-result-object v0

    if-eqz v0, :cond_0

    instance-of v0, p2, Lio/requery/query/o;

    if-eqz v0, :cond_0

    .line 350
    sget-object v0, Lio/requery/sql/u$5;->dII:[I

    invoke-interface {p2}, Lio/requery/meta/a;->aGI()Lio/requery/query/Order;

    move-result-object v1

    invoke-virtual {v1}, Lio/requery/query/Order;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 355
    :pswitch_0
    check-cast p2, Lio/requery/query/o;

    invoke-interface {p2}, Lio/requery/query/o;->aHT()Lio/requery/query/OrderingExpression;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/requery/query/ay;->B(Lio/requery/query/l;)Ljava/lang/Object;

    goto :goto_0

    .line 352
    :pswitch_1
    check-cast p2, Lio/requery/query/o;

    invoke-interface {p2}, Lio/requery/query/o;->aHS()Lio/requery/query/OrderingExpression;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/requery/query/ay;->B(Lio/requery/query/l;)Ljava/lang/Object;

    goto :goto_0

    .line 359
    :cond_0
    check-cast p2, Lio/requery/query/l;

    invoke-interface {p1, p2}, Lio/requery/query/ay;->B(Lio/requery/query/l;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic a(Lio/requery/sql/u;)Lio/requery/sql/s;
    .locals 0

    .line 74
    iget-object p0, p0, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    return-object p0
.end method

.method private a(Lio/requery/meta/a;Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;",
            "Ljava/sql/ResultSet;",
            "I)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 491
    invoke-interface {p1}, Lio/requery/meta/a;->aGO()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 493
    invoke-interface {p1}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object p1

    invoke-static {p1}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object p1

    .line 495
    :cond_0
    iget-object v0, p0, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    check-cast p1, Lio/requery/query/l;

    invoke-interface {v0, p1, p2, p3}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/ResultSet;I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private a(Ljava/lang/Object;Lio/requery/proxy/i;Ljava/util/Set;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Ljava/util/Set<",
            "Lio/requery/meta/a<",
            "TE;*>;>;)TE;"
        }
    .end annotation

    .line 187
    new-instance v0, Lio/requery/sql/u$2;

    invoke-direct {v0, p0, p3}, Lio/requery/sql/u$2;-><init>(Lio/requery/sql/u;Ljava/util/Set;)V

    .line 194
    new-instance v1, Lio/requery/util/g;

    .line 195
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lio/requery/util/g;-><init>(Ljava/util/Iterator;Ldef/btt;)V

    .line 196
    invoke-virtual {v1}, Lio/requery/util/g;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 197
    new-instance v0, Lio/requery/sql/av;

    iget-object v2, p0, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {v2}, Lio/requery/sql/s;->aKg()Lio/requery/sql/av$b;

    move-result-object v2

    invoke-direct {v0, v2}, Lio/requery/sql/av;-><init>(Lio/requery/sql/av$b;)V

    const/4 v2, 0x1

    new-array v3, v2, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->SELECT:Lio/requery/sql/Keyword;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 198
    invoke-virtual {v0, v3}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    new-instance v3, Lio/requery/sql/u$3;

    invoke-direct {v3, p0}, Lio/requery/sql/u$3;-><init>(Lio/requery/sql/u;)V

    .line 199
    invoke-virtual {v0, v1, v3}, Lio/requery/sql/av;->a(Ljava/util/Iterator;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object v0

    new-array v1, v2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->FROM:Lio/requery/sql/Keyword;

    aput-object v3, v1, v5

    .line 213
    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    iget-object v1, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    .line 214
    invoke-interface {v1}, Lio/requery/meta/r;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->cL(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object v0

    new-array v1, v2, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->WHERE:Lio/requery/sql/Keyword;

    aput-object v3, v1, v5

    .line 215
    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    iget-object v1, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    .line 216
    invoke-interface {v1}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->m(Ljava/util/Set;)Lio/requery/sql/av;

    move-result-object v0

    .line 218
    invoke-virtual {v0}, Lio/requery/sql/av;->toString()Ljava/lang/String;

    move-result-object v0

    .line 219
    :try_start_0
    iget-object v1, p0, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {v1}, Lio/requery/sql/s;->getConnection()Ljava/sql/Connection;

    move-result-object v1
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_4

    const/4 v3, 0x0

    .line 220
    :try_start_1
    invoke-interface {v1, v0}, Ljava/sql/Connection;->prepareStatement(Ljava/lang/String;)Ljava/sql/PreparedStatement;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 222
    :try_start_2
    iget-object v5, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v5}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/requery/meta/a;

    .line 223
    invoke-virtual {p2, v6}, Lio/requery/proxy/i;->m(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_0

    .line 227
    iget-object v8, p0, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    check-cast v6, Lio/requery/query/l;

    add-int/lit8 v9, v2, 0x1

    invoke-interface {v8, v6, v4, v2, v7}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/PreparedStatement;ILjava/lang/Object;)V

    move v2, v9

    goto :goto_0

    .line 225
    :cond_0
    new-instance p1, Lio/requery/sql/al;

    invoke-direct {p1, p2}, Lio/requery/sql/al;-><init>(Lio/requery/proxy/i;)V

    throw p1

    .line 229
    :cond_1
    iget-object v2, p0, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {v2}, Lio/requery/sql/s;->aKi()Lio/requery/sql/bj;

    move-result-object v2

    invoke-interface {v2, v4, v0, v3}, Lio/requery/sql/bj;->b(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    .line 230
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->executeQuery()Ljava/sql/ResultSet;

    move-result-object v0

    .line 231
    iget-object v2, p0, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {v2}, Lio/requery/sql/s;->aKi()Lio/requery/sql/bj;

    move-result-object v2

    invoke-interface {v2, v4}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;)V

    .line 232
    invoke-interface {v0}, Ljava/sql/ResultSet;->next()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 233
    invoke-interface {p3}, Ljava/util/Set;->size()I

    move-result v2

    new-array v2, v2, [Lio/requery/meta/a;

    .line 234
    invoke-interface {p3, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 237
    iget-object v5, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v5}, Lio/requery/meta/r;->isImmutable()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 238
    invoke-virtual {p0, v0, v2}, Lio/requery/sql/u;->a(Ljava/sql/ResultSet;[Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_1

    .line 240
    :cond_2
    invoke-virtual {p0, p1, v0, v2}, Lio/requery/sql/u;->a(Ljava/lang/Object;Ljava/sql/ResultSet;[Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    :goto_1
    if-eqz v4, :cond_4

    .line 243
    :try_start_3
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_4
    if-eqz v1, :cond_9

    :try_start_4
    invoke-interface {v1}, Ljava/sql/Connection;->close()V
    :try_end_4
    .catch Ljava/sql/SQLException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_6

    :catchall_0
    move-exception p1

    move-object p2, v3

    goto :goto_2

    :catch_0
    move-exception p1

    .line 219
    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception p2

    move-object v10, p2

    move-object p2, p1

    move-object p1, v10

    :goto_2
    if-eqz v4, :cond_6

    if-eqz p2, :cond_5

    .line 243
    :try_start_6
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    :catch_1
    move-exception p3

    :try_start_7
    invoke-virtual {p2, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_5
    invoke-interface {v4}, Ljava/sql/PreparedStatement;->close()V

    :cond_6
    :goto_3
    throw p1
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    goto :goto_4

    :catch_2
    move-exception p1

    move-object v3, p1

    .line 219
    :try_start_8
    throw v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :goto_4
    if-eqz v1, :cond_8

    if-eqz v3, :cond_7

    .line 243
    :try_start_9
    invoke-interface {v1}, Ljava/sql/Connection;->close()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/sql/SQLException; {:try_start_9 .. :try_end_9} :catch_4

    goto :goto_5

    :catch_3
    move-exception p2

    :try_start_a
    invoke-virtual {v3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_5

    :cond_7
    invoke-interface {v1}, Ljava/sql/Connection;->close()V

    :cond_8
    :goto_5
    throw p1
    :try_end_a
    .catch Ljava/sql/SQLException; {:try_start_a .. :try_end_a} :catch_4

    :catch_4
    move-exception p1

    .line 244
    new-instance p2, Lio/requery/w;

    invoke-direct {p2, p1}, Lio/requery/w;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 248
    :cond_9
    :goto_6
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_a
    :goto_7
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/a;

    .line 250
    invoke-interface {v0}, Lio/requery/meta/a;->aGO()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 251
    invoke-direct {p0, p2, v0}, Lio/requery/sql/u;->b(Lio/requery/proxy/i;Lio/requery/meta/a;)V

    goto :goto_7

    :cond_b
    return-object p1
.end method

.method private a(Ljava/sql/ResultSet;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 471
    iget-object v0, p0, Lio/requery/sql/u;->dIC:Lio/requery/meta/n;

    if-eqz v0, :cond_0

    .line 472
    iget-object v0, p0, Lio/requery/sql/u;->dIC:Lio/requery/meta/n;

    iget-object v1, p0, Lio/requery/sql/u;->dIC:Lio/requery/meta/n;

    invoke-interface {v1}, Lio/requery/meta/n;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/sql/ResultSet;->findColumn(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, v0, p1, v1}, Lio/requery/sql/u;->a(Lio/requery/meta/a;Ljava/sql/ResultSet;I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_1

    .line 474
    :cond_0
    iget-object v0, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    .line 476
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 477
    iget-object v0, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHe()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    .line 478
    invoke-interface {v2}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v3

    .line 479
    invoke-interface {p1, v3}, Ljava/sql/ResultSet;->findColumn(Ljava/lang/String;)I

    move-result v3

    invoke-direct {p0, v2, p1, v3}, Lio/requery/sql/u;->a(Lio/requery/meta/a;Ljava/sql/ResultSet;I)Ljava/lang/Object;

    move-result-object v3

    .line 480
    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 482
    :cond_1
    new-instance p1, Lio/requery/proxy/f;

    invoke-direct {p1, v1}, Lio/requery/proxy/f;-><init>(Ljava/util/Map;)V

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method private a(Lio/requery/proxy/ac;Lio/requery/meta/a;Ljava/sql/ResultSet;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/proxy/ac<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;*>;",
            "Ljava/sql/ResultSet;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 597
    sget-object v0, Lio/requery/sql/u$5;->dIJ:[I

    invoke-interface {p2}, Lio/requery/meta/a;->aGG()Lio/requery/meta/PrimitiveKind;

    move-result-object v1

    invoke-virtual {v1}, Lio/requery/meta/PrimitiveKind;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 630
    :pswitch_0
    iget-object v0, p0, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    invoke-interface {v0, p3, p4}, Lio/requery/sql/ak;->i(Ljava/sql/ResultSet;I)D

    move-result-wide p3

    .line 631
    sget-object v0, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-interface {p1, p2, p3, p4, v0}, Lio/requery/proxy/ac;->setDouble(Lio/requery/meta/a;DLio/requery/proxy/PropertyState;)V

    goto :goto_0

    .line 625
    :pswitch_1
    iget-object v0, p0, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    invoke-interface {v0, p3, p4}, Lio/requery/sql/ak;->h(Ljava/sql/ResultSet;I)F

    move-result p3

    .line 626
    sget-object p4, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-interface {p1, p2, p3, p4}, Lio/requery/proxy/ac;->setFloat(Lio/requery/meta/a;FLio/requery/proxy/PropertyState;)V

    goto :goto_0

    .line 620
    :pswitch_2
    iget-object v0, p0, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    invoke-interface {v0, p3, p4}, Lio/requery/sql/ak;->c(Ljava/sql/ResultSet;I)Z

    move-result p3

    .line 621
    sget-object p4, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-interface {p1, p2, p3, p4}, Lio/requery/proxy/ac;->setBoolean(Lio/requery/meta/a;ZLio/requery/proxy/PropertyState;)V

    goto :goto_0

    .line 615
    :pswitch_3
    iget-object v0, p0, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    invoke-interface {v0, p3, p4}, Lio/requery/sql/ak;->d(Ljava/sql/ResultSet;I)B

    move-result p3

    .line 616
    sget-object p4, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-interface {p1, p2, p3, p4}, Lio/requery/proxy/ac;->setByte(Lio/requery/meta/a;BLio/requery/proxy/PropertyState;)V

    goto :goto_0

    .line 610
    :pswitch_4
    iget-object v0, p0, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    invoke-interface {v0, p3, p4}, Lio/requery/sql/ak;->e(Ljava/sql/ResultSet;I)S

    move-result p3

    .line 611
    sget-object p4, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-interface {p1, p2, p3, p4}, Lio/requery/proxy/ac;->setShort(Lio/requery/meta/a;SLio/requery/proxy/PropertyState;)V

    goto :goto_0

    .line 605
    :pswitch_5
    iget-object v0, p0, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    invoke-interface {v0, p3, p4}, Lio/requery/sql/ak;->g(Ljava/sql/ResultSet;I)J

    move-result-wide p3

    .line 606
    sget-object v0, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-interface {p1, p2, p3, p4, v0}, Lio/requery/proxy/ac;->setLong(Lio/requery/meta/a;JLio/requery/proxy/PropertyState;)V

    goto :goto_0

    .line 600
    :pswitch_6
    iget-object v0, p0, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    invoke-interface {v0, p3, p4}, Lio/requery/sql/ak;->f(Ljava/sql/ResultSet;I)I

    move-result p3

    .line 601
    sget-object p4, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-interface {p1, p2, p3, p4}, Lio/requery/proxy/ac;->setInt(Lio/requery/meta/a;ILio/requery/proxy/PropertyState;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private aKm()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 463
    iget-object v0, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHi()Ldef/btu;

    move-result-object v0

    invoke-interface {v0}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v0

    .line 464
    iget-object v1, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v1}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v1

    invoke-interface {v1, v0}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/proxy/i;

    .line 465
    invoke-virtual {v1, p0}, Lio/requery/proxy/i;->a(Lio/requery/proxy/z;)V

    return-object v0
.end method

.method private b(Lio/requery/proxy/i;Lio/requery/meta/a;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;TV;>;)V"
        }
    .end annotation

    .line 258
    invoke-direct {p0, p1, p2}, Lio/requery/sql/u;->c(Lio/requery/proxy/i;Lio/requery/meta/a;)Ldef/btu;

    move-result-object v0

    .line 259
    sget-object v1, Lio/requery/sql/u$5;->dFq:[I

    invoke-interface {p2}, Lio/requery/meta/a;->aGt()Lio/requery/meta/Cardinality;

    move-result-object v2

    invoke-virtual {v2}, Lio/requery/meta/Cardinality;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 276
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 267
    :pswitch_0
    invoke-interface {p2}, Lio/requery/meta/a;->aGC()Lio/requery/proxy/o;

    move-result-object v1

    .line 268
    instance-of v2, v1, Lio/requery/proxy/aa;

    if-eqz v2, :cond_1

    .line 270
    check-cast v1, Lio/requery/proxy/aa;

    .line 271
    invoke-interface {v1, p1, p2, v0}, Lio/requery/proxy/aa;->a(Lio/requery/proxy/i;Lio/requery/meta/a;Ldef/btu;)Ljava/lang/Object;

    move-result-object v0

    .line 272
    sget-object v1, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {p1, p2, v0, v1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    goto :goto_1

    :pswitch_1
    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 262
    :cond_0
    invoke-interface {v0}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/aj;

    invoke-interface {v0}, Lio/requery/query/aj;->aHI()Ljava/lang/Object;

    move-result-object v0

    .line 263
    :goto_0
    invoke-interface {p2}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {p1, p2, v0, v1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    :cond_1
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private c(Lio/requery/proxy/i;Lio/requery/meta/a;)Ldef/btu;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Q:TS;>(",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;*>;)",
            "Ldef/btu<",
            "+",
            "Lio/requery/query/aj<",
            "TQ;>;>;"
        }
    .end annotation

    .line 282
    sget-object v0, Lio/requery/sql/u$5;->dFq:[I

    invoke-interface {p2}, Lio/requery/meta/a;->aGt()Lio/requery/meta/Cardinality;

    move-result-object v1

    invoke-virtual {v1}, Lio/requery/meta/Cardinality;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 341
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 312
    :pswitch_0
    invoke-interface {p2}, Lio/requery/meta/a;->aGA()Ljava/lang/Class;

    move-result-object v0

    .line 315
    iget-object v3, p0, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {v3}, Lio/requery/sql/s;->aJK()Lio/requery/meta/f;

    move-result-object v3

    invoke-interface {p2}, Lio/requery/meta/a;->aGM()Ljava/lang/Class;

    move-result-object v4

    invoke-interface {v3, v4}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v3

    .line 316
    invoke-interface {v3}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v5, v2

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/requery/meta/a;

    .line 317
    invoke-interface {v6}, Lio/requery/meta/a;->aGM()Ljava/lang/Class;

    move-result-object v7

    if-eqz v7, :cond_0

    if-nez v2, :cond_1

    .line 319
    iget-object v8, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v8}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 320
    invoke-static {v6}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v2

    goto :goto_0

    .line 321
    :cond_1
    invoke-virtual {v0, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 322
    invoke-static {v6}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v5

    goto :goto_0

    .line 326
    :cond_2
    invoke-static {v2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    invoke-static {v5}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    invoke-interface {v2}, Lio/requery/meta/n;->aGL()Ldef/btu;

    move-result-object v4

    invoke-static {v4}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object v4

    .line 329
    invoke-interface {v5}, Lio/requery/meta/n;->aGL()Ldef/btu;

    move-result-object v6

    invoke-static {v6}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object v6

    .line 330
    invoke-virtual {p1, v4}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 335
    iget-object v7, p0, Lio/requery/sql/u;->dIB:Lio/requery/ae;

    new-array v1, v1, [Lio/requery/meta/n;

    invoke-interface {v7, v0, v1}, Lio/requery/ae;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    .line 336
    invoke-interface {v3}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/requery/query/aq;->as(Ljava/lang/Class;)Lio/requery/query/w;

    move-result-object v0

    invoke-interface {v6, v5}, Lio/requery/meta/n;->b(Lio/requery/query/l;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {v0, v1}, Lio/requery/query/w;->f(Lio/requery/query/f;)Lio/requery/query/v;

    move-result-object v0

    iget-object v1, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    .line 337
    invoke-interface {v1}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/requery/query/v;->as(Ljava/lang/Class;)Lio/requery/query/w;

    move-result-object v0

    invoke-interface {v2, v4}, Lio/requery/meta/n;->b(Lio/requery/query/l;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {v0, v1}, Lio/requery/query/w;->f(Lio/requery/query/f;)Lio/requery/query/v;

    move-result-object v0

    .line 338
    invoke-interface {v4, p1}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/f;

    invoke-interface {v0, p1}, Lio/requery/query/v;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p1

    invoke-interface {p2}, Lio/requery/meta/a;->aGH()Ldef/btu;

    move-result-object p2

    .line 335
    invoke-direct {p0, p1, p2}, Lio/requery/sql/u;->a(Lio/requery/query/ay;Ldef/btu;)Ldef/btu;

    move-result-object p1

    return-object p1

    .line 332
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 289
    :pswitch_1
    invoke-interface {p2}, Lio/requery/meta/a;->aGP()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 290
    invoke-interface {p2}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object v0

    invoke-static {v0}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object v0

    .line 291
    invoke-interface {v0}, Lio/requery/meta/n;->aGw()Lio/requery/meta/r;

    move-result-object v3

    invoke-interface {v3}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v3

    .line 292
    invoke-virtual {p1, p2, v1}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_4

    return-object v2

    .line 296
    :cond_4
    iget-object v2, p0, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {v2}, Lio/requery/sql/s;->aJK()Lio/requery/meta/f;

    move-result-object v2

    .line 297
    invoke-interface {v2, v3}, Lio/requery/meta/f;->ap(Ljava/lang/Class;)Lio/requery/meta/r;

    move-result-object v2

    invoke-interface {v2}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v2

    invoke-interface {v2, p1}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/proxy/i;

    .line 299
    invoke-virtual {p1, v0}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_1

    .line 301
    :cond_5
    invoke-interface {p2}, Lio/requery/meta/a;->aGF()Ldef/btu;

    move-result-object v0

    invoke-static {v0}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object v0

    .line 302
    invoke-interface {v0}, Lio/requery/meta/n;->aGw()Lio/requery/meta/r;

    move-result-object v2

    invoke-interface {v2}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v3

    .line 304
    invoke-interface {v0}, Lio/requery/meta/n;->aGL()Ldef/btu;

    move-result-object v2

    .line 303
    invoke-static {v2}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object v2

    .line 305
    invoke-virtual {p1, v2}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object p1

    .line 307
    :goto_1
    iget-object v2, p0, Lio/requery/sql/u;->dIB:Lio/requery/ae;

    new-array v1, v1, [Lio/requery/meta/n;

    invoke-interface {v2, v3, v1}, Lio/requery/ae;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v1

    invoke-interface {v0, p1}, Lio/requery/meta/n;->bS(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/f;

    invoke-interface {v1, p1}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p1

    .line 308
    invoke-interface {p2}, Lio/requery/meta/a;->aGH()Ldef/btu;

    move-result-object p2

    .line 307
    invoke-direct {p0, p1, p2}, Lio/requery/sql/u;->a(Lio/requery/query/ay;Ldef/btu;)Ldef/btu;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private o(Lio/requery/meta/a;)Lio/requery/query/l;
    .locals 3

    .line 142
    iget-object v0, p0, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {v0}, Lio/requery/sql/s;->aJL()Lio/requery/sql/aq;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/aq;->aKI()Lio/requery/sql/bt;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/bt;->aKW()Ljava/lang/String;

    move-result-object v0

    .line 143
    invoke-interface {p1}, Lio/requery/meta/a;->aGW()Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 144
    check-cast p1, Lio/requery/query/l;

    .line 145
    new-instance v1, Lio/requery/query/b;

    invoke-interface {p1}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v0, v2}, Lio/requery/query/b;-><init>(Lio/requery/query/l;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 147
    :cond_0
    check-cast p1, Lio/requery/query/l;

    return-object p1
.end method


# virtual methods
.method public final varargs a(Ljava/lang/Object;Lio/requery/proxy/i;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;[",
            "Lio/requery/meta/a<",
            "TE;*>;)TE;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    if-eqz p3, :cond_2

    .line 172
    array-length v0, p3

    if-nez v0, :cond_0

    goto :goto_1

    .line 176
    :cond_0
    array-length v0, p3

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    .line 177
    aget-object p3, p3, v0

    invoke-static {p3}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p3

    goto :goto_0

    .line 179
    :cond_1
    new-instance v0, Ljava/util/LinkedHashSet;

    array-length v1, p3

    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(I)V

    .line 180
    invoke-static {v0, p3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    move-object p3, v0

    .line 182
    :goto_0
    invoke-direct {p0, p1, p2, p3}, Lio/requery/sql/u;->a(Ljava/lang/Object;Lio/requery/proxy/i;Ljava/util/Set;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_1
    return-object p1
.end method

.method final a(Ljava/lang/Object;Ljava/sql/ResultSet;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Ljava/sql/ResultSet;",
            "[",
            "Lio/requery/meta/a;",
            ")TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez p1, :cond_1

    .line 500
    iget-boolean v6, v1, Lio/requery/sql/u;->dFb:Z

    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v6, 0x1

    :goto_1
    if-nez p1, :cond_5

    .line 504
    iget-boolean v7, v1, Lio/requery/sql/u;->dFa:Z

    if-eqz v7, :cond_4

    .line 505
    iget-object v7, v1, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    monitor-enter v7

    .line 507
    :try_start_0
    invoke-direct {v1, v2}, Lio/requery/sql/u;->a(Ljava/sql/ResultSet;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 509
    iget-object v0, v1, Lio/requery/sql/u;->cache:Lio/requery/f;

    iget-object v9, v1, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v9}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v9

    invoke-interface {v0, v9, v8}, Lio/requery/f;->e(Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_2

    :cond_2
    move-object/from16 v0, p1

    :goto_2
    if-nez v0, :cond_3

    .line 513
    invoke-direct/range {p0 .. p0}, Lio/requery/sql/u;->aKm()Ljava/lang/Object;

    move-result-object v0

    if-eqz v8, :cond_3

    .line 515
    iget-object v9, v1, Lio/requery/sql/u;->cache:Lio/requery/f;

    iget-object v10, v1, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v10}, Lio/requery/meta/r;->aGr()Ljava/lang/Class;

    move-result-object v10

    invoke-interface {v9, v10, v8, v0}, Lio/requery/f;->a(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 518
    :cond_3
    monitor-exit v7

    goto :goto_3

    :catchall_0
    move-exception v0

    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 520
    :cond_4
    invoke-direct/range {p0 .. p0}, Lio/requery/sql/u;->aKm()Ljava/lang/Object;

    move-result-object v0

    goto :goto_3

    :cond_5
    move-object/from16 v0, p1

    .line 525
    :goto_3
    iget-object v7, v1, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v7}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v7

    invoke-interface {v7, v0}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lio/requery/proxy/i;

    .line 526
    invoke-virtual {v7}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v8

    monitor-enter v8

    .line 527
    :try_start_1
    invoke-virtual {v7, v1}, Lio/requery/proxy/i;->a(Lio/requery/proxy/z;)V

    .line 529
    array-length v9, v3

    const/4 v5, 0x0

    const/4 v10, 0x1

    :goto_4
    if-ge v5, v9, :cond_f

    aget-object v11, v3, v5

    .line 532
    invoke-interface {v11}, Lio/requery/meta/a;->aGO()Z

    move-result v12

    .line 534
    invoke-interface {v11}, Lio/requery/meta/a;->aGP()Z

    move-result v13

    if-nez v13, :cond_6

    invoke-interface {v11}, Lio/requery/meta/a;->aGS()Z

    move-result v13

    if-eqz v13, :cond_a

    :cond_6
    if-eqz v12, :cond_a

    .line 536
    invoke-interface {v11}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object v12

    invoke-static {v12}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object v12

    .line 538
    iget-object v13, v1, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    check-cast v12, Lio/requery/query/l;

    invoke-interface {v13, v12, v2, v10}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/ResultSet;I)Ljava/lang/Object;

    move-result-object v12

    if-eqz v12, :cond_e

    .line 540
    invoke-virtual {v7, v11, v4}, Lio/requery/proxy/i;->a(Lio/requery/meta/a;Z)Ljava/lang/Object;

    move-result-object v13

    if-nez v13, :cond_7

    .line 543
    invoke-interface {v11}, Lio/requery/meta/a;->aGr()Ljava/lang/Class;

    move-result-object v13

    .line 544
    iget-object v14, v1, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {v14, v13}, Lio/requery/sql/s;->ay(Ljava/lang/Class;)Lio/requery/sql/u;

    move-result-object v13

    .line 545
    invoke-direct {v13}, Lio/requery/sql/u;->aKm()Ljava/lang/Object;

    move-result-object v13

    .line 547
    :cond_7
    iget-object v14, v1, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {v14, v13, v4}, Lio/requery/sql/s;->d(Ljava/lang/Object;Z)Lio/requery/proxy/i;

    move-result-object v14

    .line 548
    invoke-interface {v11}, Lio/requery/meta/a;->aGL()Ldef/btu;

    move-result-object v15

    invoke-static {v15}, Lio/requery/sql/a;->h(Ldef/btu;)Lio/requery/meta/n;

    move-result-object v15

    sget-object v4, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {v14, v15, v12, v4}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    .line 552
    sget-object v4, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    .line 553
    iget-boolean v12, v1, Lio/requery/sql/u;->dFb:Z

    if-nez v12, :cond_9

    .line 554
    invoke-virtual {v7, v11}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object v4

    .line 555
    sget-object v12, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    if-ne v4, v12, :cond_8

    goto :goto_5

    :cond_8
    sget-object v4, Lio/requery/proxy/PropertyState;->FETCH:Lio/requery/proxy/PropertyState;

    .line 557
    :cond_9
    :goto_5
    invoke-virtual {v7, v11, v13, v4}, Lio/requery/proxy/i;->setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    goto :goto_6

    :cond_a
    if-eqz v12, :cond_b

    goto :goto_7

    :cond_b
    if-nez v6, :cond_c

    .line 561
    invoke-virtual {v7, v11}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object v4

    sget-object v12, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    if-eq v4, v12, :cond_e

    .line 562
    :cond_c
    invoke-interface {v11}, Lio/requery/meta/a;->aGG()Lio/requery/meta/PrimitiveKind;

    move-result-object v4

    if-eqz v4, :cond_d

    .line 563
    invoke-direct {v1, v7, v11, v2, v10}, Lio/requery/sql/u;->a(Lio/requery/proxy/ac;Lio/requery/meta/a;Ljava/sql/ResultSet;I)V

    goto :goto_6

    .line 565
    :cond_d
    iget-object v4, v1, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    move-object v12, v11

    check-cast v12, Lio/requery/query/l;

    invoke-interface {v4, v12, v2, v10}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/ResultSet;I)Ljava/lang/Object;

    move-result-object v4

    .line 566
    sget-object v12, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {v7, v11, v4, v12}, Lio/requery/proxy/i;->setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    :cond_e
    :goto_6
    add-int/lit8 v10, v10, 0x1

    :goto_7
    add-int/lit8 v5, v5, 0x1

    const/4 v4, 0x0

    goto/16 :goto_4

    .line 571
    :cond_f
    monitor-exit v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 572
    iget-object v2, v1, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-interface {v2}, Lio/requery/sql/s;->aKc()Lio/requery/sql/j;

    move-result-object v2

    invoke-virtual {v2, v0, v7}, Lio/requery/sql/j;->g(Ljava/lang/Object;Lio/requery/proxy/i;)V

    return-object v0

    :catchall_1
    move-exception v0

    .line 571
    :try_start_2
    monitor-exit v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method final a(Ljava/sql/ResultSet;[Lio/requery/meta/a;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<B:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/sql/ResultSet;",
            "[",
            "Lio/requery/meta/a;",
            ")TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 577
    new-instance v0, Lio/requery/proxy/h;

    iget-object v1, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-direct {v0, v1}, Lio/requery/proxy/h;-><init>(Lio/requery/meta/r;)V

    .line 579
    array-length v1, p2

    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p2, v3

    .line 582
    invoke-interface {v4}, Lio/requery/meta/a;->aGG()Lio/requery/meta/PrimitiveKind;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 583
    invoke-direct {p0, v0, v4, p1, v2}, Lio/requery/sql/u;->a(Lio/requery/proxy/ac;Lio/requery/meta/a;Ljava/sql/ResultSet;I)V

    goto :goto_1

    .line 585
    :cond_0
    iget-object v5, p0, Lio/requery/sql/u;->mapping:Lio/requery/sql/ak;

    move-object v6, v4

    check-cast v6, Lio/requery/query/l;

    invoke-interface {v5, v6, p1, v2}, Lio/requery/sql/ak;->a(Lio/requery/query/l;Ljava/sql/ResultSet;I)Ljava/lang/Object;

    move-result-object v5

    .line 586
    sget-object v6, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {v0, v4, v5, v6}, Lio/requery/proxy/h;->setObject(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 590
    :cond_1
    invoke-virtual {v0}, Lio/requery/proxy/h;->aHy()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/Object;Lio/requery/proxy/i;Lio/requery/meta/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;",
            "Lio/requery/meta/a<",
            "TE;TV;>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 152
    new-array v0, v0, [Lio/requery/meta/a;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    invoke-virtual {p0, p1, p2, v0}, Lio/requery/sql/u;->a(Ljava/lang/Object;Lio/requery/proxy/i;[Lio/requery/meta/a;)Ljava/lang/Object;

    return-void
.end method

.method aKk()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lio/requery/query/l<",
            "*>;>;"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lio/requery/sql/u;->dID:Ljava/util/Set;

    return-object v0
.end method

.method aKl()[Lio/requery/meta/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lio/requery/meta/a<",
            "TE;*>;"
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lio/requery/sql/u;->dIE:[Lio/requery/meta/a;

    return-object v0
.end method

.method b([Lio/requery/meta/a;)Lio/requery/sql/ay;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lio/requery/meta/a;",
            ")",
            "Lio/requery/sql/ay<",
            "TE;>;"
        }
    .end annotation

    .line 133
    iget-object v0, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->aHb()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 134
    new-instance v0, Lio/requery/sql/g;

    invoke-direct {v0, p0, p1}, Lio/requery/sql/g;-><init>(Lio/requery/sql/u;[Lio/requery/meta/a;)V

    return-object v0

    .line 136
    :cond_0
    new-instance v0, Lio/requery/sql/v;

    invoke-direct {v0, p0, p1}, Lio/requery/sql/v;-><init>(Lio/requery/sql/u;[Lio/requery/meta/a;)V

    return-object v0
.end method

.method final varargs g(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Iterable;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "TE;>;[",
            "Lio/requery/meta/a<",
            "TE;*>;)",
            "Ljava/lang/Iterable<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    .line 368
    iget-object v2, v1, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v2}, Lio/requery/meta/r;->isImmutable()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    move-object v2, v3

    .line 370
    :goto_0
    iget-object v4, v1, Lio/requery/sql/u;->dIC:Lio/requery/meta/n;

    if-nez v4, :cond_2

    .line 372
    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 373
    iget-object v5, v1, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v5}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v5

    invoke-interface {v5, v4}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/proxy/i;

    invoke-virtual {v1, v4, v5, v0}, Lio/requery/sql/u;->a(Ljava/lang/Object;Lio/requery/proxy/i;[Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v2, :cond_1

    .line 375
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 379
    :cond_2
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v5, 0x0

    if-eqz v0, :cond_7

    .line 381
    array-length v6, v0

    if-nez v6, :cond_3

    goto :goto_4

    .line 385
    :cond_3
    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 386
    iget-object v7, v1, Lio/requery/sql/u;->dIC:Lio/requery/meta/n;

    invoke-interface {v4, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 387
    iget-object v7, v1, Lio/requery/sql/u;->dIC:Lio/requery/meta/n;

    invoke-virtual {v6, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 388
    array-length v7, v0

    const/4 v8, 0x0

    :goto_2
    if-ge v8, v7, :cond_6

    aget-object v9, v0, v8

    .line 389
    invoke-interface {v9}, Lio/requery/meta/a;->aGW()Z

    move-result v10

    if-eqz v10, :cond_4

    .line 390
    invoke-direct {v1, v9}, Lio/requery/sql/u;->o(Lio/requery/meta/a;)Lio/requery/query/l;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 391
    :cond_4
    invoke-interface {v9}, Lio/requery/meta/a;->aGO()Z

    move-result v10

    if-nez v10, :cond_5

    .line 392
    invoke-static {v9}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v10

    .line 393
    invoke-interface {v4, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 395
    :cond_5
    :goto_3
    invoke-virtual {v6, v9}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 397
    :cond_6
    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v7

    new-array v7, v7, [Lio/requery/meta/a;

    invoke-virtual {v6, v7}, Ljava/util/LinkedHashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Lio/requery/meta/a;

    goto :goto_5

    .line 382
    :cond_7
    :goto_4
    iget-object v4, v1, Lio/requery/sql/u;->dID:Ljava/util/Set;

    .line 383
    iget-object v6, v1, Lio/requery/sql/u;->dIE:[Lio/requery/meta/a;

    .line 399
    :goto_5
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 400
    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 401
    iget-object v10, v1, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v10}, Lio/requery/meta/r;->aHj()Ldef/bts;

    move-result-object v10

    invoke-interface {v10, v9}, Ldef/bts;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lio/requery/proxy/i;

    .line 402
    invoke-virtual {v9}, Lio/requery/proxy/i;->aHz()Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_8

    .line 406
    invoke-interface {v7, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 404
    :cond_8
    new-instance v0, Lio/requery/sql/al;

    invoke-direct {v0}, Lio/requery/sql/al;-><init>()V

    throw v0

    .line 408
    :cond_9
    iget-object v8, v1, Lio/requery/sql/u;->dIC:Lio/requery/meta/n;

    invoke-static {v8}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v8

    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v8, v9}, Lio/requery/meta/n;->g(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lio/requery/query/f;

    .line 409
    iget-object v9, v1, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v9}, Lio/requery/meta/r;->xU()Z

    move-result v9

    if-eqz v9, :cond_c

    .line 410
    new-instance v9, Lio/requery/sql/u$4;

    invoke-direct {v9, v1, v2}, Lio/requery/sql/u$4;-><init>(Lio/requery/sql/u;Ljava/util/Collection;)V

    .line 419
    invoke-virtual {v1, v6}, Lio/requery/sql/u;->b([Lio/requery/meta/a;)Lio/requery/sql/ay;

    move-result-object v6

    .line 421
    new-instance v10, Lio/requery/sql/be;

    iget-object v11, v1, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    invoke-direct {v10, v11, v6}, Lio/requery/sql/be;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ay;)V

    .line 422
    new-instance v6, Lio/requery/query/element/k;

    sget-object v11, Lio/requery/query/element/QueryType;->SELECT:Lio/requery/query/element/QueryType;

    iget-object v12, v1, Lio/requery/sql/u;->dIA:Lio/requery/sql/s;

    .line 423
    invoke-interface {v12}, Lio/requery/sql/s;->aJK()Lio/requery/meta/f;

    move-result-object v12

    invoke-direct {v6, v11, v12, v10}, Lio/requery/query/element/k;-><init>(Lio/requery/query/element/QueryType;Lio/requery/meta/f;Lio/requery/query/element/l;)V

    .line 425
    invoke-virtual {v6, v4}, Lio/requery/query/element/k;->h(Ljava/util/Set;)Lio/requery/query/element/k;

    move-result-object v4

    invoke-virtual {v4, v8}, Lio/requery/query/element/k;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v4

    invoke-interface {v4}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/requery/query/aj;

    .line 426
    :try_start_0
    invoke-interface {v4, v9}, Lio/requery/query/aj;->a(Ldef/btr;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_10

    .line 427
    invoke-interface {v4}, Lio/requery/query/aj;->close()V

    goto/16 :goto_b

    :catchall_0
    move-exception v0

    move-object v2, v0

    goto :goto_7

    :catch_0
    move-exception v0

    move-object v3, v0

    .line 425
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_7
    if-eqz v4, :cond_b

    if-eqz v3, :cond_a

    .line 427
    :try_start_2
    invoke-interface {v4}, Lio/requery/query/aj;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_8

    :catch_1
    move-exception v0

    move-object v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_8

    :cond_a
    invoke-interface {v4}, Lio/requery/query/aj;->close()V

    :cond_b
    :goto_8
    throw v2

    .line 429
    :cond_c
    iget-object v6, v1, Lio/requery/sql/u;->dIB:Lio/requery/ae;

    invoke-interface {v6, v4}, Lio/requery/ae;->g(Ljava/util/Set;)Lio/requery/query/aq;

    move-result-object v6

    invoke-interface {v6, v8}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v6

    invoke-interface {v6}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/requery/query/aj;

    .line 430
    :try_start_3
    invoke-interface {v6}, Lio/requery/query/aj;->aHJ()Lio/requery/util/d;

    move-result-object v8

    :goto_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lio/requery/query/au;

    .line 431
    iget-object v10, v1, Lio/requery/sql/u;->dIC:Lio/requery/meta/n;

    invoke-interface {v9, v10}, Lio/requery/query/au;->get(Lio/requery/query/l;)Ljava/lang/Object;

    move-result-object v10

    .line 432
    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lio/requery/proxy/i;

    .line 433
    invoke-virtual {v10}, Lio/requery/proxy/i;->aHE()Ljava/lang/Object;

    move-result-object v11

    monitor-enter v11
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 434
    :try_start_4
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_a
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_e

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lio/requery/query/l;

    .line 435
    invoke-interface {v9, v13}, Lio/requery/query/au;->get(Lio/requery/query/l;)Ljava/lang/Object;

    move-result-object v14

    .line 436
    instance-of v15, v13, Lio/requery/query/b;

    if-eqz v15, :cond_d

    .line 437
    check-cast v13, Lio/requery/query/b;

    .line 438
    invoke-virtual {v13}, Lio/requery/query/b;->aHa()Lio/requery/query/l;

    move-result-object v13

    .line 440
    :cond_d
    check-cast v13, Lio/requery/meta/a;

    .line 441
    invoke-static {v13}, Lio/requery/sql/a;->n(Lio/requery/meta/a;)Lio/requery/meta/n;

    move-result-object v13

    .line 442
    sget-object v15, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    invoke-virtual {v10, v13, v14, v15}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;Lio/requery/proxy/PropertyState;)V

    goto :goto_a

    .line 444
    :cond_e
    monitor-exit v11

    goto :goto_9

    :catchall_1
    move-exception v0

    monitor-exit v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v0
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :cond_f
    if-eqz v6, :cond_10

    .line 446
    invoke-interface {v6}, Lio/requery/query/aj;->close()V

    :cond_10
    :goto_b
    if-eqz v0, :cond_12

    .line 450
    array-length v3, v0

    :goto_c
    if-ge v5, v3, :cond_12

    aget-object v4, v0, v5

    .line 451
    invoke-interface {v4}, Lio/requery/meta/a;->aGO()Z

    move-result v6

    if-eqz v6, :cond_11

    .line 452
    invoke-interface {v7}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_11

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lio/requery/proxy/i;

    .line 453
    invoke-direct {v1, v8, v4}, Lio/requery/sql/u;->b(Lio/requery/proxy/i;Lio/requery/meta/a;)V

    goto :goto_d

    :cond_11
    add-int/lit8 v5, v5, 0x1

    goto :goto_c

    :cond_12
    if-nez v2, :cond_13

    move-object/from16 v2, p1

    :cond_13
    return-object v2

    :catchall_2
    move-exception v0

    move-object v2, v0

    goto :goto_e

    :catch_2
    move-exception v0

    move-object v3, v0

    .line 429
    :try_start_6
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :goto_e
    if-eqz v6, :cond_15

    if-eqz v3, :cond_14

    .line 446
    :try_start_7
    invoke-interface {v6}, Lio/requery/query/aj;->close()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_f

    :catch_3
    move-exception v0

    move-object v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_f

    :cond_14
    invoke-interface {v6}, Lio/requery/query/aj;->close()V

    :cond_15
    :goto_f
    throw v2
.end method

.method public h(Ljava/lang/Object;Lio/requery/proxy/i;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 157
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 158
    iget-object v1, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v1}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/meta/a;

    .line 159
    iget-boolean v3, p0, Lio/requery/sql/u;->dFb:Z

    if-nez v3, :cond_1

    invoke-virtual {p2, v2}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object v3

    sget-object v4, Lio/requery/proxy/PropertyState;->LOADED:Lio/requery/proxy/PropertyState;

    if-ne v3, v4, :cond_0

    .line 160
    :cond_1
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 163
    :cond_2
    invoke-direct {p0, p1, p2, v0}, Lio/requery/sql/u;->a(Ljava/lang/Object;Lio/requery/proxy/i;Ljava/util/Set;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public i(Ljava/lang/Object;Lio/requery/proxy/i;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;",
            "Lio/requery/proxy/i<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 167
    iget-object v0, p0, Lio/requery/sql/u;->dCW:Lio/requery/meta/r;

    invoke-interface {v0}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lio/requery/sql/u;->a(Ljava/lang/Object;Lio/requery/proxy/i;Ljava/util/Set;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
