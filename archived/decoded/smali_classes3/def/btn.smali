.class public Ldef/btn;
.super Lio/requery/sql/d;
.source "TimeType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/requery/sql/d<",
        "Ljava/sql/Time;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 30
    const-class v0, Ljava/sql/Time;

    const/16 v1, 0x5c

    invoke-direct {p0, v0, v1}, Lio/requery/sql/d;-><init>(Ljava/lang/Class;I)V

    return-void
.end method


# virtual methods
.method public A(Ljava/sql/ResultSet;I)Ljava/sql/Time;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 35
    invoke-interface {p1, p2}, Ljava/sql/ResultSet;->getTime(I)Ljava/sql/Time;

    move-result-object p1

    return-object p1
.end method

.method public synthetic aJC()Ljava/lang/Object;
    .locals 1

    .line 27
    invoke-virtual {p0}, Ldef/btn;->aJE()Lio/requery/sql/Keyword;

    move-result-object v0

    return-object v0
.end method

.method public aJE()Lio/requery/sql/Keyword;
    .locals 1

    .line 40
    sget-object v0, Lio/requery/sql/Keyword;->TIME:Lio/requery/sql/Keyword;

    return-object v0
.end method

.method public synthetic b(Ljava/sql/ResultSet;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/sql/SQLException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0, p1, p2}, Ldef/btn;->A(Ljava/sql/ResultSet;I)Ljava/sql/Time;

    move-result-object p1

    return-object p1
.end method
