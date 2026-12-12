.class Lio/requery/sql/u$1;
.super Ljava/lang/Object;
.source "EntityReader.java"

# interfaces
.implements Ldef/btt;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/u;-><init>(Lio/requery/meta/r;Lio/requery/sql/s;Lio/requery/ae;)V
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
.field final synthetic dIF:Lio/requery/sql/u;


# direct methods
.method constructor <init>(Lio/requery/sql/u;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lio/requery/sql/u$1;->dIF:Lio/requery/sql/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public p(Lio/requery/meta/a;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/meta/a<",
            "TE;*>;)Z"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method public synthetic test(Ljava/lang/Object;)Z
    .locals 0

    .line 116
    check-cast p1, Lio/requery/meta/a;

    invoke-virtual {p0, p1}, Lio/requery/sql/u$1;->p(Lio/requery/meta/a;)Z

    move-result p1

    return p1
.end method
