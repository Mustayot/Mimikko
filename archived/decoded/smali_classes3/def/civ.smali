.class public Ldef/civ;
.super Ldef/cip;
.source "DeleteQuery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/civ$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/cip<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final edN:Ldef/civ$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/civ$a<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ldef/civ$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/civ$a<",
            "TT;>;",
            "Ldef/chq<",
            "TT;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 51
    invoke-direct {p0, p2, p3, p4}, Ldef/cip;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V

    .line 52
    iput-object p1, p0, Ldef/civ;->edN:Ldef/civ$a;

    return-void
.end method

.method synthetic constructor <init>(Ldef/civ$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;Ldef/civ$1;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/civ;-><init>(Ldef/civ$a;Ldef/chq;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method static c(Ldef/chq;Ljava/lang/String;[Ljava/lang/Object;)Ldef/civ;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T2:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/chq<",
            "TT2;*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ldef/civ<",
            "TT2;>;"
        }
    .end annotation

    .line 44
    new-instance v0, Ldef/civ$a;

    invoke-static {p2}, Ldef/civ;->as([Ljava/lang/Object;)[Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Ldef/civ$a;-><init>(Ldef/chq;Ljava/lang/String;[Ljava/lang/String;Ldef/civ$1;)V

    .line 45
    invoke-virtual {v0}, Ldef/civ$a;->aYD()Ldef/cip;

    move-result-object p0

    check-cast p0, Ldef/civ;

    return-object p0
.end method


# virtual methods
.method public synthetic a(ILjava/lang/Boolean;)Ldef/cip;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Ldef/civ;->d(ILjava/lang/Boolean;)Ldef/civ;

    move-result-object p1

    return-object p1
.end method

.method public synthetic a(ILjava/util/Date;)Ldef/cip;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Ldef/civ;->d(ILjava/util/Date;)Ldef/civ;

    move-result-object p1

    return-object p1
.end method

.method public aYK()Ldef/civ;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/civ<",
            "TT;>;"
        }
    .end annotation

    .line 56
    iget-object v0, p0, Ldef/civ;->edN:Ldef/civ$a;

    invoke-virtual {v0, p0}, Ldef/civ$a;->a(Ldef/cip;)Ldef/cip;

    move-result-object v0

    check-cast v0, Ldef/civ;

    return-object v0
.end method

.method public aYL()V
    .locals 4

    .line 66
    invoke-virtual {p0}, Ldef/civ;->aYC()V

    .line 67
    iget-object v0, p0, Ldef/civ;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v0

    .line 68
    invoke-interface {v0}, Ldef/cid;->isDbLockedByCurrentThread()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 69
    iget-object v0, p0, Ldef/civ;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v0

    iget-object v1, p0, Ldef/civ;->sql:Ljava/lang/String;

    iget-object v2, p0, Ldef/civ;->edF:[Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ldef/cid;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 73
    :cond_0
    invoke-interface {v0}, Ldef/cid;->beginTransaction()V

    .line 75
    :try_start_0
    iget-object v1, p0, Ldef/civ;->ecv:Ldef/chq;

    invoke-virtual {v1}, Ldef/chq;->aXB()Ldef/cid;

    move-result-object v1

    iget-object v2, p0, Ldef/civ;->sql:Ljava/lang/String;

    iget-object v3, p0, Ldef/civ;->edF:[Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Ldef/cid;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 76
    invoke-interface {v0}, Ldef/cid;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    invoke-interface {v0}, Ldef/cid;->endTransaction()V

    :goto_0
    return-void

    :catchall_0
    move-exception v1

    invoke-interface {v0}, Ldef/cid;->endTransaction()V

    throw v1
.end method

.method public d(ILjava/lang/Boolean;)Ldef/civ;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Boolean;",
            ")",
            "Ldef/civ<",
            "TT;>;"
        }
    .end annotation

    .line 96
    invoke-super {p0, p1, p2}, Ldef/cip;->a(ILjava/lang/Boolean;)Ldef/cip;

    move-result-object p1

    check-cast p1, Ldef/civ;

    return-object p1
.end method

.method public d(ILjava/util/Date;)Ldef/civ;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Date;",
            ")",
            "Ldef/civ<",
            "TT;>;"
        }
    .end annotation

    .line 91
    invoke-super {p0, p1, p2}, Ldef/cip;->a(ILjava/util/Date;)Ldef/cip;

    move-result-object p1

    check-cast p1, Ldef/civ;

    return-object p1
.end method

.method public synthetic m(ILjava/lang/Object;)Ldef/cip;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Ldef/civ;->q(ILjava/lang/Object;)Ldef/civ;

    move-result-object p1

    return-object p1
.end method

.method public q(ILjava/lang/Object;)Ldef/civ;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Object;",
            ")",
            "Ldef/civ<",
            "TT;>;"
        }
    .end annotation

    .line 86
    invoke-super {p0, p1, p2}, Ldef/cip;->m(ILjava/lang/Object;)Ldef/cip;

    move-result-object p1

    check-cast p1, Ldef/civ;

    return-object p1
.end method
