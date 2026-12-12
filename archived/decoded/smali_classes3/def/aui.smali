.class public Ldef/aui;
.super Ljava/lang/Object;
.source "LoadUtil.java"


# static fields
.field static final bPR:I = 0x3e7


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Bitmap;)I
    .locals 1

    const/4 v0, 0x1

    .line 86
    invoke-static {p0, p1, v0}, Ldef/aui;->a(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Bitmap;Z)I

    move-result p0

    return p0
.end method

.method public static a(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Bitmap;Z)I
    .locals 8

    .line 96
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 97
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 98
    invoke-static {p0}, Ldef/aui;->e(Ljavax/microedition/khronos/opengles/GL10;)I

    move-result v2

    const/16 v3, 0xde1

    .line 100
    invoke-interface {p0, v3, v2}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    const/4 v4, 0x1

    .line 104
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

    .line 106
    invoke-virtual {v5}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const v5, 0x46180400    # 9729.0f

    const/16 v6, 0x2801

    .line 109
    invoke-interface {p0, v3, v6, v5}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const v7, 0x461c0c00    # 9987.0f

    .line 110
    invoke-interface {p0, v3, v6, v7}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v6, 0x2800

    .line 112
    invoke-interface {p0, v3, v6, v5}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v5, 0x2802

    const v6, 0x47012f00    # 33071.0f

    .line 113
    invoke-interface {p0, v3, v5, v6}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v5, 0x2803

    .line 114
    invoke-interface {p0, v3, v5, v6}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v5, 0x2300

    const/16 v6, 0x2200

    const/high16 v7, 0x46040000    # 8448.0f

    .line 115
    invoke-interface {p0, v5, v6, v7}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    const/4 p0, 0x0

    move-object v6, p1

    const/4 v5, 0x0

    :goto_1
    if-lt v0, v4, :cond_5

    if-lt v1, v4, :cond_5

    .line 122
    invoke-static {v3, v5, v6, p0}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    if-eq v0, v4, :cond_3

    if-ne v1, v4, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 132
    div-int/lit8 v0, v0, 0x2

    .line 133
    div-int/lit8 v1, v1, 0x2

    .line 135
    invoke-static {v6, v1, v0, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v7

    if-nez p2, :cond_1

    if-eq v6, p1, :cond_2

    .line 139
    :cond_1
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2
    move-object v6, v7

    goto :goto_1

    :cond_3
    :goto_2
    if-nez p2, :cond_4

    if-eq v6, p1, :cond_5

    .line 126
    :cond_4
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_5
    return v2
.end method

.method public static a(Ljavax/microedition/khronos/opengles/GL10;Ljava/io/InputStream;Z)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    invoke-static {}, Ldef/auc;->Yt()Ldef/auc;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/auc;->D(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object p1

    .line 30
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p2, :cond_0

    .line 34
    invoke-static {p0, p1}, Ldef/aui;->a(Ljavax/microedition/khronos/opengles/GL10;Landroid/graphics/Bitmap;)I

    move-result p0

    goto :goto_0

    .line 36
    :cond_0
    invoke-static {p0}, Ldef/aui;->e(Ljavax/microedition/khronos/opengles/GL10;)I

    move-result p2

    const/16 v0, 0xde1

    .line 37
    invoke-interface {p0, v0, p2}, Ljavax/microedition/khronos/opengles/GL10;->glBindTexture(II)V

    const/16 v1, 0x2801

    const v2, 0x46180400    # 9729.0f

    .line 39
    invoke-interface {p0, v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v1, 0x2800

    .line 40
    invoke-interface {p0, v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v1, 0x2802

    const v2, 0x47012f00    # 33071.0f

    .line 41
    invoke-interface {p0, v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v1, 0x2803

    .line 42
    invoke-interface {p0, v0, v1, v2}, Ljavax/microedition/khronos/opengles/GL10;->glTexParameterf(IIF)V

    const/16 v1, 0x2300

    const/16 v2, 0x2200

    const/high16 v3, 0x46040000    # 8448.0f

    .line 43
    invoke-interface {p0, v1, v2, v3}, Ljavax/microedition/khronos/opengles/GL10;->glTexEnvf(IIF)V

    const/4 p0, 0x0

    .line 45
    invoke-static {v0, p0, p1, p0}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    .line 46
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    move p0, p2

    :goto_0
    return p0
.end method

.method public static e(Ljavax/microedition/khronos/opengles/GL10;)I
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x3e7

    if-ge v1, v3, :cond_1

    const/4 v2, 0x1

    .line 67
    new-array v4, v2, [I

    aput v0, v4, v0

    .line 68
    invoke-interface {p0, v2, v4, v0}, Ljavax/microedition/khronos/opengles/GL10;->glGenTextures(I[II)V

    .line 69
    aget v5, v4, v0

    if-gez v5, :cond_0

    .line 72
    invoke-interface {p0, v2, v4, v0}, Ljavax/microedition/khronos/opengles/GL10;->glDeleteTextures(I[II)V

    add-int/lit8 v1, v1, 0x1

    move v2, v5

    goto :goto_0

    :cond_0
    move v2, v5

    :cond_1
    if-ne v1, v3, :cond_2

    const-string p0, "gen texture loops over 999times @UtOpenGL"

    .line 78
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p0, v1}, Ldef/bvi;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    move v0, v2

    :goto_1
    return v0
.end method
