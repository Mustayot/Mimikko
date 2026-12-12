.class public abstract Ldef/cjk;
.super Ldef/cji;
.source "AbstractDaoTestSinglePk.java"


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
        "Ldef/cji<",
        "TD;TT;TK;>;"
    }
.end annotation


# instance fields
.field protected eeA:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "TK;>;"
        }
    .end annotation
.end field

.field private eey:Ldef/chy;


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TD;>;)V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1}, Ldef/cji;-><init>(Ljava/lang/Class;)V

    .line 47
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Ldef/cjk;->eeA:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method protected a(ILjava/lang/String;Ljava/lang/Object;)Landroid/database/Cursor;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "TK;)",
            "Landroid/database/Cursor;"
        }
    .end annotation

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SELECT "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_0

    .line 311
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-string v2, "T"

    .line 313
    iget-object v3, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v3}, Ldef/chq;->aXr()[Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Ldef/cin;->a(Ljava/lang/StringBuilder;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " FROM "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x22

    .line 314
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v3}, Ldef/chq;->aXo()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, " T"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    if-eqz p3, :cond_1

    const-string v3, " WHERE "

    .line 316
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    iget-object v3, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v3}, Ldef/chq;->aXs()[Ljava/lang/String;

    move-result-object v3

    array-length v3, v3

    invoke-static {v2, v3}, Ldef/cjk;->assertEquals(II)V

    .line 319
    iget-object v3, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v3}, Ldef/chq;->aXs()[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    invoke-static {v0, p3}, Landroid/database/DatabaseUtils;->appendValueToSql(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 323
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 324
    iget-object v3, p0, Ldef/cjk;->ech:Ldef/cid;

    const/4 v4, 0x0

    invoke-interface {v3, v0, v4}, Ldef/cid;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 325
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    invoke-static {v3}, Ldef/cjk;->assertTrue(Z)V

    :goto_1
    if-ge v1, p1, :cond_2

    .line 328
    :try_start_0
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3}, Ldef/cjk;->assertEquals(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_2

    :cond_2
    if-eqz p3, :cond_3

    .line 331
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result p1

    invoke-static {v2, p1}, Ldef/cjk;->assertEquals(II)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 334
    :goto_2
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 335
    throw p1

    :cond_3
    :goto_3
    return-object v0
.end method

.method protected abstract aZC()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation
.end method

.method public aZD()V
    .locals 3

    .line 68
    invoke-virtual {p0}, Ldef/cjk;->aZX()Ljava/lang/Object;

    move-result-object v0

    .line 69
    invoke-virtual {p0, v0}, Ldef/cjk;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 70
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v1}, Ldef/chq;->dU(Ljava/lang/Object;)J

    .line 71
    iget-object v2, p0, Ldef/cjk;->eex:Ldef/chx;

    invoke-virtual {v2, v1}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Ldef/cjk;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 72
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v0}, Ldef/chq;->y(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 73
    invoke-static {v0}, Ldef/cjk;->assertNotNull(Ljava/lang/Object;)V

    .line 74
    iget-object v2, p0, Ldef/cjk;->eex:Ldef/chx;

    invoke-virtual {v2, v1}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Ldef/cjk;->eex:Ldef/chx;

    invoke-virtual {v2, v0}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Ldef/cjk;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public aZE()V
    .locals 4

    .line 78
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXw()V

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x14

    if-ge v1, v2, :cond_0

    .line 81
    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 83
    :cond_0
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->aM(Ljava/lang/Iterable;)V

    .line 84
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2}, Ldef/chq;->count()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ldef/cjk;->assertEquals(JJ)V

    return-void
.end method

.method public aZF()V
    .locals 4

    .line 88
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXw()V

    .line 89
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->count()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ldef/cjk;->assertEquals(JJ)V

    .line 90
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/chq;->dU(Ljava/lang/Object;)J

    .line 91
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->count()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ldef/cjk;->assertEquals(JJ)V

    .line 92
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/chq;->dU(Ljava/lang/Object;)J

    .line 93
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->count()J

    move-result-wide v0

    const-wide/16 v2, 0x2

    invoke-static {v2, v3, v0, v1}, Ldef/cjk;->assertEquals(JJ)V

    return-void
.end method

