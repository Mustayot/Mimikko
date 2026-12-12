.class final Ldef/brp$2;
.super Ljava/lang/Object;
.source "RxSupport.java"

# interfaces
.implements Lrx/functions/Func1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/brp;->a(Ldef/brn;)Lrx/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lrx/functions/Func1<",
        "Ljava/util/Set<",
        "Lio/requery/meta/r<",
        "*>;>;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dHl:Lio/requery/query/element/k;


# direct methods
.method constructor <init>(Lio/requery/query/element/k;)V
    .locals 0

    .line 50
    iput-object p1, p0, Ldef/brp$2;->dHl:Lio/requery/query/element/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic cE(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 50
    check-cast p1, Ljava/util/Set;

    invoke-virtual {p0, p1}, Ldef/brp$2;->l(Ljava/util/Set;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public l(Ljava/util/Set;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)",
            "Ljava/lang/Boolean;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Ldef/brp$2;->dHl:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aIW()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0, p1}, Ljava/util/Collections;->disjoint(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/brp$2;->dHl:Lio/requery/query/element/k;

    .line 54
    invoke-virtual {v0}, Lio/requery/query/element/k;->aIW()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0, p1}, Lio/requery/meta/u;->b(Ljava/util/Set;Ljava/util/Set;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 53
    :goto_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
