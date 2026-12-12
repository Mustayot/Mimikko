.class Lio/requery/util/k;
.super Ljava/lang/Object;
.source "ObservableCollectionIterator.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final dLl:Lio/requery/util/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/util/e<",
            "TT;>;"
        }
    .end annotation
.end field

.field private dLm:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Collection;Lio/requery/util/e;)V
    .locals 0
    .param p1    # Ljava/util/Collection;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .param p2    # Lio/requery/util/e;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "TT;>;",
            "Lio/requery/util/e<",
            "TT;>;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lio/requery/util/k;->iterator:Ljava/util/Iterator;

    .line 29
    iput-object p2, p0, Lio/requery/util/k;->dLl:Lio/requery/util/e;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 34
    iget-object v0, p0, Lio/requery/util/k;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lio/requery/util/k;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lio/requery/util/k;->dLm:Ljava/lang/Object;

    .line 40
    iget-object v0, p0, Lio/requery/util/k;->dLm:Ljava/lang/Object;

    return-object v0
.end method

.method public remove()V
    .locals 2

    .line 45
    iget-object v0, p0, Lio/requery/util/k;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 46
    iget-object v0, p0, Lio/requery/util/k;->dLl:Lio/requery/util/e;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/requery/util/k;->dLm:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 47
    iget-object v0, p0, Lio/requery/util/k;->dLl:Lio/requery/util/e;

    iget-object v1, p0, Lio/requery/util/k;->dLm:Ljava/lang/Object;

    invoke-interface {v0, v1}, Lio/requery/util/e;->bQ(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
