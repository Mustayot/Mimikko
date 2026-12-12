.class public Lio/requery/sql/i;
.super Lio/requery/query/d;
.source "CollectionResult.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/query/d<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private dHJ:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 34
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/requery/sql/i;-><init>(Ljava/util/Collection;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 41
    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/requery/sql/i;-><init>(Ljava/util/Collection;)V

    return-void
.end method

.method constructor <init>(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "TE;>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 48
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/requery/query/d;-><init>(Ljava/lang/Integer;)V

    .line 49
    iput-object p1, p0, Lio/requery/sql/i;->dHJ:Ljava/util/Collection;

    return-void
.end method


# virtual methods
.method public cl(II)Lio/requery/util/d;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lio/requery/util/d<",
            "TE;>;"
        }
    .end annotation

    .line 54
    iget-object p1, p0, Lio/requery/sql/i;->dHJ:Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 55
    new-instance p2, Lio/requery/sql/i$1;

    invoke-direct {p2, p0, p1}, Lio/requery/sql/i$1;-><init>(Lio/requery/sql/i;Ljava/util/Iterator;)V

    return-object p2
.end method
