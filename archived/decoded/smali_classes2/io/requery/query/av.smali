.class public Lio/requery/query/av;
.super Ljava/lang/Object;
.source "Unary.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Lio/requery/query/c;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<Q:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/requery/query/c<",
            "TQ;>;)TQ;"
        }
    .end annotation

    .line 6
    invoke-interface {p0}, Lio/requery/query/c;->aIh()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
