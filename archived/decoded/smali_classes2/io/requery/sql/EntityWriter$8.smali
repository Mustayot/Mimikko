.class Lio/requery/sql/EntityWriter$8;
.super Ljava/lang/Object;
.source "EntityWriter.java"

# interfaces
.implements Ldef/btt;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/EntityWriter;->b(Lio/requery/proxy/i;)Ldef/btt;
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

.field final synthetic dIY:Lio/requery/proxy/i;


# direct methods
.method constructor <init>(Lio/requery/sql/EntityWriter;Lio/requery/proxy/i;)V
    .locals 0

    .line 471
    iput-object p1, p0, Lio/requery/sql/EntityWriter$8;->dIV:Lio/requery/sql/EntityWriter;

    iput-object p2, p0, Lio/requery/sql/EntityWriter$8;->dIY:Lio/requery/proxy/i;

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

    .line 474
    invoke-interface {p1}, Lio/requery/meta/a;->aGx()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/requery/sql/EntityWriter$8;->dIY:Lio/requery/proxy/i;

    .line 475
    invoke-virtual {v0, p1}, Lio/requery/proxy/i;->l(Lio/requery/meta/a;)Lio/requery/proxy/PropertyState;

    move-result-object p1

    sget-object v0, Lio/requery/proxy/PropertyState;->MODIFIED:Lio/requery/proxy/PropertyState;

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 471
    check-cast p1, Lio/requery/meta/a;

    invoke-virtual {p0, p1}, Lio/requery/sql/EntityWriter$8;->p(Lio/requery/meta/a;)Z

    move-result p1

    return p1
.end method
