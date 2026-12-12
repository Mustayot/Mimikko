.class Ldef/bsm$d;
.super Ldef/bsf;
.source "Oracle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "d"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 85
    invoke-direct {p0}, Ldef/bsf;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bsm$1;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Ldef/bsm$d;-><init>()V

    return-void
.end method


# virtual methods
.method protected b(Ldef/bsa;Ljava/util/Map;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bsa;",
            "Ljava/util/Map<",
            "Lio/requery/query/l<",
            "*>;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 89
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Lio/requery/sql/av;->aKK()Lio/requery/sql/av;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Lio/requery/sql/Keyword;

    sget-object v3, Lio/requery/sql/Keyword;->SELECT:Lio/requery/sql/Keyword;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 91
    invoke-virtual {v0, v2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object v0

    .line 92
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    new-instance v3, Ldef/bsm$d$1;

    invoke-direct {v3, p0, p1, p2}, Ldef/bsm$d$1;-><init>(Ldef/bsm$d;Ldef/bsa;Ljava/util/Map;)V

    invoke-virtual {v0, v2, v3}, Lio/requery/sql/av;->a(Ljava/lang/Iterable;Lio/requery/sql/av$a;)Lio/requery/sql/av;

    move-result-object p1

    .line 99
    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    new-array p2, v1, [Lio/requery/sql/Keyword;

    sget-object v0, Lio/requery/sql/Keyword;->FROM:Lio/requery/sql/Keyword;

    aput-object v0, p2, v4

    .line 100
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    move-result-object p1

    const-string p2, "DUAL "

    .line 101
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    .line 102
    invoke-virtual {p1}, Lio/requery/sql/av;->aKL()Lio/requery/sql/av;

    move-result-object p1

    const-string p2, " val "

    .line 103
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    return-void
.end method
