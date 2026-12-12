.class public abstract Ldef/cjj;
.super Ldef/cjk;
.source "AbstractDaoTestLongPk.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Ldef/chq<",
        "TT;",
        "Ljava/lang/Long;",
        ">;T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/cjk<",
        "TD;TT;",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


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

    .line 32
    invoke-direct {p0, p1}, Ldef/cjk;-><init>(Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method protected aZA()Ljava/lang/Long;
    .locals 2

    .line 37
    iget-object v0, p0, Ldef/cjj;->random:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public aZB()V
    .locals 3

    .line 41
    iget-object v0, p0, Ldef/cjj;->eex:Ldef/chx;

    invoke-virtual {v0}, Ldef/chx;->aov()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 42
    invoke-virtual {p0, v0}, Ldef/cjj;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 44
    invoke-virtual {p0, v0}, Ldef/cjj;->eB(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 46
    iget-object v2, p0, Ldef/cjj;->ecv:Ldef/chq;

    invoke-virtual {v2, v1}, Ldef/chq;->dU(Ljava/lang/Object;)J

    .line 47
    iget-object v2, p0, Ldef/cjj;->ecv:Ldef/chq;

    invoke-virtual {v2, v0}, Ldef/chq;->dU(Ljava/lang/Object;)J

    .line 49
    iget-object v2, p0, Ldef/cjj;->eex:Ldef/chx;

    invoke-virtual {v2, v1}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 50
    invoke-static {v1}, Ldef/cjj;->assertNotNull(Ljava/lang/Object;)V

    .line 51
    iget-object v2, p0, Ldef/cjj;->eex:Ldef/chx;

    invoke-virtual {v2, v0}, Ldef/chx;->aL(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    .line 52
    invoke-static {v0}, Ldef/cjj;->assertNotNull(Ljava/lang/Object;)V

    .line 54
    invoke-virtual {v1, v0}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ldef/cjj;->assertFalse(Z)V

    .line 56
    iget-object v2, p0, Ldef/cjj;->ecv:Ldef/chq;

    invoke-virtual {v2, v1}, Ldef/chq;->y(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ldef/cjj;->assertNotNull(Ljava/lang/Object;)V

    .line 57
    iget-object v1, p0, Ldef/cjj;->ecv:Ldef/chq;

    invoke-virtual {v1, v0}, Ldef/chq;->y(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ldef/cjj;->assertNotNull(Ljava/lang/Object;)V

    goto :goto_0

    .line 59
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Skipping testAssignPk for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/cjj;->eew:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " (createEntity returned null for null key)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/chu;->d(Ljava/lang/String;)I

    goto :goto_0

    .line 62
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Skipping testAssignPk for not updateable "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/cjj;->eew:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/chu;->d(Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method protected synthetic aZC()Ljava/lang/Object;
    .locals 1

    .line 29
    invoke-virtual {p0}, Ldef/cjj;->aZA()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method
