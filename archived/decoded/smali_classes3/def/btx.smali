.class public Ldef/btx;
.super Ljava/lang/Object;


# static fields
.field static final d:I = 0x3e7

.field static dMi:Ljava/nio/FloatBuffer;

.field static dMj:Ljava/nio/FloatBuffer;

.field static dMk:Ljava/nio/ShortBuffer;

.field static dMl:Ljava/nio/FloatBuffer;

.field static e:I

.field static g:Ljava/nio/ByteBuffer;

.field static h:[F

.field static i:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    new-array v0, v0, [F

    sput-object v0, Ldef/btx;->h:[F

    const/16 v0, 0x10

    new-array v0, v0, [B

    sput-object v0, Ldef/btx;->i:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljavax/microedition/khronos/opengles/GL10;Landroid/content/Context;Ljava/lang/String;Z)I
    .locals 0

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p0, p1, p3}, Ldef/btx;->a(Ljavax/microedition/khronos/opengles/GL10;Ljava/io/InputStream;Z)I

    move-result p0

    return p0
.end method

.method public static a(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Bitmap;)I
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Ldef/btx;->a(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Bitmap;Z)I

    move-result p0

    return p0
.end method

.method public static a(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Bitmap;Z)I
    .locals 8

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-static {p0}, Ldef/btx;->e(Ljavax/microedition/khronos/opengles/GL10;)I

    move-result v2

    const/16 v3, 0xde1

    invoke-interface {p0, v3, v2}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    const/4 v4, 0x1

    :try_start_0
    move-object v5, p0

    check-cast v5, Ljavax/microedition/khronos/opengles/GL11;

    const v6, 0x8191

    invoke-interface {v5, v3, v6, v4}, Ljavax/microedition/khronos/opengles/GL11;->glTexParameteri(III)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v5

    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const v5, 0x46180400    # 9729.0f

    const/16 v6, 0x2801

    invoke-interface {p0, v3, v6, v5}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const v7, 0x461c0c00    # 9987.0f

    invoke-interface {p0, v3, v6, v7}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v6, 0x2800

    invoke-interface {p0, v3, v6, v5}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v5, 0x2802

    const v6, 0x47012f00    # 33071.0f

    invoke-interface {p0, v3, v5, v6}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v5, 0x2803

    invoke-interface {p0, v3, v5, v6}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v5, 0x2300

    const/16 v6, 0x2200

    const/high16 v7, 0x46040000    # 8448.0f

    invoke-interface {p0, v5, v6, v7}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    const/4 p0, 0x0

    move-object v6, p1

    const/4 v5, 0x0

    :goto_1
    if-lt v0, v4, :cond_6

    if-ge v1, v4, :cond_0

    goto :goto_3

    :cond_0
    invoke-static {v3, v5, v6, p0}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    if-eq v0, v4, :cond_4

    if-ne v1, v4, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v5, v5, 0x1

    div-int/lit8 v0, v0, 0x2

    div-int/lit8 v1, v1, 0x2

    invoke-static {v6, v1, v0, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v7

    if-nez p2, :cond_2

    if-eq v6, p1, :cond_3

    :cond_2
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    move-object v6, v7

    goto :goto_1

    :cond_4
    :goto_2
    if-nez p2, :cond_5

    if-eq v6, p1, :cond_6

    :cond_5
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_6
    :goto_3
    return v2
.end method

.method public static a(Ljavax/microedition/khronos/opengles/GL10;Ljava/io/InputStream;Z)I
    .locals 4

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p2, :cond_0

    invoke-static {p0, p1}, Ldef/btx;->a(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Bitmap;)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ldef/btx;->e(Ljavax/microedition/khronos/opengles/GL10;)I

    move-result p2

    const/16 v0, 0xde1

    invoke-interface {p0, v0, p2}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    const/16 v1, 0x2801

    const v2, 0x46180400    # 9729.0f

    invoke-interface {p0, v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v1, 0x2800

    invoke-interface {p0, v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v1, 0x2802

    const v2, 0x47012f00    # 33071.0f

    invoke-interface {p0, v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v1, 0x2803

    invoke-interface {p0, v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v1, 0x2300

    const/16 v2, 0x2200

    const/high16 v3, 0x46040000    # 8448.0f

    invoke-interface {p0, v1, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    const/4 p0, 0x0

    invoke-static {v0, p0, p1, p0}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    move p0, p2

    :goto_0
    return p0
.end method

.method public static a(Ljava/nio/ByteBuffer;[B)Ljava/nio/ByteBuffer;
    .locals 2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    array-length v1, p1

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    :cond_1
    :goto_0
    array-length p0, p1

    mul-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ldef/btx;->jx(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    :goto_1
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public static a(Ljava/nio/FloatBuffer;[F)Ljava/nio/FloatBuffer;
    .locals 2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->capacity()I

    move-result v0

    array-length v1, p1

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    :cond_1
    :goto_0
    array-length p0, p1

    mul-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ldef/btx;->jv(I)Ljava/nio/FloatBuffer;

    move-result-object p0

    :goto_1
    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public static a(Ljavax/microedition/khronos/opengles/GL10;FFFFFFFFI)V
    .locals 6

    sub-float v3, p5, p1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, p4

    move v5, p9

    invoke-static/range {v0 .. v5}, Ldef/btx;->a(Ljavax/microedition/khronos/opengles/GL10;FFFFI)V

    add-float v1, p5, p7

    add-float v0, p1, p3

    sub-float v3, v0, v1

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Ldef/btx;->a(Ljavax/microedition/khronos/opengles/GL10;FFFFI)V

    sub-float v4, p6, p2

    move v1, p5

    move v3, p7

    invoke-static/range {v0 .. v5}, Ldef/btx;->a(Ljavax/microedition/khronos/opengles/GL10;FFFFI)V

    add-float v2, p6, p8

    add-float v0, p2, p4

    sub-float v4, v0, v2

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Ldef/btx;->a(Ljavax/microedition/khronos/opengles/GL10;FFFFI)V

    return-void
.end method

.method public static a(Ljavax/microedition/khronos/opengles/GL10;FFFFI)V
    .locals 9

    const/4 v0, 0x0

    cmpl-float v1, p3, v0

    if-eqz v1, :cond_1

    cmpl-float v0, p4, v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    shr-int/lit8 v0, p5, 0x18

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p5, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p5, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 p5, p5, 0xff

    sget-object v3, Ldef/btx;->h:[F

    const/4 v4, 0x0

    aput p1, v3, v4

    sget-object v3, Ldef/btx;->h:[F

    const/4 v5, 0x1

    aput p2, v3, v5

    sget-object v3, Ldef/btx;->h:[F

    add-float/2addr p3, p1

    const/4 v6, 0x2

    aput p3, v3, v6

    sget-object v3, Ldef/btx;->h:[F

    const/4 v7, 0x3

    aput p2, v3, v7

    sget-object v3, Ldef/btx;->h:[F

    const/4 v8, 0x4

    aput p1, v3, v8

    sget-object p1, Ldef/btx;->h:[F

    add-float/2addr p2, p4

    const/4 p4, 0x5

    aput p2, p1, p4

    sget-object p1, Ldef/btx;->h:[F

    const/4 v3, 0x6

    aput p3, p1, v3

    sget-object p1, Ldef/btx;->h:[F

    const/4 p3, 0x7

    aput p2, p1, p3

    sget-object p1, Ldef/btx;->i:[B

    int-to-byte p2, v1

    aput-byte p2, p1, v4

    sget-object p1, Ldef/btx;->i:[B

    aput-byte p2, p1, v8

    sget-object p1, Ldef/btx;->i:[B

    const/16 v1, 0x8

    aput-byte p2, p1, v1

    sget-object p1, Ldef/btx;->i:[B

    const/16 v1, 0xc

    aput-byte p2, p1, v1

    sget-object p1, Ldef/btx;->i:[B

    int-to-byte p2, v2

    aput-byte p2, p1, v5

    sget-object p1, Ldef/btx;->i:[B

    aput-byte p2, p1, p4

    sget-object p1, Ldef/btx;->i:[B

    const/16 v1, 0x9

    aput-byte p2, p1, v1

    sget-object p1, Ldef/btx;->i:[B

    const/16 v1, 0xd

    aput-byte p2, p1, v1

    sget-object p1, Ldef/btx;->i:[B

    int-to-byte p2, p5

    aput-byte p2, p1, v6

    sget-object p1, Ldef/btx;->i:[B

    aput-byte p2, p1, v3

    sget-object p1, Ldef/btx;->i:[B

    const/16 p5, 0xa

    aput-byte p2, p1, p5

    sget-object p1, Ldef/btx;->i:[B

    const/16 p5, 0xe

    aput-byte p2, p1, p5

    sget-object p1, Ldef/btx;->i:[B

    int-to-byte p2, v0

    aput-byte p2, p1, v7

    sget-object p1, Ldef/btx;->i:[B

    aput-byte p2, p1, p3

    sget-object p1, Ldef/btx;->i:[B

    const/16 p3, 0xb

    aput-byte p2, p1, p3

    sget-object p1, Ldef/btx;->i:[B

    const/16 p3, 0xf

    aput-byte p2, p1, p3

    sget-object p1, Ldef/btx;->dMl:Ljava/nio/FloatBuffer;

    sget-object p2, Ldef/btx;->h:[F

    invoke-static {p1, p2}, Ldef/btx;->a(Ljava/nio/FloatBuffer;[F)Ljava/nio/FloatBuffer;

    move-result-object p1

    sput-object p1, Ldef/btx;->dMl:Ljava/nio/FloatBuffer;

    sget-object p1, Ldef/btx;->g:Ljava/nio/ByteBuffer;

    sget-object p2, Ldef/btx;->i:[B

    invoke-static {p1, p2}, Ldef/btx;->a(Ljava/nio/ByteBuffer;[B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sput-object p1, Ldef/btx;->g:Ljava/nio/ByteBuffer;

    const/16 p1, 0xde1

    invoke-interface {p0, p1}, Ljavax/microedition/khronos/opengles/GL10;->glDisable(I)V

    const p1, 0x8074

    invoke-interface {p0, p1}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    const p2, 0x8076

    invoke-interface {p0, p2}, Ljavax/microedition/khronos/opengles/GL10;->glEnableClientState(I)V

    const/16 p3, 0x1406

    sget-object p5, Ldef/btx;->dMl:Ljava/nio/FloatBuffer;

    invoke-interface {p0, v6, p3, v4, p5}, Ljavax/microedition/khronos/opengles/GL10;->glVertexPointer(IIILjava/nio/Buffer;)V

    const/16 p3, 0x1401

    sget-object p5, Ldef/btx;->g:Ljava/nio/ByteBuffer;

    invoke-interface {p0, v8, p3, v4, p5}, Ljavax/microedition/khronos/opengles/GL10;->glColorPointer(IIILjava/nio/Buffer;)V

    invoke-interface {p0, p4, v4, v8}, Ljavax/microedition/khronos/opengles/GL10;->glDrawArrays(III)V

    invoke-interface {p0, p2}, Ljavax/microedition/khronos/opengles/GL10;->glDisableClientState(I)V

    invoke-interface {p0, p1}, Ljavax/microedition/khronos/opengles/GL10;->glDisableClientState(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static a(Ljavax/microedition/khronos/opengles/GL10;IFFFF)V
    .locals 10

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/high16 v9, 0x3f800000    # 1.0f

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-static/range {v0 .. v9}, Ldef/btx;->a(Ljavax/microedition/khronos/opengles/GL10;IFFFFFFFF)V

    return-void
.end method

.method public static a(Ljavax/microedition/khronos/opengles/GL10;IFFFFFFFF)V
    .locals 14

    move-object v0, p0

    const/16 v5, 0x8

    new-array v6, v5, [F

    const/4 v7, 0x0

    aput p6, v6, v7

    const/4 v8, 0x1

    aput p7, v6, v8

    add-float v9, p6, p8

    const/4 v10, 0x2

    aput v9, v6, v10

    const/4 v11, 0x3

    aput p7, v6, v11

    const/4 v12, 0x4

    aput v9, v6, v12

    add-float v4, p7, p9

    const/4 v9, 0x5

    aput v4, v6, v9

    const/4 v13, 0x6

    aput p6, v6, v13

    const/4 v3, 0x7

    aput v4, v6, v3

    new-array v4, v5, [F

    aput p2, v4, v7

    aput p3, v4, v8

    add-float v5, p2, p4

    aput v5, v4, v10

    aput p3, v4, v11

    aput v5, v4, v12

    add-float v2, p3, p5

    aput v2, v4, v9

    aput p2, v4, v13

    aput v2, v4, v3

    new-array v1, v13, [S

    aput-short v8, v1, v8

    aput-short v10, v1, v10

    aput-short v10, v1, v12

    aput-short v11, v1, v9

    sget-object v2, Ldef/btx;->dMi:Ljava/nio/FloatBuffer;

    invoke-static {v2, v6}, Ldef/btx;->a(Ljava/nio/FloatBuffer;[F)Ljava/nio/FloatBuffer;

    move-result-object v2

    sput-object v2, Ldef/btx;->dMi:Ljava/nio/FloatBuffer;

    sget-object v2, Ldef/btx;->dMj:Ljava/nio/FloatBuffer;

    invoke-static {v2, v4}, Ldef/btx;->a(Ljava/nio/FloatBuffer;[F)Ljava/nio/FloatBuffer;

    move-result-object v2

    sput-object v2, Ldef/btx;->dMj:Ljava/nio/FloatBuffer;

    sget-object v2, Ldef/btx;->dMk:Ljava/nio/ShortBuffer;

    invoke-static {v2, v1}, Ldef/btx;->b(Ljava/nio/ShortBuffer;[S)Ljava/nio/ShortBuffer;

    move-result-object v1

    sput-object v1, Ldef/btx;->dMk:Ljava/nio/ShortBuffer;

    sget-object v1, Ldef/btx;->dMi:Ljava/nio/FloatBuffer;

    const/16 v2, 0x1406

    invoke-interface {p0, v10, v2, v7, v1}, Ljavax/microedition/khronos/opengles/GL10;->glTexCoordPointer(IIILjava/nio/Buffer;)V

    sget-object v1, Ldef/btx;->dMj:Ljava/nio/FloatBuffer;

    invoke-interface {p0, v10, v2, v7, v1}, Ljavax/microedition/khronos/opengles/GL10;->glVertexPointer(IIILjava/nio/Buffer;)V

    const/16 v1, 0xde1

    move v2, p1

    invoke-interface {p0, v1, p1}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    sget-object v1, Ldef/btx;->dMk:Ljava/nio/ShortBuffer;

    const/16 v2, 0x1403

    invoke-interface {p0, v12, v13, v2, v1}, Ljavax/microedition/khronos/opengles/GL10;->glDrawElements(IIILjava/nio/Buffer;)V

    return-void
.end method

.method private static b(Ljava/nio/ShortBuffer;[S)Ljava/nio/ShortBuffer;
    .locals 2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->capacity()I

    move-result v0

    array-length v1, p1

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->clear()Ljava/nio/Buffer;

    goto :goto_1

    :cond_1
    :goto_0
    array-length p0, p1

    mul-int/lit8 p0, p0, 0x2

    invoke-static {p0}, Ldef/btx;->jw(I)Ljava/nio/ShortBuffer;

    move-result-object p0

    :goto_1
    invoke-virtual {p0}, Ljava/nio/ShortBuffer;->clear()Ljava/nio/Buffer;

    invoke-virtual {p0, p1}, Ljava/nio/ShortBuffer;->put([S)Ljava/nio/ShortBuffer;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/nio/ShortBuffer;->position(I)Ljava/nio/Buffer;

    return-object p0
.end method

.method public static e(Ljavax/microedition/khronos/opengles/GL10;)I
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x3e7

    if-lt v1, v3, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x1

    new-array v4, v2, [I

    invoke-interface {p0, v2, v4, v0}, Ljavax/microedition/khronos/opengles/GL10;->glGenTextures(I[II)V

    aget v5, v4, v0

    if-gez v5, :cond_1

    invoke-interface {p0, v2, v4, v0}, Ljavax/microedition/khronos/opengles/GL10;->glDeleteTextures(I[II)V

    add-int/lit8 v1, v1, 0x1

    move v2, v5

    goto :goto_0

    :cond_1
    move v2, v5

    :goto_1
    if-ne v1, v3, :cond_2

    const-string p0, "gen texture loops over 999times @UtOpenGL"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p0, v1}, Ldef/bvi;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    move v0, v2

    :goto_2
    return v0
.end method

.method public static jv(I)Ljava/nio/FloatBuffer;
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

.method public static jw(I)Ljava/nio/ShortBuffer;
    .locals 1

    mul-int/lit8 p0, p0, 0x4

    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object p0

    return-object p0
.end method

.method public static jx(I)Ljava/nio/ByteBuffer;
    .locals 1

    mul-int/lit8 p0, p0, 0x4

    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-object p0
.end method
