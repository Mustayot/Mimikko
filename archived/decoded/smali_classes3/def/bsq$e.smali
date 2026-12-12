.class Ldef/bsq$e;
.super Ldef/brz;
.source "SQLServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bsq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "e"
.end annotation


# instance fields
.field final synthetic dLd:Ldef/bsq;


# direct methods
.method private constructor <init>(Ldef/bsq;)V
    .locals 0

    .line 98
    iput-object p1, p0, Ldef/bsq$e;->dLd:Ldef/bsq;

    invoke-direct {p0}, Ldef/brz;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bsq;Ldef/bsq$1;)V
    .locals 0

    .line 98
    invoke-direct {p0, p1}, Ldef/bsq$e;-><init>(Ldef/bsq;)V

    return-void
.end method

.method private e(Lio/requery/query/element/k;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/element/k<",
            "*>;)V"
        }
    .end annotation

    .line 101
    invoke-virtual {p1}, Lio/requery/query/element/k;->aII()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 102
    invoke-virtual {p1}, Lio/requery/query/element/k;->aIK()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lio/requery/query/element/k;->aIK()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 103
    :cond_0
    invoke-virtual {p1}, Lio/requery/query/element/k;->aIW()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 104
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 105
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/meta/r;

    .line 106
    invoke-interface {v0}, Lio/requery/meta/r;->getAttributes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/meta/a;

    .line 107
    invoke-interface {v1}, Lio/requery/meta/a;->aGS()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 108
    check-cast v1, Lio/requery/query/l;

    invoke-virtual {p1, v1}, Lio/requery/query/element/k;->C(Lio/requery/query/l;)Lio/requery/query/y;

    :cond_2
    return-void
.end method


# virtual methods
.method public a(Ldef/bsa;Lio/requery/query/element/j;)V
    .locals 1

    .line 119
    instance-of v0, p2, Lio/requery/query/element/k;

    if-eqz v0, :cond_0

    .line 120
    move-object v0, p2

    check-cast v0, Lio/requery/query/element/k;

    invoke-direct {p0, v0}, Ldef/bsq$e;->e(Lio/requery/query/element/k;)V

    .line 122
    :cond_0
    invoke-super {p0, p1, p2}, Ldef/brz;->a(Ldef/bsa;Lio/requery/query/element/j;)V

    return-void
.end method

.method public bridge synthetic a(Ldef/bsa;Ljava/lang/Object;)V
    .locals 0

    .line 98
    check-cast p2, Lio/requery/query/element/j;

    invoke-virtual {p0, p1, p2}, Ldef/bsq$e;->a(Ldef/bsa;Lio/requery/query/element/j;)V

    return-void
.end method
