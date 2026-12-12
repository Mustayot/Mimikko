.class public Ldef/bsp;
.super Ldef/bsi;
.source "PostgresSQL.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bsp$f;,
        Ldef/bsp$d;,
        Ldef/bsp$c;,
        Ldef/bsp$e;,
        Ldef/bsp$b;,
        Ldef/bsp$a;
    }
.end annotation


# instance fields
.field private final dKR:Lio/requery/sql/bt;

.field private final dLb:Ldef/bsp$c;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 59
    invoke-direct {p0}, Ldef/bsi;-><init>()V

    .line 60
    new-instance v0, Ldef/bsp$c;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bsp$c;-><init>(Ldef/bsp$1;)V

    iput-object v0, p0, Ldef/bsp;->dLb:Ldef/bsp$c;

    .line 61
    new-instance v0, Ldef/bsp$d;

    invoke-direct {v0, v1}, Ldef/bsp$d;-><init>(Ldef/bsp$1;)V

    iput-object v0, p0, Ldef/bsp;->dKR:Lio/requery/sql/bt;

    return-void
.end method


# virtual methods
.method public aKB()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public aKE()Lio/requery/sql/aa;
    .locals 1

    .line 76
    iget-object v0, p0, Ldef/bsp;->dLb:Ldef/bsp$c;

    return-object v0
.end method

.method public synthetic aKF()Ldef/bru;
    .locals 1

    .line 54
    invoke-virtual {p0}, Ldef/bsp;->aLc()Ldef/brx;

    move-result-object v0

    return-object v0
.end method

.method public aKG()Ldef/bru;
    .locals 2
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

    .line 101
    new-instance v0, Ldef/bsp$f;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bsp$f;-><init>(Ldef/bsp$1;)V

    return-object v0
.end method

.method public aKI()Lio/requery/sql/bt;
    .locals 1

    .line 96
    iget-object v0, p0, Ldef/bsp;->dKR:Lio/requery/sql/bt;

    return-object v0
.end method

.method public aKx()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public aLc()Ldef/brx;
    .locals 1

    .line 91
    new-instance v0, Ldef/brx;

    invoke-direct {v0}, Ldef/brx;-><init>()V

    return-object v0
.end method

.method public b(Lio/requery/sql/ak;)V
    .locals 2

    .line 81
    invoke-super {p0, p1}, Ldef/bsi;->b(Lio/requery/sql/ak;)V

    .line 82
    new-instance v0, Ldef/bsp$b;

    const/4 v1, -0x2

    invoke-direct {v0, v1}, Ldef/bsp$b;-><init>(I)V

    invoke-interface {p1, v1, v0}, Lio/requery/sql/ak;->a(ILio/requery/sql/z;)Lio/requery/sql/ak;

    .line 83
    new-instance v0, Ldef/bsp$b;

    const/4 v1, -0x3

    invoke-direct {v0, v1}, Ldef/bsp$b;-><init>(I)V

    invoke-interface {p1, v1, v0}, Lio/requery/sql/ak;->a(ILio/requery/sql/z;)Lio/requery/sql/ak;

    .line 84
    new-instance v0, Ldef/btq;

    invoke-direct {v0}, Ldef/btq;-><init>()V

    const/16 v1, -0x9

    invoke-interface {p1, v1, v0}, Lio/requery/sql/ak;->a(ILio/requery/sql/z;)Lio/requery/sql/ak;

    .line 85
    new-instance v0, Ldef/bsp$a;

    invoke-direct {v0}, Ldef/bsp$a;-><init>()V

    const/16 v1, 0x7d4

    invoke-interface {p1, v1, v0}, Lio/requery/sql/ak;->a(ILio/requery/sql/z;)Lio/requery/sql/ak;

    .line 86
    const-class v0, Ljava/util/UUID;

    new-instance v1, Ldef/bsp$e;

    invoke-direct {v1}, Ldef/bsp$e;-><init>()V

    invoke-interface {p1, v0, v1}, Lio/requery/sql/ak;->a(Ljava/lang/Class;Lio/requery/sql/z;)Lio/requery/sql/ak;

    return-void
.end method
