.class public Ldef/wk$b;
.super Ljava/lang/Object;
.source "TextSampleEntry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/wk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field aOq:I

.field aOr:I

.field aOs:I

.field aOt:I

.field aOu:I

.field aOv:[I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 317
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 315
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Ldef/wk$b;->aOv:[I

    return-void

    :array_0
    .array-data 4
        0xff
        0xff
        0xff
        0xff
    .end array-data
.end method

.method public constructor <init>(IIIII[I)V
    .locals 1

    .line 320
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 315
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Ldef/wk$b;->aOv:[I

    .line 321
    iput p1, p0, Ldef/wk$b;->aOq:I

    .line 322
    iput p2, p0, Ldef/wk$b;->aOr:I

    .line 323
    iput p3, p0, Ldef/wk$b;->aOs:I

    .line 324
    iput p4, p0, Ldef/wk$b;->aOt:I

    .line 325
    iput p5, p0, Ldef/wk$b;->aOu:I

    .line 326
    iput-object p6, p0, Ldef/wk$b;->aOv:[I

    return-void

    :array_0
    .array-data 4
        0xff
        0xff
        0xff
        0xff
    .end array-data
.end method


# virtual methods
.method public B(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 344
    iget v0, p0, Ldef/wk$b;->aOq:I

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 345
    iget v0, p0, Ldef/wk$b;->aOr:I

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 346
    iget v0, p0, Ldef/wk$b;->aOs:I

    invoke-static {p1, v0}, Ldef/so;->d(Ljava/nio/ByteBuffer;I)V

    .line 347
    iget v0, p0, Ldef/wk$b;->aOt:I

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 348
    iget v0, p0, Ldef/wk$b;->aOu:I

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 349
    iget-object v0, p0, Ldef/wk$b;->aOv:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 350
    iget-object v0, p0, Ldef/wk$b;->aOv:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 351
    iget-object v0, p0, Ldef/wk$b;->aOv:[I

    const/4 v1, 0x2

    aget v0, v0, v1

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    .line 352
    iget-object v0, p0, Ldef/wk$b;->aOv:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    invoke-static {p1, v0}, Ldef/so;->f(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method public H(Ljava/nio/ByteBuffer;)V
    .locals 3

    .line 330
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wk$b;->aOq:I

    .line 331
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wk$b;->aOr:I

    .line 332
    invoke-static {p1}, Ldef/sm;->p(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wk$b;->aOs:I

    .line 333
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wk$b;->aOt:I

    .line 334
    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v0

    iput v0, p0, Ldef/wk$b;->aOu:I

    const/4 v0, 0x4

    .line 335
    new-array v0, v0, [I

    iput-object v0, p0, Ldef/wk$b;->aOv:[I

    .line 336
    iget-object v0, p0, Ldef/wk$b;->aOv:[I

    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 337
    iget-object v0, p0, Ldef/wk$b;->aOv:[I

    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v1

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 338
    iget-object v0, p0, Ldef/wk$b;->aOv:[I

    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result v1

    const/4 v2, 0x2

    aput v1, v0, v2

    .line 339
    iget-object v0, p0, Ldef/wk$b;->aOv:[I

    invoke-static {p1}, Ldef/sm;->r(Ljava/nio/ByteBuffer;)I

    move-result p1

    const/4 v1, 0x3

    aput p1, v0, v1

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_8

    .line 358
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 360
    :cond_1
    check-cast p1, Ldef/wk$b;

    .line 362
    iget v2, p0, Ldef/wk$b;->aOr:I

    iget v3, p1, Ldef/wk$b;->aOr:I

    if-eq v2, v3, :cond_2

    return v1

    .line 363
    :cond_2
    iget v2, p0, Ldef/wk$b;->aOt:I

    iget v3, p1, Ldef/wk$b;->aOt:I

    if-eq v2, v3, :cond_3

    return v1

    .line 364
    :cond_3
    iget v2, p0, Ldef/wk$b;->aOs:I

    iget v3, p1, Ldef/wk$b;->aOs:I

    if-eq v2, v3, :cond_4

    return v1

    .line 365
    :cond_4
    iget v2, p0, Ldef/wk$b;->aOu:I

    iget v3, p1, Ldef/wk$b;->aOu:I

    if-eq v2, v3, :cond_5

    return v1

    .line 366
    :cond_5
    iget v2, p0, Ldef/wk$b;->aOq:I

    iget v3, p1, Ldef/wk$b;->aOq:I

    if-eq v2, v3, :cond_6

    return v1

    .line 367
    :cond_6
    iget-object v2, p0, Ldef/wk$b;->aOv:[I

    iget-object p1, p1, Ldef/wk$b;->aOv:[I

    invoke-static {v2, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p1

    if-nez p1, :cond_7

    return v1

    :cond_7
    return v0

    :cond_8
    :goto_0
    return v1
.end method

.method public getSize()I
    .locals 1

    const/16 v0, 0xc

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 374
    iget v0, p0, Ldef/wk$b;->aOq:I

    mul-int/lit8 v0, v0, 0x1f

    .line 375
    iget v1, p0, Ldef/wk$b;->aOr:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 376
    iget v1, p0, Ldef/wk$b;->aOs:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 377
    iget v1, p0, Ldef/wk$b;->aOt:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 378
    iget v1, p0, Ldef/wk$b;->aOu:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 379
    iget-object v1, p0, Ldef/wk$b;->aOv:[I

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldef/wk$b;->aOv:[I

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([I)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method
