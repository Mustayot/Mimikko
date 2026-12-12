.class Lio/requery/sql/u$4;
.super Ljava/lang/Object;
.source "EntityReader.java"

# interfaces
.implements Ldef/btr;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/u;->g(Ljava/lang/Iterable;[Lio/requery/meta/a;)Ljava/lang/Iterable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btr<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dIF:Lio/requery/sql/u;

.field final synthetic dIH:Ljava/util/Collection;


# direct methods
.method constructor <init>(Lio/requery/sql/u;Ljava/util/Collection;)V
    .locals 0

    .line 410
    iput-object p1, p0, Lio/requery/sql/u$4;->dIF:Lio/requery/sql/u;

    iput-object p2, p0, Lio/requery/sql/u$4;->dIH:Ljava/util/Collection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 413
    iget-object v0, p0, Lio/requery/sql/u$4;->dIH:Ljava/util/Collection;

    if-eqz v0, :cond_0

    .line 414
    iget-object v0, p0, Lio/requery/sql/u$4;->dIH:Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
