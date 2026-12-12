.class Lio/requery/sql/aw$a;
.super Lio/requery/query/d;
.source "RawEntityQuery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/sql/aw;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/query/d<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final dJI:Ljava/sql/PreparedStatement;

.field final synthetic dJQ:Lio/requery/sql/aw;


# direct methods
.method private constructor <init>(Lio/requery/sql/aw;Ljava/sql/PreparedStatement;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lio/requery/sql/aw$a;->dJQ:Lio/requery/sql/aw;

    invoke-direct {p0}, Lio/requery/query/d;-><init>()V

    .line 80
    iput-object p2, p0, Lio/requery/sql/aw$a;->dJI:Ljava/sql/PreparedStatement;

    return-void
.end method

.method synthetic constructor <init>(Lio/requery/sql/aw;Ljava/sql/PreparedStatement;Lio/requery/sql/aw$1;)V
    .locals 0

    .line 75
    invoke-direct {p0, p1, p2}, Lio/requery/sql/aw$a;-><init>(Lio/requery/sql/aw;Ljava/sql/PreparedStatement;)V

    return-void
.end method


# virtual methods
.method public cl(II)Lio/requery/util/d;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lio/requery/util/d<",
            "TE;>;"
        }
    .end annotation

    .line 86
    :try_start_0
    iget-object p1, p0, Lio/requery/sql/aw$a;->dJQ:Lio/requery/sql/aw;

    iget-object p1, p1, Lio/requery/sql/aw;->dJE:Lio/requery/sql/bb;

    invoke-interface {p1}, Lio/requery/sql/bb;->aKi()Lio/requery/sql/bj;

    move-result-object p1

    .line 87
    iget-object p2, p0, Lio/requery/sql/aw$a;->dJI:Ljava/sql/PreparedStatement;

    iget-object v0, p0, Lio/requery/sql/aw$a;->dJQ:Lio/requery/sql/aw;

    invoke-static {v0}, Lio/requery/sql/aw;->a(Lio/requery/sql/aw;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/requery/sql/aw$a;->dJQ:Lio/requery/sql/aw;

    invoke-static {v1}, Lio/requery/sql/aw;->b(Lio/requery/sql/aw;)Lio/requery/sql/f;

    move-result-object v1

    invoke-interface {p1, p2, v0, v1}, Lio/requery/sql/bj;->b(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    .line 88
    iget-object p2, p0, Lio/requery/sql/aw$a;->dJI:Ljava/sql/PreparedStatement;

    invoke-interface {p2}, Ljava/sql/PreparedStatement;->executeQuery()Ljava/sql/ResultSet;

    move-result-object v2

    .line 89
    iget-object p2, p0, Lio/requery/sql/aw$a;->dJI:Ljava/sql/PreparedStatement;

    invoke-interface {p1, p2}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;)V

    .line 91
    invoke-interface {v2}, Ljava/sql/ResultSet;->getMetaData()Ljava/sql/ResultSetMetaData;

    move-result-object p1

    .line 93
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 94
    iget-object v0, p0, Lio/requery/sql/aw$a;->dJQ:Lio/requery/sql/aw;

    invoke-static {v0}, Lio/requery/sql/aw;->c(Lio/requery/sql/aw;)Lio/requery/meta/r;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    .line 95
    invoke-interface {v1}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 97
    :cond_0
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v1, 0x0

    .line 98
    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/sql/ResultSetMetaData;->getColumnCount()I

    move-result v3

    if-ge v1, v3, :cond_2

    add-int/lit8 v1, v1, 0x1

    .line 99
    invoke-interface {p1, v1}, Ljava/sql/ResultSetMetaData;->getColumnName(I)Ljava/lang/String;

    move-result-object v3

    .line 100
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/meta/a;

    if-eqz v3, :cond_1

    .line 102
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 105
    :cond_2
    new-instance p1, Lio/requery/sql/aw$a$1;

    invoke-direct {p1, p0}, Lio/requery/sql/aw$a$1;-><init>(Lio/requery/sql/aw$a;)V

    invoke-static {v0, p1}, Lio/requery/sql/a;->a(Ljava/util/Collection;Ldef/btt;)[Lio/requery/meta/a;

    move-result-object p1

    .line 112
    new-instance v1, Lio/requery/sql/v;

    iget-object p2, p0, Lio/requery/sql/aw$a;->dJQ:Lio/requery/sql/aw;

    invoke-static {p2}, Lio/requery/sql/aw;->d(Lio/requery/sql/aw;)Lio/requery/sql/u;

    move-result-object p2

    invoke-direct {v1, p2, p1}, Lio/requery/sql/v;-><init>(Lio/requery/sql/u;[Lio/requery/meta/a;)V

    .line 113
    new-instance p1, Lio/requery/sql/az;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lio/requery/sql/az;-><init>(Lio/requery/sql/ay;Ljava/sql/ResultSet;Ljava/util/Set;ZZ)V
    :try_end_0
    .catch Ljava/sql/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 115
    new-instance p2, Lio/requery/w;

    invoke-direct {p2, p1}, Lio/requery/w;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method
