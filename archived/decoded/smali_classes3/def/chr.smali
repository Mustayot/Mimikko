.class public abstract Ldef/chr;
.super Ljava/lang/Object;
.source "AbstractDaoMaster.java"


# instance fields
.field protected final ech:Ldef/cid;

.field protected final ecq:I

.field protected final ecr:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Ldef/chq<",
            "**>;>;",
            "Ldef/cik;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/cid;I)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Ldef/chr;->ech:Ldef/cid;

    .line 38
    iput p2, p0, Ldef/chr;->ecq:I

    .line 40
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ldef/chr;->ecr:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method protected aW(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Ldef/chq<",
            "**>;>;)V"
        }
    .end annotation

    .line 44
    new-instance v0, Ldef/cik;

    iget-object v1, p0, Ldef/chr;->ech:Ldef/cid;

    invoke-direct {v0, v1, p1}, Ldef/cik;-><init>(Ldef/cid;Ljava/lang/Class;)V

    .line 45
    iget-object v1, p0, Ldef/chr;->ecr:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public aXB()Ldef/cid;
    .locals 1

    .line 54
    iget-object v0, p0, Ldef/chr;->ech:Ldef/cid;

    return-object v0
.end method

.method public aXC()I
    .locals 1

    .line 49
    iget v0, p0, Ldef/chr;->ecq:I

    return v0
.end method

.method public abstract aos()Ldef/chs;
.end method

.method public abstract b(Lorg/greenrobot/greendao/identityscope/IdentityScopeType;)Ldef/chs;
.end method
