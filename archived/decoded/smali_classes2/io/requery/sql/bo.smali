.class Lio/requery/sql/bo;
.super Ljava/lang/Object;
.source "TransactionScope.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final dDl:Z

.field private final dKh:Lio/requery/sql/x;


# direct methods
.method constructor <init>(Ldef/btu;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btu<",
            "+",
            "Lio/requery/sql/x;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, p1, v0}, Lio/requery/sql/bo;-><init>(Ldef/btu;Ljava/util/Set;)V

    return-void
.end method

.method constructor <init>(Ldef/btu;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btu<",
            "+",
            "Lio/requery/sql/x;",
            ">;",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-interface {p1}, Ldef/btu;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/sql/x;

    iput-object p1, p0, Lio/requery/sql/bo;->dKh:Lio/requery/sql/x;

    .line 38
    iget-object p1, p0, Lio/requery/sql/bo;->dKh:Lio/requery/sql/x;

    invoke-interface {p1}, Lio/requery/sql/x;->active()Z

    move-result p1

    if-nez p1, :cond_0

    .line 39
    iget-object p1, p0, Lio/requery/sql/bo;->dKh:Lio/requery/sql/x;

    invoke-interface {p1}, Lio/requery/sql/x;->aFY()Lio/requery/ak;

    const/4 p1, 0x1

    .line 40
    iput-boolean p1, p0, Lio/requery/sql/bo;->dDl:Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 42
    iput-boolean p1, p0, Lio/requery/sql/bo;->dDl:Z

    :goto_0
    if-eqz p2, :cond_1

    .line 46
    iget-object p1, p0, Lio/requery/sql/bo;->dKh:Lio/requery/sql/x;

    invoke-interface {p1, p2}, Lio/requery/sql/x;->l(Ljava/util/Collection;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 58
    iget-boolean v0, p0, Lio/requery/sql/bo;->dDl:Z

    if-eqz v0, :cond_0

    .line 59
    iget-object v0, p0, Lio/requery/sql/bo;->dKh:Lio/requery/sql/x;

    invoke-interface {v0}, Lio/requery/sql/x;->close()V

    :cond_0
    return-void
.end method

.method public commit()V
    .locals 1

    .line 51
    iget-boolean v0, p0, Lio/requery/sql/bo;->dDl:Z

    if-eqz v0, :cond_0

    .line 52
    iget-object v0, p0, Lio/requery/sql/bo;->dKh:Lio/requery/sql/x;

    invoke-interface {v0}, Lio/requery/sql/x;->commit()V

    :cond_0
    return-void
.end method