.method public aZG()V
    .locals 2

    .line 97
    invoke-virtual {p0}, Ldef/cjk;->aZX()Ljava/lang/Object;

    move-result-object v0

    .line 98
    invoke-virtual {p0, v0}, Ldef/cjk;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 99
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->dU(Ljava/lang/Object;)J

    .line 101
    :try_start_0
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->dU(Ljava/lang/Object;)J

    const-string v0, "Inserting twice should not work"

    .line 102
    invoke-static {v0}, Ldef/cjk;->fail(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public aZH()V
    .locals 6

    .line 109
    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v0

    .line 110
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->dU(Ljava/lang/Object;)J

    move-result-wide v1

    .line 111
    iget-object v3, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v3, v0}, Ldef/chq;->dW(Ljava/lang/Object;)J

    move-result-wide v3

    .line 112
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXq()Ldef/chy;

    move-result-object v0

    iget-object v0, v0, Ldef/chy;->dEX:Ljava/lang/Class;

    const-class v5, Ljava/lang/Long;

    if-ne v0, v5, :cond_0

    .line 113
    invoke-static {v1, v2, v3, v4}, Ldef/cjk;->assertEquals(JJ)V

    :cond_0
    return-void
.end method

.method public aZI()V
    .locals 5

    .line 118
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXw()V

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 120
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x14

    if-ge v2, v3, :cond_1

    .line 122
    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v3

    .line 123
    rem-int/lit8 v4, v2, 0x2

    if-nez v4, :cond_0

    .line 124
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    :cond_0
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 128
    :cond_1
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v0}, Ldef/chq;->aN(Ljava/lang/Iterable;)V

    .line 129
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0, v1}, Ldef/chq;->aN(Ljava/lang/Iterable;)V

    .line 130
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2}, Ldef/chq;->count()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ldef/cjk;->assertEquals(JJ)V

    return-void
.end method

.method public aZJ()V
    .locals 3

    .line 134
    invoke-virtual {p0}, Ldef/cjk;->aZX()Ljava/lang/Object;

    move-result-object v0

    .line 135
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->dZ(Ljava/lang/Object;)V

    .line 136
    invoke-virtual {p0, v0}, Ldef/cjk;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 137
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v1}, Ldef/chq;->dU(Ljava/lang/Object;)J

    .line 138
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->y(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldef/cjk;->assertNotNull(Ljava/lang/Object;)V

    .line 139
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->dZ(Ljava/lang/Object;)V

    .line 140
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->y(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldef/cjk;->assertNull(Ljava/lang/Object;)V

    return-void
.end method

.method public aZK()V
    .locals 5

    .line 144
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xa

    if-ge v1, v2, :cond_0

    .line 146
    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v2

    .line 147
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 149
    :cond_0
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->aM(Ljava/lang/Iterable;)V

    .line 150
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1}, Ldef/chq;->aXw()V

    const-wide/16 v1, 0x0

    .line 151
    iget-object v3, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v3}, Ldef/chq;->count()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ldef/cjk;->assertEquals(JJ)V

    .line 152
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 153
    iget-object v2, p0, Ldef/cjk;->eex:Ldef/chx;

    invoke-virtual {v2, v1}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 154
    invoke-static {v1}, Ldef/cjk;->assertNotNull(Ljava/lang/Object;)V

    .line 155
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v1}, Ldef/chq;->y(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldef/cjk;->assertNull(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public aZL()V
    .locals 5

    .line 160
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xa

    if-ge v2, v3, :cond_0

    .line 162
    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v3

    .line 163
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 165
    :cond_0
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v0}, Ldef/chq;->aM(Ljava/lang/Iterable;)V

    .line 166
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 167
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x3

    .line 168
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x4

    .line 169
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x8

    .line 170
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v2}, Ldef/chq;->aP(Ljava/lang/Iterable;)V

    .line 172
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-long v0, v0

    iget-object v3, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v3}, Ldef/chq;->count()J

    move-result-wide v3

    invoke-static {v0, v1, v3, v4}, Ldef/cjk;->assertEquals(JJ)V

    .line 173
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 174
    iget-object v2, p0, Ldef/cjk;->eex:Ldef/chx;

    invoke-virtual {v2, v1}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 175
    invoke-static {v1}, Ldef/cjk;->assertNotNull(Ljava/lang/Object;)V

    .line 176
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v1}, Ldef/chq;->y(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldef/cjk;->assertNull(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public aZM()V
    .locals 5

    .line 181
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0xa

    if-ge v2, v3, :cond_0

    .line 183
    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v3

    .line 184
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 186
    :cond_0
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v0}, Ldef/chq;->aM(Ljava/lang/Iterable;)V

    .line 187
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 188
    iget-object v3, p0, Ldef/cjk;->eex:Ldef/chx;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    iget-object v1, p0, Ldef/cjk;->eex:Ldef/chx;

    const/4 v3, 0x3

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    iget-object v1, p0, Ldef/cjk;->eex:Ldef/chx;

    const/4 v3, 0x4

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    iget-object v1, p0, Ldef/cjk;->eex:Ldef/chx;

    const/16 v3, 0x8

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 192
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v2}, Ldef/chq;->aQ(Ljava/lang/Iterable;)V

    .line 193
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-long v0, v0

    iget-object v3, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v3}, Ldef/chq;->count()J

    move-result-wide v3

    invoke-static {v0, v1, v3, v4}, Ldef/cjk;->assertEquals(JJ)V

    .line 194
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 195
    invoke-static {v1}, Ldef/cjk;->assertNotNull(Ljava/lang/Object;)V

    .line 196
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v1}, Ldef/chq;->y(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldef/cjk;->assertNull(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public aZN()V
    .locals 5

    .line 201
    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v0

    .line 202
    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v1

    .line 203
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v0}, Ldef/chq;->dU(Ljava/lang/Object;)J

    move-result-wide v2

    .line 204
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0, v1}, Ldef/chq;->dU(Ljava/lang/Object;)J

    move-result-wide v0

    cmp-long v4, v2, v0

    if-eqz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 205
    :goto_0
    invoke-static {v0}, Ldef/cjk;->assertTrue(Z)V

    return-void
