.class public Ldef/boq;
.super Lio/requery/sql/ae;
.source "DefaultMapping.java"


# direct methods
.method public constructor <init>(Lio/requery/sql/aq;)V
    .locals 1

    .line 28
    invoke-direct {p0, p1}, Lio/requery/sql/ae;-><init>(Lio/requery/sql/aq;)V

    .line 29
    new-instance p1, Ldef/box;

    invoke-direct {p1}, Ldef/box;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    invoke-virtual {p0, p1, v0}, Ldef/boq;->a(Lio/requery/d;[Ljava/lang/Class;)V

    return-void
.end method
