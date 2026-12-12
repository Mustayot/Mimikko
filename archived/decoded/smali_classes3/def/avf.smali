.class public Ldef/avf;
.super Ljava/lang/Object;
.source "SetDefDskModel.java"


# instance fields
.field private bTY:Ljava/lang/String;

.field private bTZ:Ljava/lang/String;

.field private bUa:Ljava/lang/String;

.field private bUb:Ljava/lang/String;

.field private bUc:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 10
    iput-object v0, p0, Ldef/avf;->bTY:Ljava/lang/String;

    const-string v0, ""

    .line 11
    iput-object v0, p0, Ldef/avf;->bTZ:Ljava/lang/String;

    const-string v0, ""

    .line 12
    iput-object v0, p0, Ldef/avf;->bUa:Ljava/lang/String;

    const-string v0, ""

    .line 13
    iput-object v0, p0, Ldef/avf;->bUb:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public aar()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Ldef/avf;->bTY:Ljava/lang/String;

    return-object v0
.end method

.method public aas()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Ldef/avf;->bTZ:Ljava/lang/String;

    return-object v0
.end method

.method public aat()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Ldef/avf;->bUa:Ljava/lang/String;

    return-object v0
.end method

.method public aau()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Ldef/avf;->bUb:Ljava/lang/String;

    return-object v0
.end method

.method public fk(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Ldef/avf;->bTY:Ljava/lang/String;

    return-void
.end method

.method public fl(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    .line 29
    :cond_0
    iput-object p1, p0, Ldef/avf;->bTZ:Ljava/lang/String;

    return-void
.end method

.method public fm(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    .line 41
    :cond_0
    iput-object p1, p0, Ldef/avf;->bUa:Ljava/lang/String;

    return-void
.end method

.method public fn(Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    const-string p1, ""

    .line 53
    :cond_0
    iput-object p1, p0, Ldef/avf;->bUb:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SetDefDskModel{actType=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/avf;->bTY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", enterScenario=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/avf;->bTZ:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", settingScenario=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/avf;->bUa:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", defaultDeskPkg=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/avf;->bUb:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", preStepTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Ldef/avf;->bUc:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
