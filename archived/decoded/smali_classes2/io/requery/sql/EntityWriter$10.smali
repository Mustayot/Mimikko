.class Lio/requery/sql/EntityWriter$10;
.super Ljava/lang/Object;
.source "EntityWriter.java"

# interfaces
.implements Ldef/btt;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/EntityWriter;->b(Ljava/lang/Object;Lio/requery/proxy/i;[Lio/requery/meta/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btt<",
        "Lio/requery/meta/a<",
        "TE;*>;>;"
    }
.end annotation


# instance fields
.field final synthetic dIV:Lio/requery/sql/EntityWriter;

.field final synthetic dJf:Ljava/util/List;


# direct methods
.method constructor <init>(Lio/requery/sql/EntityWriter;Ljava/util/List;)V
    .locals 0

    .line 533
    iput-object p1, p0, Lio/requery/sql/EntityWriter$10;->dIV:Lio/requery/sql/EntityWriter;

    iput-object p2, p0, Lio/requery/sql/EntityWriter$10;->dJf:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public p(Lio/requery/meta/a;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;)Z"
        }
    .end annotation

    .line 536
    iget-object v0, p0, Lio/requery/sql/EntityWriter$10;->dJf:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lio/requery/meta/a;->aGO()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 533
    check-cast p1, Lio/requery/meta/a;

    invoke-virtual {p0, p1}, Lio/requery/sql/EntityWriter$10;->p(Lio/requery/meta/a;)Z

    move-result p1

    return p1
.end method
