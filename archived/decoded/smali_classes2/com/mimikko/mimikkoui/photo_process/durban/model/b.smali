.class public Lcom/mimikko/mimikkoui/photo_process/durban/model/b;
.super Ljava/lang/Object;
.source "ExifInfo.java"


# instance fields
.field private cIV:I

.field private cIW:I

.field private cIX:I


# direct methods
.method public constructor <init>(III)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIV:I

    .line 29
    iput p2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIW:I

    .line 30
    iput p3, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIX:I

    return-void
.end method


# virtual methods
.method public arP()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIV:I

    return v0
.end method

.method public arQ()I
    .locals 1

    .line 38
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIW:I

    return v0
.end method

.method public arR()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIX:I

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_5

    .line 60
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 62
    :cond_1
    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;

    .line 64
    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIV:I

    iget v3, p1, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIV:I

    if-eq v2, v3, :cond_2

    return v1

    .line 65
    :cond_2
    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIW:I

    iget v3, p1, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIW:I

    if-eq v2, v3, :cond_3

    return v1

    .line 66
    :cond_3
    iget v2, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIX:I

    iget p1, p1, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIX:I

    if-ne v2, p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_5
    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 72
    iget v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIV:I

    mul-int/lit8 v0, v0, 0x1f

    .line 73
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIW:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 74
    iget v1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIX:I

    add-int/2addr v0, v1

    return v0
.end method

.method public nm(I)V
    .locals 0

    .line 46
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIV:I

    return-void
.end method

.method public nn(I)V
    .locals 0

    .line 50
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIW:I

    return-void
.end method

.method public no(I)V
    .locals 0

    .line 54
    iput p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/model/b;->cIX:I

    return-void
.end method
