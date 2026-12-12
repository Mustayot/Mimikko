.class final Ldef/bre$2;
.super Ljava/lang/Object;
.source "ReactiveSupport.java"

# interfaces
.implements Lio/reactivex/functions/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bre;->a(Ldef/brc;)Lio/reactivex/Observable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Predicate<",
        "Ljava/util/Set<",
        "Lio/requery/meta/r<",
        "*>;>;>;"
    }
.end annotation


# instance fields
.field final synthetic dHl:Lio/requery/query/element/k;


# direct methods
.method constructor <init>(Lio/requery/query/element/k;)V
    .locals 0

    .line 49
    iput-object p1, p0, Ldef/bre$2;->dHl:Lio/requery/query/element/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public j(Ljava/util/Set;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lio/requery/meta/r<",
            "*>;>;)Z"
        }
    .end annotation

    .line 52
    iget-object v0, p0, Ldef/bre$2;->dHl:Lio/requery/query/element/k;

    invoke-virtual {v0}, Lio/requery/query/element/k;->aIW()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0, p1}, Ljava/util/Collections;->disjoint(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ldef/bre$2;->dHl:Lio/requery/query/element/k;

    .line 53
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

    :goto_1
    return p1
.end method

.method public synthetic test(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    check-cast p1, Ljava/util/Set;

    invoke-virtual {p0, p1}, Ldef/bre$2;->j(Ljava/util/Set;)Z

    move-result p1

    return p1
.end method
