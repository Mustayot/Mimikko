.class Lio/requery/sql/bc$1;
.super Ljava/lang/Object;
.source "SchemaModifier.java"

# interfaces
.implements Ldef/btt;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/bc;->a(Lio/requery/meta/r;Lio/requery/sql/TableCreationMode;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btt<",
        "Lio/requery/meta/a;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic dJW:Lio/requery/sql/bc;


# direct methods
.method constructor <init>(Lio/requery/sql/bc;)V
    .locals 0

    .line 409
    iput-object p1, p0, Lio/requery/sql/bc$1;->dJW:Lio/requery/sql/bc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public p(Lio/requery/meta/a;)Z
    .locals 3

    .line 412
    invoke-interface {p1}, Lio/requery/meta/a;->aGW()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/requery/sql/bc$1;->dJW:Lio/requery/sql/bc;

    .line 413
    invoke-static {v0}, Lio/requery/sql/bc;->a(Lio/requery/sql/bc;)Lio/requery/sql/aq;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/aq;->aKI()Lio/requery/sql/bt;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/bt;->aKV()Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 416
    :cond_0
    iget-object v0, p0, Lio/requery/sql/bc$1;->dJW:Lio/requery/sql/bc;

    invoke-static {v0}, Lio/requery/sql/bc;->a(Lio/requery/sql/bc;)Lio/requery/sql/aq;

    move-result-object v0

    invoke-interface {v0}, Lio/requery/sql/aq;->aKx()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 417
    invoke-interface {p1}, Lio/requery/meta/a;->aGP()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {p1}, Lio/requery/meta/a;->aGO()Z

    move-result p1

    if-nez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 419
    :cond_2
    invoke-interface {p1}, Lio/requery/meta/a;->aGP()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-interface {p1}, Lio/requery/meta/a;->aGO()Z

    move-result p1

    if-nez p1, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method public synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 409
    check-cast p1, Lio/requery/meta/a;

    invoke-virtual {p0, p1}, Lio/requery/sql/bc$1;->p(Lio/requery/meta/a;)Z

    move-result p1

    return p1
.end method
