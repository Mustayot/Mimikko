.class public Ldef/bsj;
.super Ldef/bsi;
.source "H2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bsj$a;
    }
.end annotation


# instance fields
.field private final dKU:Lio/requery/sql/b;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Ldef/bsi;-><init>()V

    .line 46
    new-instance v0, Lio/requery/sql/b;

    invoke-direct {v0}, Lio/requery/sql/b;-><init>()V

    iput-object v0, p0, Ldef/bsj;->dKU:Lio/requery/sql/b;

    return-void
.end method


# virtual methods
.method public aKE()Lio/requery/sql/aa;
    .locals 1

    .line 51
    iget-object v0, p0, Ldef/bsj;->dKU:Lio/requery/sql/b;

    return-object v0
.end method

.method public synthetic aKF()Ldef/bru;
    .locals 1

    .line 41
    invoke-virtual {p0}, Ldef/bsj;->aLc()Ldef/brx;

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

    .line 61
    new-instance v0, Ldef/bsj$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ldef/bsj$a;-><init>(Ldef/bsj$1;)V

    return-object v0
.end method

.method public aLc()Ldef/brx;
    .locals 1

    .line 56
    new-instance v0, Ldef/brx;

    invoke-direct {v0}, Ldef/brx;-><init>()V

    return-object v0
.end method
