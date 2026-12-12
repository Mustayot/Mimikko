.class public Ldef/bsm;
.super Ldef/bsi;
.source "Oracle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bsm$b;,
        Ldef/bsm$a;,
        Ldef/bsm$c;,
        Ldef/bsm$d;
    }
.end annotation


# instance fields
.field private final dKX:Ldef/bsm$b;

.field private final dKY:Ldef/bsf;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 50
    invoke-direct {p0}, Ldef/bsi;-><init>()V

    .line 51
    new-instance v0, Ldef/bsm$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bsm$b;-><init>(Ldef/bsm$1;)V

    iput-object v0, p0, Ldef/bsm;->dKX:Ldef/bsm$b;

    .line 52
    new-instance v0, Ldef/bsm$d;

    invoke-direct {v0, v1}, Ldef/bsm$d;-><init>(Ldef/bsm$1;)V

    iput-object v0, p0, Ldef/bsm;->dKY:Ldef/bsf;

    return-void
.end method


# virtual methods
.method public aKC()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aKE()Lio/requery/sql/aa;
    .locals 1

    .line 72
    iget-object v0, p0, Ldef/bsm;->dKX:Ldef/bsm$b;

    return-object v0
.end method

.method public aKG()Ldef/bru;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bru<",
            "Ljava/util/Map<",
            "Lio/requery/query/l<",
            "*>;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Ldef/bsm;->dKY:Ldef/bsf;

    return-object v0
.end method

.method public aKz()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public b(Lio/requery/sql/ak;)V
    .locals 3

    .line 57
    invoke-super {p0, p1}, Ldef/bsi;->b(Lio/requery/sql/ak;)V

    .line 58
    new-instance v0, Ldef/bsm$c;

    const/4 v1, -0x2

    invoke-direct {v0, v1}, Ldef/bsm$c;-><init>(I)V

    invoke-interface {p1, v1, v0}, Lio/requery/sql/ak;->a(ILio/requery/sql/z;)Lio/requery/sql/ak;

    .line 59
    new-instance v0, Ldef/bsm$c;

    const/4 v1, -0x3

    invoke-direct {v0, v1}, Ldef/bsm$c;-><init>(I)V

    invoke-interface {p1, v1, v0}, Lio/requery/sql/ak;->a(ILio/requery/sql/z;)Lio/requery/sql/ak;

    .line 60
    new-instance v0, Ldef/bsm$a;

    invoke-direct {v0}, Ldef/bsm$a;-><init>()V

    const/16 v1, 0x10

    invoke-interface {p1, v1, v0}, Lio/requery/sql/ak;->a(ILio/requery/sql/z;)Lio/requery/sql/ak;

    .line 61
    new-instance v0, Ldef/bqo$b;

    const-string v1, "dbms_random.value"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ldef/bqo$b;-><init>(Ljava/lang/String;Z)V

    const-class v1, Ldef/bqt;

    invoke-interface {p1, v0, v1}, Lio/requery/sql/ak;->a(Ldef/bqo$b;Ljava/lang/Class;)Lio/requery/sql/ak;

    .line 62
    new-instance v0, Ldef/bqo$b;

    const-string v1, "current_date"

    invoke-direct {v0, v1, v2}, Ldef/bqo$b;-><init>(Ljava/lang/String;Z)V

    const-class v1, Ldef/bqs;

    invoke-interface {p1, v0, v1}, Lio/requery/sql/ak;->a(Ldef/bqo$b;Ljava/lang/Class;)Lio/requery/sql/ak;

    return-void
.end method
