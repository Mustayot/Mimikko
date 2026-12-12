.class public abstract Ldef/cji;
.super Ldef/cjm;
.source "AbstractDaoTest.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Ldef/chq<",
        "TT;TK;>;T:",
        "Ljava/lang/Object;",
        "K:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/cjm;"
    }
.end annotation


# instance fields
.field protected ecv:Ldef/chq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TD;"
        }
    .end annotation
.end field

.field protected final eew:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TD;>;"
        }
    .end annotation
.end field

.field protected eex:Ldef/chx;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/chx<",
            "TT;TK;>;"
        }
    .end annotation
.end field

.field protected eey:Ldef/chy;

.field protected eez:Lorg/greenrobot/greendao/identityscope/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/greenrobot/greendao/identityscope/a<",
            "TK;TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TD;>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 50
    invoke-direct {p0, p1, v0}, Ldef/cji;-><init>(Ljava/lang/Class;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TD;>;Z)V"
        }
    .end annotation

    .line 54
    invoke-direct {p0, p2}, Ldef/cjm;-><init>(Z)V

    .line 55
    iput-object p1, p0, Ldef/cji;->eew:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method protected aZx()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 77
    :try_start_0
    iget-object v0, p0, Ldef/cji;->eew:Ljava/lang/Class;

    const-string v1, "createTable"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ldef/cid;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    .line 78
    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Ldef/cji;->ech:Ldef/cid;

    aput-object v3, v2, v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "No createTable method"

    .line 80
    invoke-static {v0}, Ldef/chu;->pu(Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method protected aZy()V
    .locals 1

    .line 85
    iget-object v0, p0, Ldef/cji;->eez:Lorg/greenrobot/greendao/identityscope/a;

    if-eqz v0, :cond_0

    .line 86
    iget-object v0, p0, Ldef/cji;->eez:Lorg/greenrobot/greendao/identityscope/a;

    invoke-interface {v0}, Lorg/greenrobot/greendao/identityscope/a;->clear()V

    const-string v0, "Identity scope cleared"

    .line 87
    invoke-static {v0}, Ldef/chu;->d(Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const-string v0, "No identity scope to clear"

    .line 89
    invoke-static {v0}, Ldef/chu;->d(Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method protected aZz()V
    .locals 1

    .line 94
    iget-object v0, p0, Ldef/cji;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXo()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/cji;->pF(Ljava/lang/String;)V

    return-void
.end method

.method public b(Lorg/greenrobot/greendao/identityscope/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/greenrobot/greendao/identityscope/a<",
            "TK;TT;>;)V"
        }
    .end annotation

    .line 59
    iput-object p1, p0, Ldef/cji;->eez:Lorg/greenrobot/greendao/identityscope/a;

    return-void
.end method

.method protected setUp()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 65
    invoke-super {p0}, Ldef/cjm;->setUp()V

    .line 67
    :try_start_0
    invoke-virtual {p0}, Ldef/cji;->aZx()V

    .line 68
    new-instance v0, Ldef/chx;

    iget-object v1, p0, Ldef/cji;->ech:Ldef/cid;

    iget-object v2, p0, Ldef/cji;->eew:Ljava/lang/Class;

    iget-object v3, p0, Ldef/cji;->eez:Lorg/greenrobot/greendao/identityscope/a;

    invoke-direct {v0, v1, v2, v3}, Ldef/chx;-><init>(Ldef/cid;Ljava/lang/Class;Lorg/greenrobot/greendao/identityscope/a;)V

    iput-object v0, p0, Ldef/cji;->eex:Ldef/chx;

    .line 69
    iget-object v0, p0, Ldef/cji;->eex:Ldef/chx;

    invoke-virtual {v0}, Ldef/chx;->aXH()Ldef/chq;

    move-result-object v0

    iput-object v0, p0, Ldef/cji;->ecv:Ldef/chq;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 71
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Could not prepare DAO Test"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
