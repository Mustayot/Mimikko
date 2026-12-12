.class public Lio/requery/query/am;
.super Lio/requery/query/m;
.source "RowExpression.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/query/m<",
        "Ljava/util/Collection<",
        "*>;>;"
    }
.end annotation


# instance fields
.field private dGj:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Lio/requery/query/m;-><init>()V

    .line 41
    iput-object p1, p0, Lio/requery/query/am;->dGj:Ljava/util/Collection;

    return-void
.end method

.method public static k(Ljava/util/Collection;)Lio/requery/query/am;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;)",
            "Lio/requery/query/am;"
        }
    .end annotation

    .line 37
    new-instance v0, Lio/requery/query/am;

    invoke-direct {v0, p0}, Lio/requery/query/am;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method


# virtual methods
.method public aGY()Lio/requery/query/ExpressionType;
    .locals 1

    .line 68
    sget-object v0, Lio/requery/query/ExpressionType;->ROW:Lio/requery/query/ExpressionType;

    return-object v0
.end method

.method public aGr()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Ljava/util/Collection<",
            "*>;>;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lio/requery/query/am;->dGj:Ljava/util/Collection;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public aIn()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "+",
            "Lio/requery/query/l<",
            "*>;>;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lio/requery/query/am;->dGj:Ljava/util/Collection;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 5

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "("

    .line 47
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    iget-object v1, p0, Lio/requery/query/am;->dGj:Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-lez v2, :cond_0

    const-string v4, ", "

    .line 51
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const-string v1, ")"

    .line 56
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
