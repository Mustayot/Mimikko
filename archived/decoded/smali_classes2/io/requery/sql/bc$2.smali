.class Lio/requery/sql/bc$2;
.super Ljava/lang/Object;
.source "SchemaModifier.java"

# interfaces
.implements Lio/requery/sql/av$a;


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
        "Lio/requery/sql/av$a<",
        "Lio/requery/meta/a<",
        "TT;*>;>;"
    }
.end annotation


# instance fields
.field final synthetic dJW:Lio/requery/sql/bc;


# direct methods
.method constructor <init>(Lio/requery/sql/bc;)V
    .locals 0

    .line 452
    iput-object p1, p0, Lio/requery/sql/bc$2;->dJW:Lio/requery/sql/bc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic a(Lio/requery/sql/av;Ljava/lang/Object;)V
    .locals 0

    .line 452
    check-cast p2, Lio/requery/meta/a;

    invoke-virtual {p0, p1, p2}, Lio/requery/sql/bc$2;->b(Lio/requery/sql/av;Lio/requery/meta/a;)V

    return-void
.end method

.method public b(Lio/requery/sql/av;Lio/requery/meta/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/av;",
            "Lio/requery/meta/a<",
            "TT;*>;)V"
        }
    .end annotation

    .line 455
    invoke-virtual {p1, p2}, Lio/requery/sql/av;->r(Lio/requery/meta/a;)Lio/requery/sql/av;

    return-void
.end method
