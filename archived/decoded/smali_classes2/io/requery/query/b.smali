.class public Lio/requery/query/b;
.super Lio/requery/query/m;
.source "AliasedExpression.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Lio/requery/query/m<",
        "TV;>;"
    }
.end annotation


# instance fields
.field private final dFK:Lio/requery/query/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/l<",
            "TV;>;"
        }
    .end annotation
.end field

.field private final dFL:Ljava/lang/String;

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lio/requery/query/l;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 26
    invoke-interface {p1}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lio/requery/query/b;-><init>(Lio/requery/query/l;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lio/requery/query/l;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TV;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Lio/requery/query/m;-><init>()V

    .line 30
    iput-object p1, p0, Lio/requery/query/b;->dFK:Lio/requery/query/l;

    .line 31
    iput-object p3, p0, Lio/requery/query/b;->dFL:Ljava/lang/String;

    .line 32
    iput-object p2, p0, Lio/requery/query/b;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public aGY()Lio/requery/query/ExpressionType;
    .locals 1

    .line 47
    sget-object v0, Lio/requery/query/ExpressionType;->ALIAS:Lio/requery/query/ExpressionType;

    return-object v0
.end method

.method public aGr()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TV;>;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lio/requery/query/b;->dFK:Lio/requery/query/l;

    invoke-interface {v0}, Lio/requery/query/l;->aGr()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public aHH()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lio/requery/query/b;->dFL:Ljava/lang/String;

    return-object v0
.end method

.method public aHa()Lio/requery/query/l;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/l<",
            "TV;>;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lio/requery/query/b;->dFK:Lio/requery/query/l;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lio/requery/query/b;->name:Ljava/lang/String;

    return-object v0
.end method
