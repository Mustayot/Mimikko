.class Lio/requery/sql/ax;
.super Lio/requery/sql/as;
.source "RawTupleQuery.java"

# interfaces
.implements Ldef/btu;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/requery/sql/ax$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/as;",
        "Ldef/btu<",
        "Lio/requery/query/aj<",
        "Lio/requery/query/au;",
        ">;>;"
    }
.end annotation


# instance fields
.field private final dGz:Lio/requery/query/element/QueryType;

.field private final dJP:Lio/requery/sql/f;

.field private final sql:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/requery/sql/bb;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 52
    invoke-direct {p0, p1, v0}, Lio/requery/sql/as;-><init>(Lio/requery/sql/bb;Lio/requery/sql/ad;)V

    .line 53
    new-instance p1, Lio/requery/sql/ap;

    invoke-direct {p1, p2, p3}, Lio/requery/sql/ap;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Lio/requery/sql/ap;->aKw()Lio/requery/sql/ap;

    move-result-object p1

    .line 54
    invoke-virtual {p1}, Lio/requery/sql/ap;->aKv()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lio/requery/sql/ax;->sql:Ljava/lang/String;

    .line 55
    invoke-static {p2}, Lio/requery/sql/ax;->mE(Ljava/lang/String;)Lio/requery/query/element/QueryType;

    move-result-object p2

    iput-object p2, p0, Lio/requery/sql/ax;->dGz:Lio/requery/query/element/QueryType;

    .line 56
    new-instance p2, Lio/requery/sql/f;

    invoke-virtual {p1}, Lio/requery/sql/ap;->aKu()[Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p2, p1}, Lio/requery/sql/f;-><init>([Ljava/lang/Object;)V

    iput-object p2, p0, Lio/requery/sql/ax;->dJP:Lio/requery/sql/f;

    return-void
.end method

.method static synthetic a(Lio/requery/sql/ax;)Ljava/lang/String;
    .locals 0

    .line 45
    iget-object p0, p0, Lio/requery/sql/ax;->sql:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic b(Lio/requery/sql/ax;)Lio/requery/sql/f;
    .locals 0

    .line 45
    iget-object p0, p0, Lio/requery/sql/ax;->dJP:Lio/requery/sql/f;

    return-object p0
.end method

.method private static mE(Ljava/lang/String;)Lio/requery/query/element/QueryType;
    .locals 3

    const-string v0, " "

    .line 60
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v1, 0x0

    .line 64
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 66
    :try_start_0
    invoke-static {p0}, Lio/requery/query/element/QueryType;->valueOf(Ljava/lang/String;)Lio/requery/query/element/QueryType;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 68
    :catch_0
    sget-object p0, Lio/requery/query/element/QueryType;->SELECT:Lio/requery/query/element/QueryType;

    return-object p0

    .line 62
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid query "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public aKO()Lio/requery/query/aj;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/aj<",
            "Lio/requery/query/au;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 76
    :try_start_0
    iget-object v1, p0, Lio/requery/sql/ax;->dJE:Lio/requery/sql/bb;

    invoke-interface {v1}, Lio/requery/sql/bb;->getConnection()Ljava/sql/Connection;

    move-result-object v1

    .line 77
    iget-object v2, p0, Lio/requery/sql/ax;->sql:Ljava/lang/String;

    invoke-virtual {p0, v2, v1}, Lio/requery/sql/ax;->a(Ljava/lang/String;Ljava/sql/Connection;)Ljava/sql/PreparedStatement;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 78
    :try_start_1
    iget-object v3, p0, Lio/requery/sql/ax;->dJP:Lio/requery/sql/f;

    invoke-virtual {p0, v2, v3}, Lio/requery/sql/ax;->a(Ljava/sql/PreparedStatement;Lio/requery/sql/f;)V

    .line 79
    sget-object v3, Lio/requery/sql/ax$1;->dGT:[I

    iget-object v4, p0, Lio/requery/sql/ax;->dGz:Lio/requery/query/element/QueryType;

    invoke-virtual {v4}, Lio/requery/query/element/QueryType;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_0

    .line 82
    new-instance v1, Lio/requery/sql/ax$a;

    goto :goto_0

    .line 90
    :pswitch_0
    iget-object v0, p0, Lio/requery/sql/ax;->dJE:Lio/requery/sql/bb;

    invoke-interface {v0}, Lio/requery/sql/bb;->aKi()Lio/requery/sql/bj;

    move-result-object v0

    .line 91
    iget-object v3, p0, Lio/requery/sql/ax;->sql:Ljava/lang/String;

    iget-object v4, p0, Lio/requery/sql/ax;->dJP:Lio/requery/sql/f;

    invoke-interface {v0, v2, v3, v4}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;Ljava/lang/String;Lio/requery/sql/f;)V

    .line 92
    invoke-interface {v2}, Ljava/sql/PreparedStatement;->executeUpdate()I

    move-result v3

    .line 93
    invoke-interface {v0, v2, v3}, Lio/requery/sql/bj;->a(Ljava/sql/Statement;I)V

    .line 94
    new-instance v0, Lio/requery/query/ac;

    const/4 v4, 0x1

    invoke-direct {v0, v4}, Lio/requery/query/ac;-><init>(I)V

    const/4 v4, 0x0

    const-string v5, "count"

    .line 95
    invoke-static {v5}, Lio/requery/query/ad;->mx(Ljava/lang/String;)Lio/requery/query/ad;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v4, v5, v3}, Lio/requery/query/ac;->set(ILio/requery/query/l;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 97
    :try_start_2
    invoke-interface {v2}, Ljava/sql/PreparedStatement;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 100
    :try_start_3
    invoke-interface {v1}, Ljava/sql/Connection;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 104
    :catch_0
    :try_start_4
    new-instance v1, Lio/requery/sql/i;

    invoke-direct {v1, v0}, Lio/requery/sql/i;-><init>(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    return-object v1

    :catchall_0
    move-exception v0

    .line 100
    :try_start_5
    invoke-interface {v1}, Ljava/sql/Connection;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 102
    :catch_1
    :try_start_6
    throw v0

    .line 82
    :goto_0
    invoke-direct {v1, p0, v2, v0}, Lio/requery/sql/ax$a;-><init>(Lio/requery/sql/ax;Ljava/sql/PreparedStatement;Lio/requery/sql/ax$1;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    return-object v1

    :catch_2
    move-exception v0

    goto :goto_1

    :catch_3
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    .line 107
    :goto_1
    iget-object v1, p0, Lio/requery/sql/ax;->sql:Ljava/lang/String;

    invoke-static {v2, v0, v1}, Lio/requery/sql/bi;->closing(Ljava/sql/Statement;Ljava/lang/Throwable;Ljava/lang/String;)Lio/requery/sql/bi;

    move-result-object v0

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 45
    invoke-virtual {p0}, Lio/requery/sql/ax;->aKO()Lio/requery/query/aj;

    move-result-object v0

    return-object v0
.end method
