.class public Ldef/ciw;
.super Ljava/lang/Object;
.source "Join.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<SRC:",
        "Ljava/lang/Object;",
        "DST:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final edO:Ljava/lang/String;

.field final edP:Ldef/chq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/chq<",
            "TDST;*>;"
        }
    .end annotation
.end field

.field final edQ:Ldef/chy;

.field final edR:Ldef/chy;

.field final edS:Ljava/lang/String;

.field final edT:Ldef/cja;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/cja<",
            "TDST;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ldef/chy;Ldef/chq;Ldef/chy;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ldef/chy;",
            "Ldef/chq<",
            "TDST;*>;",
            "Ldef/chy;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Ldef/ciw;->edO:Ljava/lang/String;

    .line 39
    iput-object p2, p0, Ldef/ciw;->edQ:Ldef/chy;

    .line 40
    iput-object p3, p0, Ldef/ciw;->edP:Ldef/chq;

    .line 41
    iput-object p4, p0, Ldef/ciw;->edR:Ldef/chy;

    .line 42
    iput-object p5, p0, Ldef/ciw;->edS:Ljava/lang/String;

    .line 43
    new-instance p1, Ldef/cja;

    invoke-direct {p1, p3, p5}, Ldef/cja;-><init>(Ldef/chq;Ljava/lang/String;)V

    iput-object p1, p0, Ldef/ciw;->edT:Ldef/cja;

    return-void
.end method


# virtual methods
.method public varargs a(Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/ciw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/cjb;",
            "Ldef/cjb;",
            "[",
            "Ldef/cjb;",
            ")",
            "Ldef/ciw<",
            "TSRC;TDST;>;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Ldef/ciw;->edT:Ldef/cja;

    invoke-virtual {p0, p1, p2, p3}, Ldef/ciw;->b(Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/cjb;

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Ldef/cjb;

    invoke-virtual {v0, p1, p2}, Ldef/cja;->c(Ldef/cjb;[Ldef/cjb;)V

    return-object p0
.end method

.method public varargs a(Ldef/cjb;[Ldef/cjb;)Ldef/ciw;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/cjb;",
            "[",
            "Ldef/cjb;",
            ")",
            "Ldef/ciw<",
            "TSRC;TDST;>;"
        }
    .end annotation

    .line 52
    iget-object v0, p0, Ldef/ciw;->edT:Ldef/cja;

    invoke-virtual {v0, p1, p2}, Ldef/cja;->c(Ldef/cjb;[Ldef/cjb;)V

    return-object p0
.end method

.method public aYN()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Ldef/ciw;->edS:Ljava/lang/String;

    return-object v0
.end method

.method public varargs b(Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/cjb;
    .locals 2

    .line 71
    iget-object v0, p0, Ldef/ciw;->edT:Ldef/cja;

    const-string v1, " OR "

    invoke-virtual {v0, v1, p1, p2, p3}, Ldef/cja;->a(Ljava/lang/String;Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/cjb;

    move-result-object p1

    return-object p1
.end method

.method public varargs c(Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/cjb;
    .locals 2

    .line 80
    iget-object v0, p0, Ldef/ciw;->edT:Ldef/cja;

    const-string v1, " AND "

    invoke-virtual {v0, v1, p1, p2, p3}, Ldef/cja;->a(Ljava/lang/String;Ldef/cjb;Ldef/cjb;[Ldef/cjb;)Ldef/cjb;

    move-result-object p1

    return-object p1
.end method
