.class public Ldef/agh;
.super Ljava/lang/Object;
.source "ChromaFormat.java"


# static fields
.field public static bmA:Ldef/agh;

.field public static bmx:Ldef/agh;

.field public static bmy:Ldef/agh;

.field public static bmz:Ldef/agh;


# instance fields
.field private bmB:I

.field private bmC:I

.field private id:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 29
    new-instance v0, Ldef/agh;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Ldef/agh;-><init>(III)V

    sput-object v0, Ldef/agh;->bmx:Ldef/agh;

    .line 30
    new-instance v0, Ldef/agh;

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1, v1}, Ldef/agh;-><init>(III)V

    sput-object v0, Ldef/agh;->bmy:Ldef/agh;

    .line 31
    new-instance v0, Ldef/agh;

    invoke-direct {v0, v1, v1, v2}, Ldef/agh;-><init>(III)V

    sput-object v0, Ldef/agh;->bmz:Ldef/agh;

    .line 32
    new-instance v0, Ldef/agh;

    const/4 v1, 0x3

    invoke-direct {v0, v1, v2, v2}, Ldef/agh;-><init>(III)V

    sput-object v0, Ldef/agh;->bmA:Ldef/agh;

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Ldef/agh;->id:I

    .line 40
    iput p2, p0, Ldef/agh;->bmB:I

    .line 41
    iput p3, p0, Ldef/agh;->bmC:I

    return-void
.end method

.method public static hj(I)Ldef/agh;
    .locals 1

    .line 45
    sget-object v0, Ldef/agh;->bmx:Ldef/agh;

    iget v0, v0, Ldef/agh;->id:I

    if-ne p0, v0, :cond_0

    .line 46
    sget-object p0, Ldef/agh;->bmx:Ldef/agh;

    return-object p0

    .line 47
    :cond_0
    sget-object v0, Ldef/agh;->bmy:Ldef/agh;

    iget v0, v0, Ldef/agh;->id:I

    if-ne p0, v0, :cond_1

    .line 48
    sget-object p0, Ldef/agh;->bmy:Ldef/agh;

    return-object p0

    .line 49
    :cond_1
    sget-object v0, Ldef/agh;->bmz:Ldef/agh;

    iget v0, v0, Ldef/agh;->id:I

    if-ne p0, v0, :cond_2

    .line 50
    sget-object p0, Ldef/agh;->bmz:Ldef/agh;

    return-object p0

    .line 51
    :cond_2
    sget-object v0, Ldef/agh;->bmA:Ldef/agh;

    iget v0, v0, Ldef/agh;->id:I

    if-ne p0, v0, :cond_3

    .line 52
    sget-object p0, Ldef/agh;->bmA:Ldef/agh;

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public Oi()I
    .locals 1

    .line 62
    iget v0, p0, Ldef/agh;->bmB:I

    return v0
.end method

.method public Oj()I
    .locals 1

    .line 66
    iget v0, p0, Ldef/agh;->bmC:I

    return v0
.end method

.method public getId()I
    .locals 1

    .line 58
    iget v0, p0, Ldef/agh;->id:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ChromaFormat{\nid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 72
    iget v1, p0, Ldef/agh;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " subWidth="

    .line 73
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/agh;->bmB:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " subHeight="

    .line 74
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ldef/agh;->bmC:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    .line 75
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 71
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
