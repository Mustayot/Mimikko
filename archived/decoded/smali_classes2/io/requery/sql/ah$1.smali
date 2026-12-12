.class Lio/requery/sql/ah$1;
.super Ljava/lang/Object;
.source "InsertReturningOperation.java"

# interfaces
.implements Lio/requery/sql/ad;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/sql/ah;-><init>(Lio/requery/sql/bb;Ljava/util/Set;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dJv:Ljava/util/Set;


# direct methods
.method constructor <init>(Ljava/util/Set;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lio/requery/sql/ah$1;->dJv:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ILjava/sql/ResultSet;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    return-void
.end method

.method public aKq()[Ljava/lang/String;
    .locals 4

    .line 59
    iget-object v0, p0, Lio/requery/sql/ah$1;->dJv:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 61
    iget-object v1, p0, Lio/requery/sql/ah$1;->dJv:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/requery/query/l;

    .line 62
    invoke-interface {v3}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
