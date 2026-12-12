.class final Lio/requery/sql/ag;
.super Ljava/lang/Object;
.source "ImmutableConfiguration.java"

# interfaces
.implements Lio/requery/sql/m;


# instance fields
.field private final cache:Lio/requery/f;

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

.field private final dHQ:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lio/requery/sql/w;",
            ">;"
        }
    .end annotation
.end field

.field private final dHR:Lio/requery/sql/TransactionMode;

.field private final dHS:Lio/requery/TransactionIsolation;

.field private final dHT:Z

.field private final dHU:I

.field private final dHV:I

.field private final dHW:Z

.field private final dHX:Z

.field private final dHY:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final dHZ:Ldef/bts;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final dIa:Ljava/util/concurrent/Executor;

.field private final dJu:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ldef/btu<",
            "Lio/requery/an;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mapping:Lio/requery/sql/ak;

.field private final model:Lio/requery/meta/f;

.field private final platform:Lio/requery/sql/aq;


# direct methods
.method constructor <init>(Lio/requery/sql/p;Lio/requery/sql/aq;Lio/requery/meta/f;Lio/requery/f;Lio/requery/sql/ak;ZIIZZLdef/bts;Ldef/bts;Ljava/util/Set;Ljava/util/Set;Lio/requery/sql/TransactionMode;Lio/requery/TransactionIsolation;Ljava/util/Set;Ljava/util/concurrent/Executor;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/requery/sql/p;",
            "Lio/requery/sql/aq;",
            "Lio/requery/meta/f;",
            "Lio/requery/f;",
            "Lio/requery/sql/ak;",
            "ZIIZZ",
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Lio/requery/sql/w;",
            ">;",
            "Ljava/util/Set<",
            "Lio/requery/sql/bj;",
            ">;",
            "Lio/requery/sql/TransactionMode;",
            "Lio/requery/TransactionIsolation;",
            "Ljava/util/Set<",
            "Ldef/btu<",
            "Lio/requery/an;",
            ">;>;",
            "Ljava/util/concurrent/Executor;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 70
    iput-object v1, v0, Lio/requery/sql/ag;->dHN:Lio/requery/sql/p;

    move-object v1, p2

    .line 71
    iput-object v1, v0, Lio/requery/sql/ag;->platform:Lio/requery/sql/aq;

    move-object v1, p3

    .line 72
    iput-object v1, v0, Lio/requery/sql/ag;->model:Lio/requery/meta/f;

    move-object v1, p4

    .line 73
    iput-object v1, v0, Lio/requery/sql/ag;->cache:Lio/requery/f;

    move-object v1, p5

    .line 74
    iput-object v1, v0, Lio/requery/sql/ag;->mapping:Lio/requery/sql/ak;

    move v1, p6

    .line 75
    iput-boolean v1, v0, Lio/requery/sql/ag;->dHT:Z

    move v1, p7

    .line 76
    iput v1, v0, Lio/requery/sql/ag;->dHU:I

    move v1, p8

    .line 77
    iput v1, v0, Lio/requery/sql/ag;->dHV:I

    move v1, p9

    .line 78
    iput-boolean v1, v0, Lio/requery/sql/ag;->dHW:Z

    move v1, p10

    .line 79
    iput-boolean v1, v0, Lio/requery/sql/ag;->dHX:Z

    move-object v1, p11

    .line 80
    iput-object v1, v0, Lio/requery/sql/ag;->dHY:Ldef/bts;

    move-object v1, p12

    .line 81
    iput-object v1, v0, Lio/requery/sql/ag;->dHZ:Ldef/bts;

    move-object/from16 v1, p15

    .line 82
    iput-object v1, v0, Lio/requery/sql/ag;->dHR:Lio/requery/sql/TransactionMode;

    .line 83
    invoke-static {p13}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, v0, Lio/requery/sql/ag;->dHQ:Ljava/util/Set;

    .line 84
    invoke-static/range {p14 .. p14}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, v0, Lio/requery/sql/ag;->dHO:Ljava/util/Set;

    move-object/from16 v1, p16

    .line 85
    iput-object v1, v0, Lio/requery/sql/ag;->dHS:Lio/requery/TransactionIsolation;

    move-object/from16 v1, p17

    .line 86
    iput-object v1, v0, Lio/requery/sql/ag;->dJu:Ljava/util/Set;

    move-object/from16 v1, p18

    .line 87
    iput-object v1, v0, Lio/requery/sql/ag;->dIa:Ljava/util/concurrent/Executor;

    return-void
.end method


# virtual methods
.method public aJF()I
    .locals 1

    .line 92
    iget v0, p0, Lio/requery/sql/ag;->dHV:I

    return v0
.end method

.method public aJG()Lio/requery/sql/p;
    .locals 1

    .line 102
    iget-object v0, p0, Lio/requery/sql/ag;->dHN:Lio/requery/sql/p;

    return-object v0
.end method

.method public aJH()Lio/requery/f;
    .locals 1

    .line 97
    iget-object v0, p0, Lio/requery/sql/ag;->cache:Lio/requery/f;

    return-object v0
.end method

.method public aJI()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lio/requery/sql/w;",
            ">;"
        }
    .end annotation

    .line 107
    iget-object v0, p0, Lio/requery/sql/ag;->dHQ:Ljava/util/Set;

    return-object v0
