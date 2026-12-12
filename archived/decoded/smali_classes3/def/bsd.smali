.class public final Ldef/bsd;
.super Ljava/lang/Object;
.source "StatementGenerator.java"

# interfaces
.implements Ldef/bru;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bru<",
        "Lio/requery/query/element/k<",
        "*>;>;"
    }
.end annotation


# instance fields
.field private dKD:Ldef/bru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bru<",
            "Lio/requery/query/element/n;",
            ">;"
        }
    .end annotation
.end field

.field private dKE:Ldef/bru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bru<",
            "Lio/requery/query/element/k<",
            "*>;>;"
        }
    .end annotation
.end field

.field private dKF:Ldef/bru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bru<",
            "Ljava/util/Map<",
            "Lio/requery/query/l<",
            "*>;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private dKG:Ldef/bru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bru<",
            "Ljava/util/Map<",
            "Lio/requery/query/l<",
            "*>;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private dKH:Ldef/bru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bru<",
            "Lio/requery/query/element/q;",
            ">;"
        }
    .end annotation
.end field

.field private dKI:Ldef/bru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bru<",
            "Lio/requery/query/element/d;",
            ">;"
        }
    .end annotation
.end field

.field private dKJ:Ldef/bru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bru<",
            "Lio/requery/query/element/j;",
            ">;"
        }
    .end annotation
.end field

.field private dKK:Ldef/bru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bru<",
            "Lio/requery/query/element/h;",
            ">;"
        }
    .end annotation
.end field

.field private dKL:Ldef/bru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bru<",
            "Lio/requery/query/element/o;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lio/requery/sql/aq;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Ldef/bsb;

    invoke-direct {v0}, Ldef/bsb;-><init>()V

    iput-object v0, p0, Ldef/bsd;->dKD:Ldef/bru;

    .line 51
    new-instance v0, Ldef/brw;

    invoke-direct {v0}, Ldef/brw;-><init>()V

    iput-object v0, p0, Ldef/bsd;->dKE:Ldef/bru;

    .line 52
    new-instance v0, Ldef/bse;

    invoke-direct {v0}, Ldef/bse;-><init>()V

    iput-object v0, p0, Ldef/bsd;->dKF:Ldef/bru;

    .line 53
    invoke-interface {p1}, Lio/requery/sql/aq;->aKG()Ldef/bru;

    move-result-object v0

    iput-object v0, p0, Ldef/bsd;->dKG:Ldef/bru;

    .line 54
    new-instance v0, Ldef/bsg;

    invoke-direct {v0}, Ldef/bsg;-><init>()V

    iput-object v0, p0, Ldef/bsd;->dKH:Ldef/bru;

    .line 55
    new-instance v0, Ldef/brv;

    invoke-direct {v0}, Ldef/brv;-><init>()V

    iput-object v0, p0, Ldef/bsd;->dKI:Ldef/bru;

    .line 56
    invoke-interface {p1}, Lio/requery/sql/aq;->aKH()Ldef/bru;

    move-result-object v0

    iput-object v0, p0, Ldef/bsd;->dKJ:Ldef/bru;

    .line 57
    invoke-interface {p1}, Lio/requery/sql/aq;->aKF()Ldef/bru;

    move-result-object p1

    iput-object p1, p0, Ldef/bsd;->dKK:Ldef/bru;

    .line 58
    new-instance p1, Ldef/bsc;

    invoke-direct {p1}, Ldef/bsc;-><init>()V

    iput-object p1, p0, Ldef/bsd;->dKL:Ldef/bru;

    return-void
.end method

