.class Ldef/bqo$a;
.super Ljava/lang/Object;
.source "Function.java"

# interfaces
.implements Lio/requery/query/l;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bqo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<X:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/requery/query/l<",
        "TX;>;"
    }
.end annotation


# instance fields
.field private final dEX:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TX;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TX;>;)V"
        }
    .end annotation

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    iput-object p1, p0, Ldef/bqo$a;->dEX:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public aGY()Lio/requery/query/ExpressionType;
    .locals 1

    .line 148
    sget-object v0, Lio/requery/query/ExpressionType;->FUNCTION:Lio/requery/query/ExpressionType;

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

    .line 143
    iget-object v0, p0, Ldef/bqo$a;->dEX:Ljava/lang/Class;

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

    const/4 v0, 0x0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method