.end method

.method public aZO()V
    .locals 3

    .line 209
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXw()V

    .line 210
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xf

    if-ge v1, v2, :cond_0

    .line 212
    invoke-virtual {p0}, Ldef/cjk;->aZX()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Ldef/cjk;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 213
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 215
    :cond_0
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->aM(Ljava/lang/Iterable;)V

    .line 216
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1}, Ldef/chq;->aXu()Ljava/util/List;

    move-result-object v1

    .line 217
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ldef/cjk;->assertEquals(II)V

    return-void
.end method

.method public aZP()V
    .locals 7

    .line 221
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/chq;->dU(Ljava/lang/Object;)J

    .line 222
    invoke-virtual {p0}, Ldef/cjk;->aZX()Ljava/lang/Object;

    move-result-object v0

    .line 223
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {p0, v0}, Ldef/cjk;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/chq;->dU(Ljava/lang/Object;)J

    .line 224
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ldef/chq;->dU(Ljava/lang/Object;)J

    .line 226
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WHERE "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2}, Ldef/chq;->aXs()[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "=?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 227
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-virtual {v2, v1, v5}, Ldef/chq;->e(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 228
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v4, v2}, Ldef/cjk;->assertEquals(II)V

    .line 229
    iget-object v2, p0, Ldef/cjk;->eex:Ldef/chx;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/cjk;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public aZQ()V
    .locals 4

    .line 233
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXw()V

    .line 234
    invoke-virtual {p0}, Ldef/cjk;->aZY()Ljava/lang/Object;

    move-result-object v0

    .line 235
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->dU(Ljava/lang/Object;)J

    .line 236
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->eb(Ljava/lang/Object;)V

    .line 237
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->count()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ldef/cjk;->assertEquals(JJ)V

    return-void
.end method

.method public aZR()V
    .locals 4

    .line 241
    invoke-virtual {p0}, Ldef/cjk;->aZX()Ljava/lang/Object;

    move-result-object v0

    .line 242
    invoke-virtual {p0, v0}, Ldef/cjk;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 243
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v1}, Ldef/chq;->dU(Ljava/lang/Object;)J

    const-string v1, "42"

    const/4 v2, 0x5

    .line 245
    invoke-virtual {p0, v2, v1, v0}, Ldef/cjk;->a(ILjava/lang/String;Ljava/lang/Object;)Landroid/database/Cursor;

    move-result-object v1

    .line 247
    :try_start_0
    iget-object v3, p0, Ldef/cjk;->eex:Ldef/chx;

    invoke-virtual {v3, v1, v2}, Ldef/chx;->d(Landroid/database/Cursor;I)Ljava/lang/Object;

    move-result-object v2

    .line 248
    iget-object v3, p0, Ldef/cjk;->eex:Ldef/chx;

    invoke-virtual {v3, v2}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Ldef/cjk;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 250
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-void

    :catchall_0
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw v0
.end method

.method public aZS()V
    .locals 1

    const/16 v0, 0xa

    .line 255
    invoke-virtual {p0, v0}, Ldef/cjk;->te(I)V

    return-void
.end method