.method private static v(Ljava/util/Map;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lio/requery/query/l<",
            "*>;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Lio/requery/query/l<",
            "*>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 94
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 95
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot generate update statement with an empty set of values"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public a(Ldef/bsa;Lio/requery/query/element/k;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bsa;",
            "Lio/requery/query/element/k<",
            "*>;)V"
        }
    .end annotation

    .line 63
    invoke-interface {p1}, Ldef/bsa;->aKX()Lio/requery/sql/av;

    move-result-object v0

    .line 64
    sget-object v1, Ldef/bsd$1;->dGT:[I

    invoke-virtual {p2}, Lio/requery/query/element/k;->aIL()Lio/requery/query/element/QueryType;

    move-result-object v2

    invoke-virtual {v2}, Lio/requery/query/element/QueryType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 82
    :pswitch_0
    new-array v1, v2, [Lio/requery/sql/Keyword;

    sget-object v2, Lio/requery/sql/Keyword;->TRUNCATE:Lio/requery/sql/Keyword;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 83
    invoke-interface {p1}, Ldef/bsa;->aLa()V

    goto :goto_0

    :pswitch_1
    const/4 v1, 0x2

    .line 78
    new-array v1, v1, [Lio/requery/sql/Keyword;

    sget-object v4, Lio/requery/sql/Keyword;->DELETE:Lio/requery/sql/Keyword;

    aput-object v4, v1, v3

    sget-object v3, Lio/requery/sql/Keyword;->FROM:Lio/requery/sql/Keyword;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lio/requery/sql/av;->a([Lio/requery/sql/Keyword;)Lio/requery/sql/av;

    .line 79
    invoke-interface {p1}, Ldef/bsa;->aLa()V

    goto :goto_0

    .line 75
    :pswitch_2
    iget-object v0, p0, Ldef/bsd;->dKG:Ldef/bru;

    invoke-virtual {p2}, Lio/requery/query/element/k;->aIQ()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Ldef/bsd;->v(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ldef/bru;->a(Ldef/bsa;Ljava/lang/Object;)V

    goto :goto_0

    .line 72
    :pswitch_3
    iget-object v0, p0, Ldef/bsd;->dKF:Ldef/bru;

    invoke-virtual {p2}, Lio/requery/query/element/k;->aIQ()Ljava/util/Map;

    move-result-object v1

    invoke-static {v1}, Ldef/bsd;->v(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ldef/bru;->a(Ldef/bsa;Ljava/lang/Object;)V

    goto :goto_0

    .line 69
    :pswitch_4
    iget-object v0, p0, Ldef/bsd;->dKE:Ldef/bru;

    invoke-interface {v0, p1, p2}, Ldef/bru;->a(Ldef/bsa;Ljava/lang/Object;)V

    goto :goto_0

    .line 66
    :pswitch_5
    iget-object v0, p0, Ldef/bsd;->dKD:Ldef/bru;

    invoke-interface {v0, p1, p2}, Ldef/bru;->a(Ldef/bsa;Ljava/lang/Object;)V

    .line 86
    :goto_0
    iget-object v0, p0, Ldef/bsd;->dKH:Ldef/bru;

    invoke-interface {v0, p1, p2}, Ldef/bru;->a(Ldef/bsa;Ljava/lang/Object;)V

    .line 87
    iget-object v0, p0, Ldef/bsd;->dKI:Ldef/bru;

    invoke-interface {v0, p1, p2}, Ldef/bru;->a(Ldef/bsa;Ljava/lang/Object;)V

    .line 88
    iget-object v0, p0, Ldef/bsd;->dKJ:Ldef/bru;

    invoke-interface {v0, p1, p2}, Ldef/bru;->a(Ldef/bsa;Ljava/lang/Object;)V

    .line 89
    iget-object v0, p0, Ldef/bsd;->dKK:Ldef/bru;

    invoke-interface {v0, p1, p2}, Ldef/bru;->a(Ldef/bsa;Ljava/lang/Object;)V

    .line 90
    iget-object v0, p0, Ldef/bsd;->dKL:Ldef/bru;

    invoke-interface {v0, p1, p2}, Ldef/bru;->a(Ldef/bsa;Ljava/lang/Object;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 36
    check-cast p2, Lio/requery/query/element/k;

    invoke-virtual {p0, p1, p2}, Ldef/bsd;->a(Ldef/bsa;Lio/requery/query/element/k;)V

    return-void
.end method
