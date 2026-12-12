.class Lio/requery/sql/EntityWriter$1;
.super Ljava/lang/Object;
.source "EntityWriter.java"

# interfaces
.implements Ldef/btt;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/EntityWriter;-><init>(Lio/requery/meta/r;Lio/requery/sql/s;Lio/requery/ae;)V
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


# direct methods
.method constructor <init>(Lio/requery/sql/EntityWriter;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lio/requery/sql/EntityWriter$1;->dIV:Lio/requery/sql/EntityWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public p(Lio/requery/meta/a;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;)Z"
        }
    .end annotation

    .line 142
    invoke-interface {p1}, Lio/requery/meta/a;->aGQ()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lio/requery/meta/a;->aGS()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 143
    :goto_0
    invoke-interface {p1}, Lio/requery/meta/a;->aGW()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lio/requery/sql/EntityWriter$1;->dIV:Lio/requery/sql/EntityWriter;

    invoke-static {v3}, Lio/requery/sql/EntityWriter;->a(Lio/requery/sql/EntityWriter;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 144
    :goto_1
    invoke-interface {p1}, Lio/requery/meta/a;->aGO()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 145
    invoke-interface {p1}, Lio/requery/meta/a;->aGP()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-interface {p1}, Lio/requery/meta/a;->aGS()Z

    move-result v4

    if-nez v4, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    .line 146
    :goto_2
    invoke-interface {p1}, Lio/requery/meta/a;->isReadOnly()Z

    move-result p1

    if-nez v0, :cond_3

    if-nez v3, :cond_3

    if-nez v4, :cond_3

    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    :goto_3
    return v1
.end method

.method public synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 139
    check-cast p1, Lio/requery/meta/a;

    invoke-virtual {p0, p1}, Lio/requery/sql/EntityWriter$1;->p(Lio/requery/meta/a;)Z

    move-result p1

    return p1
.end method
