.class public Ldef/bty;
.super Ldef/bun;


# static fields
.field static final a:I = 0x20

.field static final b:I = 0x270f

.field static dMo:Ljava/nio/FloatBuffer;

.field static dMp:Ljava/nio/FloatBuffer;

.field static dMq:Ljava/nio/ShortBuffer;


# instance fields
.field private dMm:[I

.field dMn:Ljavax/microedition/khronos/opengles/GL10;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ldef/bun;-><init>()V

    const/16 v0, 0x20

    new-array v0, v0, [I

    iput-object v0, p0, Ldef/bty;->dMm:[I

    const/16 v0, 0x100

    invoke-static {v0}, Ldef/bty;->rd(I)Ljava/nio/FloatBuffer;

    move-result-object v1

    sput-object v1, Ldef/bty;->dMo:Ljava/nio/FloatBuffer;

    invoke-static {v0}, Ldef/bty;->rd(I)Ljava/nio/FloatBuffer;

    move-result-object v1

    sput-object v1, Ldef/bty;->dMp:Ljava/nio/FloatBuffer;

    invoke-static {v0}, Ldef/bty;->re(I)Ljava/nio/ShortBuffer;

    move-result-object v0

    sput-object v0, Ldef/bty;->dMq:Ljava/nio/ShortBuffer;

    return-void
.end method

.method private static b(Ljava/nio/FloatBuffer;[F)Ljava/nio/FloatBuffer;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->capacity()I

    move-result v1

    array-length v2, p1

    if-ge v1, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    :cond_1
    :goto_0
    array-length p0, p1

    mul-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ldef/bty;->rd(I)Ljava/nio/FloatBuffer;

    move-result-object p0

    :goto_1
    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    invoke-virtual {p0, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method private static b(Ljava/nio/ShortBuffer;[S)Ljava/nio/ShortBuffer;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->capacity()I

    move-result v1

    array-length v2, p1

    if-ge v1, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    :cond_1
    :goto_0
    array-length p0, p1

    mul-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ldef/bty;->re(I)Ljava/nio/ShortBuffer;

    move-result-object p0

    :goto_1
    invoke-virtual {p0, p1}, Ljava/nio/ShortBuffer;->put([S)Ljava/nio/ShortBuffer;

    invoke-virtual {p0, v0}, Ljava/nio/ShortBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method private static rd(I)Ljava/nio/FloatBuffer;
    .locals 1

    mul-int/lit8 p0, p0, 0x4

    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object p0

    return-object p0
.end method

.method private static re(I)Ljava/nio/ShortBuffer;
    .locals 0

    invoke-static {p0}, Ljava/nio/ShortBuffer;->allocate(I)Ljava/nio/ShortBuffer;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a()V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Ldef/bty;->dMm:[I

    array-length v2, v2

    if-lt v1, v2, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, Ldef/bty;->dMm:[I

    aget v2, v2, v1

    if-eqz v2, :cond_1

    iget-object v2, p0, Ldef/bty;->dMn:Ljavax/microedition/khronos/opengles/GL10;

    iget-object v3, p0, Ldef/bty;->dMm:[I

    const/4 v4, 0x1

    invoke-interface {v2, v4, v3, v1}, Ljavax/microedition/khronos/opengles/GL10;->glDeleteTextures(I[II)V

    iget-object v2, p0, Ldef/bty;->dMm:[I

    aput v0, v2, v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public a(II)V
    .locals 4

    iget-object v0, p0, Ldef/bty;->dMm:[I

    array-length v0, v0

    add-int/lit8 v1, p1, 0x1

    if-ge v0, v1, :cond_0

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v1, v1, 0xa

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [I

    iget-object v1, p0, Ldef/bty;->dMm:[I

    iget-object v2, p0, Ldef/bty;->dMm:[I

    array-length v2, v2

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v0, p0, Ldef/bty;->dMm:[I

    :cond_0
    iget-object v0, p0, Ldef/bty;->dMm:[I

    aput p2, v0, p1

    invoke-virtual {p0, p1}, Ldef/bty;->b(I)V

    return-void
.end method

.method public a(II[S[F[FFI)V
    .locals 6

    float-to-double v0, p6

    const-wide v2, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v4, v0, v2

    if-gez v4, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ldef/bty;->dMn:Ljavax/microedition/khronos/opengles/GL10;

    if-eqz v0, :cond_5

    iget-boolean v1, p0, Ldef/bty;->m:Z

    const/16 v2, 0xb44

    if-eqz v1, :cond_1

    invoke-interface {v0, v2}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    goto :goto_0

    :cond_1
    invoke-interface {v0, v2}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    :goto_0
    const/16 v1, 0xde1

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    const/16 v2, 0xbe2

    invoke-interface {v0, v2}, Ljavax/microedition/khronos/opengles/GL10;->glEnable(I)V

    const/4 v2, 0x1

    const/16 v3, 0x302

    const/4 v4, 0x0

    packed-switch p7, :pswitch_data_0

    iget-boolean p7, p0, Ldef/bty;->n:Z

    if-eqz p7, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :pswitch_0
    const/16 v2, 0x300

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/16 v2, 0x303

    :goto_2
    :pswitch_1
    invoke-interface {v0, v3, v2}, Ljavax/microedition/khronos/opengles/GL10;->glBlendFunc(II)V

    const/high16 p7, 0x437f0000    # 255.0f

    mul-float p7, p7, p6

    iget v2, p0, Ldef/bty;->od:F

    mul-float p7, p7, v2

    float-to-int p7, p7

    if-gez p7, :cond_3

    goto :goto_3

    :cond_3
    const/16 v2, 0xff

    :goto_3
    iget-object p7, p0, Ldef/bty;->dMA:Ljava/util/List;

    invoke-interface {p7, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p7

    check-cast p7, Ldef/bun$a;

    iget p7, p7, Ldef/bun$a;->a:F

    iget-object v2, p0, Ldef/bty;->dMA:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldef/bun$a;

    iget v2, v2, Ldef/bun$a;->b:F

    iget-object v3, p0, Ldef/bty;->dMA:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bun$a;

    iget v3, v3, Ldef/bun$a;->c:F

    iget-boolean v5, p0, Ldef/bty;->n:Z

    if-eqz v5, :cond_4

    iget v5, p0, Ldef/bty;->bEG:F

    mul-float v5, v5, p6

    mul-float v5, v5, p7

    iget p7, p0, Ldef/bty;->k:F

    mul-float p7, p7, p6

    mul-float p7, p7, v2

    iget v2, p0, Ldef/bty;->oe:F

    mul-float v2, v2, p6

    :goto_4
    mul-float v2, v2, v3

    iget v3, p0, Ldef/bty;->od:F

    mul-float v3, v3, p6

    invoke-interface {v0, v5, p7, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glColor4f(FFFF)V

    goto :goto_5

    :cond_4
    iget v5, p0, Ldef/bty;->bEG:F

    mul-float v5, v5, p7

    iget p7, p0, Ldef/bty;->k:F

    mul-float p7, p7, v2

    iget v2, p0, Ldef/bty;->oe:F

    goto :goto_4

    :goto_5
    iget-object p6, p0, Ldef/bty;->dMm:[I

    aget p1, p6, p1

    invoke-interface {v0, v1, p1}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    const p1, 0x8078

    invoke-interface {v0, p1}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    const p1, 0x8074

    invoke-interface {v0, p1}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    sget-object p1, Ldef/bty;->dMo:Ljava/nio/FloatBuffer;

    invoke-static {p1, p5}, Ldef/bty;->b(Ljava/nio/FloatBuffer;[F)Ljava/nio/FloatBuffer;

    move-result-object p1

    sput-object p1, Ldef/bty;->dMo:Ljava/nio/FloatBuffer;

    sget-object p1, Ldef/bty;->dMo:Ljava/nio/FloatBuffer;

    const/16 p5, 0x1406

    const/4 p6, 0x2

    invoke-interface {v0, p6, p5, v4, p1}, Ljavax/microedition/khronos/opengles/GL10;->glTexCoordPointer(IIILjava/nio/Buffer;)V

    sget-object p1, Ldef/bty;->dMp:Ljava/nio/FloatBuffer;

    invoke-static {p1, p4}, Ldef/bty;->b(Ljava/nio/FloatBuffer;[F)Ljava/nio/FloatBuffer;

    move-result-object p1

    sput-object p1, Ldef/bty;->dMp:Ljava/nio/FloatBuffer;

    sget-object p1, Ldef/bty;->dMp:Ljava/nio/FloatBuffer;

    invoke-interface {v0, p6, p5, v4, p1}, Ljavax/microedition/khronos/opengles/GL10;->glVertexPointer(IIILjava/nio/Buffer;)V

    sget-object p1, Ldef/bty;->dMq:Ljava/nio/ShortBuffer;

    invoke-static {p1, p3}, Ldef/bty;->b(Ljava/nio/ShortBuffer;[S)Ljava/nio/ShortBuffer;

    move-result-object p1

    sput-object p1, Ldef/bty;->dMq:Ljava/nio/ShortBuffer;

    const/4 p1, 0x4

    const/16 p3, 0x1403

    sget-object p4, Ldef/bty;->dMq:Ljava/nio/ShortBuffer;

    invoke-interface {v0, p1, p2, p3, p4}, Ljavax/microedition/khronos/opengles/GL10;->glDrawElements(IIILjava/nio/Buffer;)V

    return-void

    :cond_5
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "\u63cf\u753b\u306e\u524d\u306bmodel.setGL( gl )\u3092\u547c\u3076\u5fc5\u8981\u304c\u3042\u308a\u307e\u3059"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public a(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 0

    iput-object p1, p0, Ldef/bty;->dMn:Ljavax/microedition/khronos/opengles/GL10;

    return-void
.end method

.method public aLg()I
    .locals 6

    iget-object v0, p0, Ldef/bty;->dMm:[I

    array-length v0, v0

    iget v1, p0, Ldef/bty;->h:I

    :goto_0
    const/16 v2, 0x270f

    if-lt v1, v0, :cond_0

    mul-int/lit8 v1, v0, 0x2

    new-array v1, v1, [I

    iget-object v3, p0, Ldef/bty;->dMm:[I

    iget-object v4, p0, Ldef/bty;->dMm:[I

    array-length v4, v4

    const/4 v5, 0x0

    invoke-static {v3, v5, v1, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v1, p0, Ldef/bty;->dMm:[I

    iget-object v1, p0, Ldef/bty;->dMm:[I

    aput v2, v1, v0

    return v0

    :cond_0
    iget-object v3, p0, Ldef/bty;->dMm:[I

    aget v3, v3, v1

    const/4 v4, 0x1

    if-ge v3, v4, :cond_1

    iget-object v0, p0, Ldef/bty;->dMm:[I

    aput v2, v0, v1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public aLw()V
    .locals 2

    iget-object v0, p0, Ldef/bty;->dMn:Ljavax/microedition/khronos/opengles/GL10;

    const/16 v1, 0x900

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/opengles/GL10;->glFrontFace(I)V

    return-void
.end method

.method public qP(I)V
    .locals 2

    iget-object v0, p0, Ldef/bty;->dMm:[I

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Ldef/bty;->dMm:[I

    const/4 v1, 0x0

    aput v1, v0, p1

    :cond_0
    return-void
.end method
