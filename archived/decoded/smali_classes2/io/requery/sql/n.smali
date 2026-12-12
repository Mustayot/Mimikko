.class public Lio/requery/sql/n;
.super Ljava/lang/Object;
.source "ConfigurationBuilder.java"


# instance fields
.field private cache:Lio/requery/f;

.field private final dHN:Lio/requery/sql/p;

.field private final dHO:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/sql/bj;",
            ">;"
        }
    .end annotation
.end field

.field private final dHP:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ldef/btu<",
            "Lio/requery/an;",
            ">;>;"
        }
    .end annotation
.end field

.field private final dHQ:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/sql/w;",
            ">;"
        }
    .end annotation
.end field

.field private dHR:Lio/requery/sql/TransactionMode;

.field private dHS:Lio/requery/TransactionIsolation;

.field private dHT:Z

.field private dHU:I

.field private dHV:I

.field private dHW:Z

.field private dHX:Z

.field private dHY:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dHZ:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dIa:Ljava/util/concurrent/Executor;

.field private mapping:Lio/requery/sql/ak;

.field private final model:Lio/requery/meta/f;

.field private platform:Lio/requery/sql/aq;


# direct methods
.method public constructor <init>(Lio/requery/sql/p;Lio/requery/meta/f;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/sql/p;

    iput-object p1, p0, Lio/requery/sql/n;->dHN:Lio/requery/sql/p;

    .line 65
    invoke-static {p2}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/meta/f;

    iput-object p1, p0, Lio/requery/sql/n;->model:Lio/requery/meta/f;

    .line 66
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lio/requery/sql/n;->dHO:Ljava/util/Set;

    .line 67
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lio/requery/sql/n;->dHQ:Ljava/util/Set;

    .line 68
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lio/requery/sql/n;->dHP:Ljava/util/Set;

    const/4 p1, 0x0

    .line 69
    invoke-virtual {p0, p1}, Lio/requery/sql/n;->gp(Z)Lio/requery/sql/n;

    .line 70
    invoke-virtual {p0, p1}, Lio/requery/sql/n;->gq(Z)Lio/requery/sql/n;

    .line 71
    new-instance p2, Lio/requery/cache/f;

    invoke-direct {p2}, Lio/requery/cache/f;-><init>()V

    invoke-virtual {p0, p2}, Lio/requery/sql/n;->a(Lio/requery/f;)Lio/requery/sql/n;

    .line 72
    invoke-virtual {p0, p1}, Lio/requery/sql/n;->qL(I)Lio/requery/sql/n;

    const/16 p1, 0x40

    .line 73
    invoke-virtual {p0, p1}, Lio/requery/sql/n;->qM(I)Lio/requery/sql/n;

    .line 74
    sget-object p1, Lio/requery/sql/TransactionMode;->AUTO:Lio/requery/sql/TransactionMode;

    invoke-virtual {p0, p1}, Lio/requery/sql/n;->a(Lio/requery/sql/TransactionMode;)Lio/requery/sql/n;

    const/4 p1, 0x0

    .line 75
    invoke-virtual {p0, p1}, Lio/requery/sql/n;->b(Lio/requery/TransactionIsolation;)Lio/requery/sql/n;

    .line 76
    invoke-virtual {p0, p1}, Lio/requery/sql/n;->f(Ldef/bts;)Lio/requery/sql/n;

    .line 77
    invoke-virtual {p0, p1}, Lio/requery/sql/n;->g(Ldef/bts;)Lio/requery/sql/n;

    return-void
.end method

.method public constructor <init>(Ljavax/sql/CommonDataSource;Lio/requery/meta/f;)V
    .locals 0

    .line 81
    invoke-static {p1}, Lio/requery/sql/n;->a(Ljavax/sql/CommonDataSource;)Lio/requery/sql/p;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lio/requery/sql/n;-><init>(Lio/requery/sql/p;Lio/requery/meta/f;)V

    return-void
.end method

.method private static a(Ljavax/sql/CommonDataSource;)Lio/requery/sql/p;
    .locals 3

    .line 85
    instance-of v0, p0, Ljavax/sql/ConnectionPoolDataSource;

    if-eqz v0, :cond_0

    .line 86
    new-instance v0, Lio/requery/sql/ar;

    check-cast p0, Ljavax/sql/ConnectionPoolDataSource;

    invoke-direct {v0, p0}, Lio/requery/sql/ar;-><init>(Ljavax/sql/ConnectionPoolDataSource;)V

    return-object v0

    .line 87
    :cond_0
    instance-of v0, p0, Ljavax/sql/DataSource;

    if-eqz v0, :cond_1

    .line 88
    new-instance v0, Lio/requery/sql/r;

    check-cast p0, Ljavax/sql/DataSource;

    invoke-direct {v0, p0}, Lio/requery/sql/r;-><init>(Ljavax/sql/DataSource;)V

    return-object v0

    .line 90
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unsupported dataSource "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public a(Lio/requery/f;)Lio/requery/sql/n;
    .locals 0

    .line 105
    iput-object p1, p0, Lio/requery/sql/n;->cache:Lio/requery/f;

    return-object p0
.end method

.method public a(Lio/requery/sql/TransactionMode;)Lio/requery/sql/n;
    .locals 0

    .line 178
    iput-object p1, p0, Lio/requery/sql/n;->dHR:Lio/requery/sql/TransactionMode;

    return-object p0
.end method

.method public a(Lio/requery/sql/ak;)Lio/requery/sql/n;
    .locals 0

    .line 95
    iput-object p1, p0, Lio/requery/sql/n;->mapping:Lio/requery/sql/ak;

    return-object p0
.end method

.method public a(Lio/requery/sql/aq;)Lio/requery/sql/n;
    .locals 0

    .line 100
    iput-object p1, p0, Lio/requery/sql/n;->platform:Lio/requery/sql/aq;

    return-object p0
.end method

.method public a(Lio/requery/sql/w;)Lio/requery/sql/n;
    .locals 1

    .line 168
    iget-object v0, p0, Lio/requery/sql/n;->dHQ:Ljava/util/Set;

    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public aJX()Lio/requery/sql/n;
    .locals 1

    const/4 v0, 0x1

    .line 163
    iput-boolean v0, p0, Lio/requery/sql/n;->dHT:Z

    return-object p0
.end method

.method public aJY()Lio/requery/sql/m;
    .locals 22

    move-object/from16 v0, p0

    .line 183
    new-instance v20, Lio/requery/sql/ag;

    move-object/from16 v1, v20

    iget-object v2, v0, Lio/requery/sql/n;->dHN:Lio/requery/sql/p;

    iget-object v3, v0, Lio/requery/sql/n;->platform:Lio/requery/sql/aq;

    iget-object v4, v0, Lio/requery/sql/n;->model:Lio/requery/meta/f;

    iget-object v5, v0, Lio/requery/sql/n;->cache:Lio/requery/f;

    iget-object v6, v0, Lio/requery/sql/n;->mapping:Lio/requery/sql/ak;

    iget-boolean v7, v0, Lio/requery/sql/n;->dHT:Z

    iget v8, v0, Lio/requery/sql/n;->dHU:I

    iget v9, v0, Lio/requery/sql/n;->dHV:I

    iget-boolean v10, v0, Lio/requery/sql/n;->dHW:Z

    iget-boolean v11, v0, Lio/requery/sql/n;->dHX:Z

    iget-object v12, v0, Lio/requery/sql/n;->dHY:Ldef/bts;

    iget-object v13, v0, Lio/requery/sql/n;->dHZ:Ldef/bts;

    iget-object v14, v0, Lio/requery/sql/n;->dHQ:Ljava/util/Set;

    iget-object v15, v0, Lio/requery/sql/n;->dHO:Ljava/util/Set;

    move-object/from16 v21, v1

    iget-object v1, v0, Lio/requery/sql/n;->dHR:Lio/requery/sql/TransactionMode;

    move-object/from16 v16, v1

    iget-object v1, v0, Lio/requery/sql/n;->dHS:Lio/requery/TransactionIsolation;

    move-object/from16 v17, v1

    iget-object v1, v0, Lio/requery/sql/n;->dHP:Ljava/util/Set;

    move-object/from16 v18, v1

    iget-object v1, v0, Lio/requery/sql/n;->dIa:Ljava/util/concurrent/Executor;

    move-object/from16 v19, v1

    move-object/from16 v1, v21

    invoke-direct/range {v1 .. v19}, Lio/requery/sql/ag;-><init>(Lio/requery/sql/p;Lio/requery/sql/aq;Lio/requery/meta/f;Lio/requery/f;Lio/requery/sql/ak;ZIIZZLdef/bts;Ldef/bts;Ljava/util/Set;Ljava/util/Set;Lio/requery/sql/TransactionMode;Lio/requery/TransactionIsolation;Ljava/util/Set;Ljava/util/concurrent/Executor;)V

    return-object v20
.end method

.method public b(Lio/requery/TransactionIsolation;)Lio/requery/sql/n;
    .locals 0

    .line 173
    iput-object p1, p0, Lio/requery/sql/n;->dHS:Lio/requery/TransactionIsolation;

    return-object p0
.end method

.method public b(Ljava/util/concurrent/Executor;)Lio/requery/sql/n;
    .locals 0

    .line 146
    iput-object p1, p0, Lio/requery/sql/n;->dIa:Ljava/util/concurrent/Executor;

    return-object p0
.end method

.method public c(Lio/requery/sql/bj;)Lio/requery/sql/n;
    .locals 1

    .line 151
    iget-object v0, p0, Lio/requery/sql/n;->dHO:Ljava/util/Set;

    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public f(Ldef/bts;)Lio/requery/sql/n;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/requery/sql/n;"
        }
    .end annotation

    .line 131
    iput-object p1, p0, Lio/requery/sql/n;->dHY:Ldef/bts;

    return-object p0
