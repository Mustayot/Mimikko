.class public Ldef/bsh;
.super Ldef/bsi;
.source "Derby.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bsh$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ldef/bsi;-><init>()V

    return-void
.end method


# virtual methods
.method public aKA()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aKC()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aKD()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public aKz()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public b(Lio/requery/sql/ak;)V
    .locals 3

    .line 78
    invoke-super {p0, p1}, Ldef/bsi;->b(Lio/requery/sql/ak;)V

    .line 79
    new-instance v0, Ldef/bsh$a;

    const/4 v1, -0x3

    invoke-direct {v0, v1}, Ldef/bsh$a;-><init>(I)V

    invoke-interface {p1, v1, v0}, Lio/requery/sql/ak;->a(ILio/requery/sql/z;)Lio/requery/sql/ak;

    .line 80
    new-instance v0, Ldef/bsh$a;

    const/4 v1, -0x2

    invoke-direct {v0, v1}, Ldef/bsh$a;-><init>(I)V

    invoke-interface {p1, v1, v0}, Lio/requery/sql/ak;->a(ILio/requery/sql/z;)Lio/requery/sql/ak;

    .line 81
    new-instance v0, Ldef/btq;

    invoke-direct {v0}, Ldef/btq;-><init>()V

    const/16 v1, -0x9

    invoke-interface {p1, v1, v0}, Lio/requery/sql/ak;->a(ILio/requery/sql/z;)Lio/requery/sql/ak;

    .line 82
    new-instance v0, Ldef/bqo$b;

    const-string v1, "current_date"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ldef/bqo$b;-><init>(Ljava/lang/String;Z)V

    const-class v1, Ldef/bqs;

    invoke-interface {p1, v0, v1}, Lio/requery/sql/ak;->a(Ldef/bqo$b;Ljava/lang/Class;)Lio/requery/sql/ak;

    return-void
.end method
