.class public Ldef/bsi;
.super Ljava/lang/Object;
.source "Generic.java"

# interfaces
.implements Lio/requery/sql/aq;


# instance fields
.field private final dKP:Lio/requery/sql/aa;

.field private final dKQ:Ldef/brx;

.field private final dKR:Lio/requery/sql/bt;

.field private final dKS:Ldef/bru;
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

.field private final dKT:Ldef/bru;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bru<",
            "Lio/requery/query/element/j;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lio/requery/sql/af;

    invoke-direct {v0}, Lio/requery/sql/af;-><init>()V

    iput-object v0, p0, Ldef/bsi;->dKP:Lio/requery/sql/aa;

    .line 49
    new-instance v0, Ldef/bry;

    invoke-direct {v0}, Ldef/bry;-><init>()V

    iput-object v0, p0, Ldef/bsi;->dKQ:Ldef/brx;

    .line 50
    new-instance v0, Lio/requery/sql/bs;

    invoke-direct {v0}, Lio/requery/sql/bs;-><init>()V

    iput-object v0, p0, Ldef/bsi;->dKR:Lio/requery/sql/bt;

    .line 51
    new-instance v0, Ldef/bsf;

    invoke-direct {v0}, Ldef/bsf;-><init>()V

    iput-object v0, p0, Ldef/bsi;->dKS:Ldef/bru;

    .line 52
    new-instance v0, Ldef/brz;

    invoke-direct {v0}, Ldef/brz;-><init>()V

    iput-object v0, p0, Ldef/bsi;->dKT:Ldef/bru;

    return-void
.end method


# virtual methods
.method public aKA()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public aKB()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aKC()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public aKD()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public aKE()Lio/requery/sql/aa;
    .locals 1

    .line 96
    iget-object v0, p0, Ldef/bsi;->dKP:Lio/requery/sql/aa;

    return-object v0
.end method

.method public aKF()Ldef/bru;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bru<",
            "Lio/requery/query/element/h;",
            ">;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Ldef/bsi;->dKQ:Ldef/brx;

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

    .line 111
    iget-object v0, p0, Ldef/bsi;->dKS:Ldef/bru;

    return-object v0
.end method

.method public aKH()Ldef/bru;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bru<",
            "Lio/requery/query/element/j;",
            ">;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Ldef/bsi;->dKT:Ldef/bru;

    return-object v0
.end method

.method public aKI()Lio/requery/sql/bt;
    .locals 1

    .line 106
    iget-object v0, p0, Ldef/bsi;->dKR:Lio/requery/sql/bt;

    return-object v0
.end method

.method public aKx()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aKy()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public aKz()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public b(Lio/requery/sql/ak;)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 121
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
