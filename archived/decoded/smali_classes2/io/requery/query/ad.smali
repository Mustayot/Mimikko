.class public Lio/requery/query/ad;
.super Lio/requery/query/m;
.source "NamedExpression.java"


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
.field private final dEX:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TV;>;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TV;>;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Lio/requery/query/m;-><init>()V

    .line 37
    iput-object p1, p0, Lio/requery/query/ad;->name:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Lio/requery/query/ad;->dEX:Ljava/lang/Class;

    return-void
.end method

.method public static l(Ljava/lang/String;Ljava/lang/Class;)Lio/requery/query/ad;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TV;>;)",
            "Lio/requery/query/ad<",
            "TV;>;"
        }
    .end annotation

    .line 25
    new-instance v0, Lio/requery/query/ad;

    invoke-direct {v0, p0, p1}, Lio/requery/query/ad;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-object v0
.end method

.method public static mx(Ljava/lang/String;)Lio/requery/query/ad;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/query/ad<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 29
    new-instance v0, Lio/requery/query/ad;

    const-class v1, Ljava/lang/Integer;

    invoke-direct {v0, p0, v1}, Lio/requery/query/ad;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-object v0
.end method

.method public static my(Ljava/lang/String;)Lio/requery/query/ad;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/requery/query/ad<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 33
    new-instance v0, Lio/requery/query/ad;

    const-class v1, Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Lio/requery/query/ad;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-object v0
.end method


# virtual methods
.method public aGY()Lio/requery/query/ExpressionType;
    .locals 1

    .line 53
    sget-object v0, Lio/requery/query/ExpressionType;->NAME:Lio/requery/query/ExpressionType;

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

    .line 48
    iget-object v0, p0, Lio/requery/query/ad;->dEX:Ljava/lang/Class;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lio/requery/query/ad;->name:Ljava/lang/String;

    return-object v0
.end method
