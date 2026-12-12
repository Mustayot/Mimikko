.class Lio/requery/query/m$b;
.super Ljava/lang/Object;
.source "FieldExpression.java"

# interfaces
.implements Lio/requery/query/OrderingExpression;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/requery/query/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<X:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/OrderingExpression<",
        "TX;>;"
    }
.end annotation


# instance fields
.field private final dFK:Lio/requery/query/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/query/l<",
            "TX;>;"
        }
    .end annotation
.end field

.field private final dFY:Lio/requery/query/Order;

.field private dFZ:Lio/requery/query/OrderingExpression$NullOrder;


# direct methods
.method constructor <init>(Lio/requery/query/l;Lio/requery/query/Order;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/query/l<",
            "TX;>;",
            "Lio/requery/query/Order;",
            ")V"
        }
    .end annotation

    .line 457
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 458
    iput-object p1, p0, Lio/requery/query/m$b;->dFK:Lio/requery/query/l;

    .line 459
    iput-object p2, p0, Lio/requery/query/m$b;->dFY:Lio/requery/query/Order;

    return-void
.end method


# virtual methods
.method public aGY()Lio/requery/query/ExpressionType;
    .locals 1

    .line 496
    sget-object v0, Lio/requery/query/ExpressionType;->ORDERING:Lio/requery/query/ExpressionType;

    return-object v0
.end method

.method public aGr()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "TX;>;"
        }
    .end annotation

    .line 491
    iget-object v0, p0, Lio/requery/query/m$b;->dFK:Lio/requery/query/l;

    invoke-interface {v0}, Lio/requery/query/l;->aGr()Ljava/lang/Class;

    move-result-object v0

    return-object v0
.end method

.method public aHa()Lio/requery/query/l;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/l<",
            "TX;>;"
        }
    .end annotation

    .line 501
    iget-object v0, p0, Lio/requery/query/m$b;->dFK:Lio/requery/query/l;

    return-object v0
.end method

.method public aIi()Lio/requery/query/OrderingExpression;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/OrderingExpression<",
            "TX;>;"
        }
    .end annotation

    .line 464
    sget-object v0, Lio/requery/query/OrderingExpression$NullOrder;->FIRST:Lio/requery/query/OrderingExpression$NullOrder;

    iput-object v0, p0, Lio/requery/query/m$b;->dFZ:Lio/requery/query/OrderingExpression$NullOrder;

    return-object p0
.end method

.method public aIj()Lio/requery/query/OrderingExpression;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/requery/query/OrderingExpression<",
            "TX;>;"
        }
    .end annotation

    .line 470
    sget-object v0, Lio/requery/query/OrderingExpression$NullOrder;->LAST:Lio/requery/query/OrderingExpression$NullOrder;

    iput-object v0, p0, Lio/requery/query/m$b;->dFZ:Lio/requery/query/OrderingExpression$NullOrder;

    return-object p0
.end method

.method public aIk()Lio/requery/query/Order;
    .locals 1

    .line 476
    iget-object v0, p0, Lio/requery/query/m$b;->dFY:Lio/requery/query/Order;

    return-object v0
.end method

.method public aIl()Lio/requery/query/OrderingExpression$NullOrder;
    .locals 1

    .line 481
    iget-object v0, p0, Lio/requery/query/m$b;->dFZ:Lio/requery/query/OrderingExpression$NullOrder;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 486
    iget-object v0, p0, Lio/requery/query/m$b;->dFK:Lio/requery/query/l;

    invoke-interface {v0}, Lio/requery/query/l;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
