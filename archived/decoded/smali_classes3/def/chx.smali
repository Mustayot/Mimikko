.class public Ldef/chx;
.super Ljava/lang/Object;
.source "InternalUnitTestDaoAccess.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "K:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final ecv:Ldef/chq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/chq<",
            "TT;TK;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/cid;Ljava/lang/Class;Lorg/greenrobot/greendao/identityscope/a;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/cid;",
            "Ljava/lang/Class<",
            "Ldef/chq<",
            "TT;TK;>;>;",
            "Lorg/greenrobot/greendao/identityscope/a<",
            "**>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ldef/cik;

    invoke-direct {v0, p1, p2}, Ldef/cik;-><init>(Ldef/cid;Ljava/lang/Class;)V

    .line 33
    invoke-virtual {v0, p3}, Ldef/cik;->a(Lorg/greenrobot/greendao/identityscope/a;)V

    const/4 p1, 0x1

    .line 34
    new-array p3, p1, [Ljava/lang/Class;

    const-class v1, Ldef/cik;

    const/4 v2, 0x0

    aput-object v1, p3, v2

    invoke-virtual {p2, p3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2

    .line 35
    new-array p1, p1, [Ljava/lang/Object;

    aput-object v0, p1, v2

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/chq;

    iput-object p1, p0, Ldef/chx;->ecv:Ldef/chq;

    return-void
.end method


# virtual methods
.method public aL(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)TK;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Ldef/chx;->ecv:Ldef/chq;

    invoke-virtual {v0, p1}, Ldef/chq;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public aXH()Ldef/chq;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/chq<",
            "TT;TK;>;"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Ldef/chx;->ecv:Ldef/chq;

    return-object v0
.end method

.method public aXp()[Ldef/chy;
    .locals 1

    .line 43
    iget-object v0, p0, Ldef/chx;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXp()[Ldef/chy;

    move-result-object v0

    return-object v0
.end method

.method public aov()Z
    .locals 1

    .line 47
    iget-object v0, p0, Ldef/chx;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aov()Z

    move-result v0

    return v0
.end method

.method public c(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "I)TK;"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Ldef/chx;->ecv:Ldef/chq;

    invoke-virtual {v0, p1, p2}, Ldef/chq;->c(Landroid/database/Cursor;I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public d(Landroid/database/Cursor;I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            "I)TT;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Ldef/chx;->ecv:Ldef/chq;

    invoke-virtual {v0, p1, p2}, Ldef/chq;->d(Landroid/database/Cursor;I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
