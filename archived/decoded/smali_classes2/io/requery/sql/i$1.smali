.class Lio/requery/sql/i$1;
.super Ljava/lang/Object;
.source "CollectionResult.java"

# interfaces
.implements Lio/requery/util/d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/i;->cl(II)Lio/requery/util/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/requery/util/d<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dHK:Ljava/util/Iterator;

.field final synthetic dHL:Lio/requery/sql/i;


# direct methods
.method constructor <init>(Lio/requery/sql/i;Ljava/util/Iterator;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lio/requery/sql/i$1;->dHL:Lio/requery/sql/i;

    iput-object p2, p0, Lio/requery/sql/i$1;->dHK:Ljava/util/Iterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    return-void
.end method

.method public hasNext()Z
    .locals 1

    .line 62
    iget-object v0, p0, Lio/requery/sql/i$1;->dHK:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lio/requery/sql/i$1;->dHK:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