.method public aZT()V
    .locals 1

    const/4 v0, 0x0

    .line 259
    invoke-virtual {p0, v0}, Ldef/cjk;->te(I)V

    return-void
.end method

.method public aZU()V
    .locals 4

    .line 263
    invoke-virtual {p0}, Ldef/cjk;->aZW()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 266
    :cond_0
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXw()V

    const/4 v0, 0x0

    .line 267
    invoke-virtual {p0, v0}, Ldef/cjk;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 269
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->dX(Ljava/lang/Object;)V

    .line 270
    iget-object v1, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->dX(Ljava/lang/Object;)V

    const-wide/16 v0, 0x1

    .line 271
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2}, Ldef/chq;->count()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ldef/cjk;->assertEquals(JJ)V

    :cond_1
    return-void
.end method

.method public aZV()V
    .locals 5

    .line 276
    invoke-virtual {p0}, Ldef/cjk;->aZW()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 279
    :cond_0
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0}, Ldef/chq;->aXw()V

    .line 280
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 281
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x14

    if-ge v2, v3, :cond_2

    const/4 v3, 0x0

    .line 283
    invoke-virtual {p0, v3}, Ldef/cjk;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 284
    rem-int/lit8 v4, v2, 0x2

    if-nez v4, :cond_1

    .line 285
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 287
    :cond_1
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 289
    :cond_2
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v0}, Ldef/chq;->aO(Ljava/lang/Iterable;)V

    .line 290
    iget-object v0, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v0, v1}, Ldef/chq;->aO(Ljava/lang/Iterable;)V

    .line 291
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v0, v0

    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2}, Ldef/chq;->count()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ldef/cjk;->assertEquals(JJ)V

    return-void
.end method

.method protected aZW()Z
    .locals 1

    const/4 v0, 0x0

    .line 341
    invoke-virtual {p0, v0}, Ldef/cjk;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "Test is not available for entities with non-null keys"

    .line 342
    invoke-static {v0}, Ldef/chu;->d(Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected aZX()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    const v1, 0x186a0

    if-ge v0, v1, :cond_1

    .line 351
    invoke-virtual {p0}, Ldef/cjk;->aZC()Ljava/lang/Object;

    move-result-object v1

    .line 352
    iget-object v2, p0, Ldef/cjk;->eeA:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 356
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Could not find a new PK"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected aZY()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 360
    invoke-virtual {p0}, Ldef/cjk;->aZX()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Ldef/cjk;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected abstract eB(Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)TT;"
        }
    .end annotation
.end method

.method protected setUp()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 52
    invoke-super {p0}, Ldef/cji;->setUp()V

    .line 53
    iget-object v0, p0, Ldef/cjk;->eex:Ldef/chx;

    invoke-virtual {v0}, Ldef/chx;->aXp()[Ldef/chy;

    move-result-object v0

    .line 54
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 55
    iget-boolean v4, v3, Ldef/chy;->ecx:Z

    if-eqz v4, :cond_1

    .line 56
    iget-object v4, p0, Ldef/cjk;->eey:Ldef/chy;

    if-nez v4, :cond_0

    .line 59
    iput-object v3, p0, Ldef/cjk;->eey:Ldef/chy;

    goto :goto_1

    .line 57
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Test does not work with multiple PK columns"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 62
    :cond_2
    iget-object v0, p0, Ldef/cjk;->eey:Ldef/chy;

    if-eqz v0, :cond_3

    return-void

    .line 63
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Test does not work without a PK column"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected te(I)V
    .locals 3

    .line 295
    invoke-virtual {p0}, Ldef/cjk;->aZX()Ljava/lang/Object;

    move-result-object v0

    .line 296
    invoke-virtual {p0, v0}, Ldef/cjk;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 297
    iget-object v2, p0, Ldef/cjk;->ecv:Ldef/chq;

    invoke-virtual {v2, v1}, Ldef/chq;->dU(Ljava/lang/Object;)J

    const-string v1, "42"

    .line 299
    invoke-virtual {p0, p1, v1, v0}, Ldef/cjk;->a(ILjava/lang/String;Ljava/lang/Object;)Landroid/database/Cursor;

    move-result-object v1

    .line 301
    :try_start_0
    iget-object v2, p0, Ldef/cjk;->eex:Ldef/chx;

    invoke-virtual {v2, v1, p1}, Ldef/chx;->c(Landroid/database/Cursor;I)Ljava/lang/Object;

    move-result-object p1

    .line 302
    invoke-static {v0, p1}, Ldef/cjk;->assertEquals(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 304
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-void

    :catchall_0
    move-exception p1

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw p1
.end method