.end method

.method public aJJ()Lio/requery/sql/ak;
    .locals 1

    .line 112
    iget-object v0, p0, Lio/requery/sql/ag;->mapping:Lio/requery/sql/ak;

    return-object v0
.end method

.method public aJK()Lio/requery/meta/f;
    .locals 1

    .line 117
    iget-object v0, p0, Lio/requery/sql/ag;->model:Lio/requery/meta/f;

    return-object v0
.end method

.method public aJL()Lio/requery/sql/aq;
    .locals 1

    .line 122
    iget-object v0, p0, Lio/requery/sql/ag;->platform:Lio/requery/sql/aq;

    return-object v0
.end method

.method public aJM()Z
    .locals 1

    .line 127
    iget-boolean v0, p0, Lio/requery/sql/ag;->dHW:Z

    return v0
.end method

.method public aJN()Z
    .locals 1

    .line 132
    iget-boolean v0, p0, Lio/requery/sql/ag;->dHX:Z

    return v0
.end method

.method public aJO()Ldef/bts;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lio/requery/sql/ag;->dHY:Ldef/bts;

    return-object v0
.end method

.method public aJP()Ldef/bts;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/bts<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 137
    iget-object v0, p0, Lio/requery/sql/ag;->dHZ:Ldef/bts;

    return-object v0
.end method

.method public aJQ()I
    .locals 1

    .line 147
    iget v0, p0, Lio/requery/sql/ag;->dHU:I

    return v0
.end method

.method public aJR()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lio/requery/sql/bj;",
            ">;"
        }
    .end annotation

    .line 152
    iget-object v0, p0, Lio/requery/sql/ag;->dHO:Ljava/util/Set;

    return-object v0
.end method

.method public aJS()Lio/requery/sql/TransactionMode;
    .locals 1

    .line 167
    iget-object v0, p0, Lio/requery/sql/ag;->dHR:Lio/requery/sql/TransactionMode;

    return-object v0
.end method

.method public aJT()Lio/requery/TransactionIsolation;
    .locals 1

    .line 157
    iget-object v0, p0, Lio/requery/sql/ag;->dHS:Lio/requery/TransactionIsolation;

    return-object v0
.end method

.method public aJU()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ldef/btu<",
            "Lio/requery/an;",
            ">;>;"
        }
    .end annotation

    .line 162
    iget-object v0, p0, Lio/requery/sql/ag;->dJu:Ljava/util/Set;

    return-object v0
.end method

.method public aJV()Z
    .locals 1

    .line 172
    iget-boolean v0, p0, Lio/requery/sql/ag;->dHT:Z

    return v0
.end method

.method public aJW()Ljava/util/concurrent/Executor;
    .locals 1

    .line 177
    iget-object v0, p0, Lio/requery/sql/ag;->dIa:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 182
    instance-of v0, p1, Lio/requery/sql/m;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 183
    check-cast p1, Lio/requery/sql/m;

    .line 184
    invoke-virtual {p0}, Lio/requery/sql/ag;->hashCode()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    if-ne v0, p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 3

    const/16 v0, 0xb

    .line 191
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lio/requery/sql/ag;->platform:Lio/requery/sql/aq;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/sql/ag;->dHN:Lio/requery/sql/p;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/sql/ag;->model:Lio/requery/meta/f;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/sql/ag;->mapping:Lio/requery/sql/ak;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lio/requery/sql/ag;->dHX:Z

    .line 195
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lio/requery/sql/ag;->dHW:Z

    .line 196
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/sql/ag;->dHS:Lio/requery/TransactionIsolation;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/sql/ag;->dHR:Lio/requery/sql/TransactionMode;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    iget v1, p0, Lio/requery/sql/ag;->dHU:I

    .line 199
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    iget-object v1, p0, Lio/requery/sql/ag;->dJu:Ljava/util/Set;

    const/16 v2, 0x9

    aput-object v1, v0, v2

    iget-boolean v1, p0, Lio/requery/sql/ag;->dHT:Z

    .line 201
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 191
    invoke-static {v0}, Lio/requery/util/i;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "platform: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/sql/ag;->platform:Lio/requery/sql/aq;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "connectionProvider: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/sql/ag;->dHN:Lio/requery/sql/p;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "model: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/sql/ag;->model:Lio/requery/meta/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "quoteColumnNames: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/requery/sql/ag;->dHX:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "quoteTableNames: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/requery/sql/ag;->dHW:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "transactionMode"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/sql/ag;->dHR:Lio/requery/sql/TransactionMode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "transactionIsolation"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/requery/sql/ag;->dHS:Lio/requery/TransactionIsolation;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "statementCacheSize: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lio/requery/sql/ag;->dHU:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "useDefaultLogging: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lio/requery/sql/ag;->dHT:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
