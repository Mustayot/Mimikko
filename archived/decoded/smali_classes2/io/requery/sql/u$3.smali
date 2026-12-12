.class Lio/requery/sql/u$3;
.super Ljava/lang/Object;
.source "EntityReader.java"

# interfaces
.implements Lio/requery/sql/av$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/u;->a(Ljava/lang/Object;Lio/requery/proxy/i;Ljava/util/Set;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/sql/av$a<",
        "Lio/requery/meta/a<",
        "TE;*>;>;"
    }
.end annotation


# instance fields
.field final synthetic dIF:Lio/requery/sql/u;


# direct methods
.method constructor <init>(Lio/requery/sql/u;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lio/requery/sql/u$3;->dIF:Lio/requery/sql/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 199
    check-cast p2, Lio/requery/meta/a;

    invoke-virtual {p0, p1, p2}, Lio/requery/sql/u$3;->b(Lio/requery/sql/av;Lio/requery/meta/a;)V

    return-void
.end method

.method public b(Lio/requery/sql/av;Lio/requery/meta/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Lio/requery/meta/a<",
            "TE;*>;)V"
        }
    .end annotation

    .line 202
    iget-object v0, p0, Lio/requery/sql/u$3;->dIF:Lio/requery/sql/u;

    invoke-static {v0}, Lio/requery/sql/u;->a(Lio/requery/sql/u;)Lio/requery/sql/s;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/s;->aJL()Lio/requery/sql/aq;

    move-result-object v0

    .line 203
    invoke-interface {v0}, Lio/requery/sql/aq;->aKI()Lio/requery/sql/bt;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/bt;->aKW()Ljava/lang/String;

    move-result-object v0

    .line 204
    invoke-interface {p2}, Lio/requery/meta/a;->aGW()Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 205
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    sget-object v0, Lio/requery/sql/Keyword;->AS:Lio/requery/sql/Keyword;

    .line 206
    invoke-virtual {p1, v0}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    move-result-object p1

    .line 207
    invoke-interface {p2}, Lio/requery/meta/a;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/requery/sql/av;->cM(Ljava/lang/Object;)Lio/requery/sql/av;

    move-result-object p1

    invoke-virtual {p1}, Lio/requery/sql/av;->aKM()Lio/requery/sql/av;

    goto :goto_0

    .line 209
    :cond_0
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    :goto_0
    return-void
.end method