.end method

.method public g(Ldef/bts;)Lio/requery/sql/n;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lio/requery/sql/n;"
        }
    .end annotation

    .line 136
    iput-object p1, p0, Lio/requery/sql/n;->dHZ:Ldef/bts;

    return-object p0
.end method

.method public gp(Z)Lio/requery/sql/n;
    .locals 0

    .line 126
    iput-boolean p1, p0, Lio/requery/sql/n;->dHW:Z

    return-object p0
.end method

.method public gq(Z)Lio/requery/sql/n;
    .locals 0

    .line 141
    iput-boolean p1, p0, Lio/requery/sql/n;->dHX:Z

    return-object p0
.end method

.method public i(Ldef/btu;)Lio/requery/sql/n;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/btu<",
            "Lio/requery/an;",
            ">;)",
            "Lio/requery/sql/n;"
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lio/requery/sql/n;->dHP:Ljava/util/Set;

    invoke-static {p1}, Lio/requery/util/i;->cO(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public qL(I)Lio/requery/sql/n;
    .locals 0

    if-ltz p1, :cond_0

    .line 113
    iput p1, p0, Lio/requery/sql/n;->dHU:I

    return-object p0

    .line 111
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public qM(I)Lio/requery/sql/n;
    .locals 0

    if-ltz p1, :cond_0

    .line 121
    iput p1, p0, Lio/requery/sql/n;->dHV:I

    return-object p0

    .line 119
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method
