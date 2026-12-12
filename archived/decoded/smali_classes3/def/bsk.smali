.class public Ldef/bsk;
.super Ldef/bsi;
.source "HSQL.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ldef/bsi;-><init>()V

    return-void
.end method


# virtual methods
.method public aKA()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aKF()Ldef/bru;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bru<",
            "Lio/requery/query/element/h;",
            ">;"
        }
    .end annotation

    .line 41
    new-instance v0, Ldef/brx;

    invoke-direct {v0}, Ldef/brx;-><init>()V

    return-object v0
.end method

.method public b(Lio/requery/sql/ak;)V
    .locals 2

    .line 36
    new-instance v0, Ldef/bqo$b;

    const-string v1, "rand"

    invoke-direct {v0, v1}, Ldef/bqo$b;-><init>(Ljava/lang/String;)V

    const-class v1, Ldef/bqt;

    invoke-interface {p1, v0, v1}, Lio/requery/sql/ak;->a(Ldef/bqo$b;Ljava/lang/Class;)Lio/requery/sql/ak;

    return-void
.end method
