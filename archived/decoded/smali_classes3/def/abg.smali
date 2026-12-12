.class public Ldef/abg;
.super Ljava/lang/Object;
.source "TrackMetaData.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private aLq:Ljava/util/Date;

.field private aLr:J

.field private aLt:F

.field private aLu:Ldef/ahe;

.field private aMB:D

.field private aMy:J

.field aMz:I

.field private baW:I

.field private creationTime:Ljava/util/Date;

.field private ix:D

.field private language:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "eng"

    .line 26
    iput-object v0, p0, Ldef/abg;->language:Ljava/lang/String;

    .line 28
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Ldef/abg;->aLq:Ljava/util/Date;

    .line 29
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Ldef/abg;->creationTime:Ljava/util/Date;

    .line 30
    sget-object v0, Ldef/ahe;->boY:Ldef/ahe;

    iput-object v0, p0, Ldef/abg;->aLu:Ldef/ahe;

    const-wide/16 v0, 0x1

    .line 34
    iput-wide v0, p0, Ldef/abg;->aMy:J

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Ldef/abg;->baW:I

    return-void
.end method


# virtual methods
.method public CD()Ljava/util/Date;
    .locals 1

    .line 62
    iget-object v0, p0, Ldef/abg;->aLq:Ljava/util/Date;

    return-object v0
.end method

.method public CE()J
    .locals 2

    .line 54
    iget-wide v0, p0, Ldef/abg;->aLr:J

    return-wide v0
.end method

.method public CK()Ldef/ahe;
    .locals 1

    .line 126
    iget-object v0, p0, Ldef/abg;->aLu:Ldef/ahe;

    return-object v0
.end method

.method public DK()J
    .locals 2

    .line 94
    iget-wide v0, p0, Ldef/abg;->aMy:J

    return-wide v0
.end method

.method public DM()D
    .locals 2

    .line 86
    iget-wide v0, p0, Ldef/abg;->aMB:D

    return-wide v0
.end method

.method public a(Ldef/ahe;)V
    .locals 0

    .line 130
    iput-object p1, p0, Ldef/abg;->aLu:Ldef/ahe;

    return-void
.end method

.method public ai(J)V
    .locals 0

    .line 58
    iput-wide p1, p0, Ldef/abg;->aLr:J

    return-void
.end method

.method public av(J)V
    .locals 0

    .line 98
    iput-wide p1, p0, Ldef/abg;->aMy:J

    return-void
.end method

.method public b(Ljava/util/Date;)V
    .locals 0

    .line 66
    iput-object p1, p0, Ldef/abg;->aLq:Ljava/util/Date;

    return-void
.end method

.method public clone()Ljava/lang/Object;
    .locals 1

    .line 135
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public cw()D
    .locals 2

    .line 78
    iget-wide v0, p0, Ldef/abg;->ix:D

    return-wide v0
.end method

.method public dI(I)V
    .locals 0

    .line 106
    iput p1, p0, Ldef/abg;->aMz:I

    return-void
.end method

.method public fw(I)V
    .locals 0

    .line 122
    iput p1, p0, Ldef/abg;->baW:I

    return-void
.end method

.method public getCreationTime()Ljava/util/Date;
    .locals 1

    .line 70
    iget-object v0, p0, Ldef/abg;->creationTime:Ljava/util/Date;

    return-object v0
.end method

.method public getGroup()I
    .locals 1

    .line 118
    iget v0, p0, Ldef/abg;->baW:I

    return v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Ldef/abg;->language:Ljava/lang/String;

    return-object v0
.end method

.method public getLayer()I
    .locals 1

    .line 102
    iget v0, p0, Ldef/abg;->aMz:I

    return v0
.end method

.method public getVolume()F
    .locals 1

    .line 110
    iget v0, p0, Ldef/abg;->aLt:F

    return v0
.end method

.method public l(D)V
    .locals 0

    .line 82
    iput-wide p1, p0, Ldef/abg;->ix:D

    return-void
.end method

.method public m(D)V
    .locals 0

    .line 90
    iput-wide p1, p0, Ldef/abg;->aMB:D

    return-void
.end method

.method public setCreationTime(Ljava/util/Date;)V
    .locals 0

    .line 74
    iput-object p1, p0, Ldef/abg;->creationTime:Ljava/util/Date;

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Ldef/abg;->language:Ljava/lang/String;

    return-void
.end method

.method public setVolume(F)V
    .locals 0

    .line 114
    iput p1, p0, Ldef/abg;->aLt:F

    return-void
.end method
