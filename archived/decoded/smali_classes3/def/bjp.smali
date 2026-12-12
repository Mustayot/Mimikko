.class public Ldef/bjp;
.super Ljava/lang/Object;
.source "BlurUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BlurUtils"

.field private static cYF:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static N(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-static {p0, v0, p1}, Ldef/bjp;->c(Landroid/content/Context;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;IIII)Landroid/graphics/Bitmap;
    .locals 2

    .line 312
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    const/high16 v0, 0x3e800000    # 0.25f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3e000000    # 0.125f

    .line 316
    :goto_0
    invoke-static {p0, p1, p2, p3}, Ldef/bjp;->d(Landroid/content/Context;III)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 317
    invoke-static {p0, p3, p4, v0}, Ldef/bhx;->a(Landroid/content/Context;Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 p3, 0x1

    .line 318
    invoke-static {p0, p1, p2, p3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/content/Context;IIF)Landroid/graphics/Bitmap;
    .locals 6

    if-eqz p1, :cond_9

    if-eqz p2, :cond_8

    .line 107
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    if-eqz p3, :cond_6

    if-nez p4, :cond_1

    goto/16 :goto_1

    .line 117
    :cond_1
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v2, 0x1

    .line 118
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 120
    invoke-static {p2}, Ldef/bhw;->gv(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 122
    invoke-static {v3}, Ldef/bhw;->E(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_5

    .line 123
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    .line 132
    :cond_2
    sput-boolean v2, Ldef/bjp;->cYF:Z

    .line 137
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    int-to-float p2, p2

    int-to-float p4, p4

    div-float/2addr p2, p4

    .line 138
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    int-to-float p4, p4

    int-to-float v5, p3

    div-float/2addr p4, v5

    cmpl-float v5, p2, p4

    if-lez v5, :cond_3

    move p2, p4

    .line 141
    :cond_3
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    int-to-float p4, p4

    div-float/2addr p4, p2

    float-to-int p4, p4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, p2

    float-to-int p2, v5

    invoke-static {v3, p4, p2, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 144
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    sub-int/2addr p4, p3

    int-to-float p3, p4

    mul-float p5, p5, p3

    const/high16 p3, 0x3f000000    # 0.5f

    add-float/2addr p5, p3

    float-to-int p3, p5

    .line 145
    sget p4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p5, 0x1a

    if-lt p4, p5, :cond_4

    .line 146
    sget-object p4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1, p4}, Landroid/graphics/Bitmap;->setConfig(Landroid/graphics/Bitmap$Config;)V

    .line 148
    :cond_4
    invoke-virtual {p0, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 149
    invoke-virtual {p0, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 150
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    neg-int p3, p3

    int-to-float p3, p3

    const/4 p4, 0x0

    .line 151
    invoke-virtual {p0, p3, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 152
    invoke-virtual {p0, p2, p4, p4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 153
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 154
    invoke-virtual {p0, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 156
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    return-object p1

    .line 124
    :cond_5
    :goto_0
    invoke-virtual {p0, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 125
    invoke-virtual {p0, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    const/16 p3, 0xcc

    .line 126
    invoke-virtual {p0, p3, v4, v4, v4}, Landroid/graphics/Canvas;->drawARGB(IIII)V

    .line 127
    invoke-virtual {p0, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 128
    invoke-static {p2}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/WallpaperManager;->forgetLoadedWallpaper()V

    .line 129
    sput-boolean v4, Ldef/bjp;->cYF:Z

    return-object p1

    :cond_6
    :goto_1
    const-string p0, "BlurUtils"

    const-string p1, "can\'t create bitmap when width / height = 0 "

    .line 113
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_7
    :goto_2
    const-string p0, "BlurUtils"

    const-string p1, "outBitmap width or height can\'t be zero "

    .line 108
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 104
    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "context can\'t be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 100
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "host bitmap can\'t be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/app/Activity;IIF)Landroid/graphics/Bitmap;
    .locals 9

    const/16 v8, 0xa

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    move/from16 v7, p7

    .line 230
    invoke-static/range {v0 .. v8}, Ldef/bjp;->a(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/app/Activity;IIFI)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static a(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/app/Activity;IIFI)Landroid/graphics/Bitmap;
    .locals 6

    move-object v0, p0

    move-object v1, p3

    move-object v2, p4

    move v3, p5

    move v4, p6

    move v5, p7

    .line 253
    invoke-static/range {v0 .. v5}, Ldef/bjp;->a(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/content/Context;IIF)Landroid/graphics/Bitmap;

    .line 264
    sget-boolean p5, Ldef/bjp;->cYF:Z

    if-eqz p5, :cond_0

    .line 265
    invoke-static {p0, p2, p4}, Ldef/bjp;->a(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/app/Activity;)V

    .line 268
    invoke-virtual {p0, p3}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    const/4 p5, 0x0

    .line 269
    invoke-virtual {p0, p2, p5, p5, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    const/4 p1, 0x0

    .line 270
    invoke-virtual {p0, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    const/high16 p0, 0x3f800000    # 1.0f

    .line 271
    invoke-static {p4, p3, p8, p0}, Ldef/bhx;->a(Landroid/content/Context;Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p3
.end method

.method public static a(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/app/Activity;)V
    .locals 4

    if-eqz p1, :cond_3

    if-eqz p0, :cond_3

    if-eqz p2, :cond_2

    .line 175
    invoke-virtual {p2}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 180
    :cond_0
    invoke-virtual {p2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    .line 183
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v0

    .line 184
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 182
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 186
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 188
    :try_start_0
    invoke-virtual {p2, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 190
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 192
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v0, p2, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 193
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    const/4 v0, 0x0

    .line 194
    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 197
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    .line 198
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1, v1}, Landroid/graphics/Bitmap;->setConfig(Landroid/graphics/Bitmap$Config;)V

    .line 200
    :cond_1
    invoke-virtual {p0, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x0

    .line 201
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p1, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    const/4 p1, 0x0

    .line 202
    invoke-virtual {p0, p2, p1, p1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 203
    invoke-virtual {p0, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 204
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    return-void

    :cond_2
    :goto_1
    const-string p0, "BlurUtils"

    const-string p1, "Activity not find / is destoryed"

    .line 176
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 172
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "host bitmap / canvas can\'t be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static avq()F
    .locals 2

    .line 289
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-ge v0, v1, :cond_0

    const/high16 v0, 0x3e800000    # 0.25f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3e000000    # 0.125f

    :goto_0
    return v0
.end method

.method public static c(Landroid/content/Context;II)Landroid/graphics/Bitmap;
    .locals 2

    if-eqz p0, :cond_0

    .line 54
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v0

    .line 55
    invoke-static {p0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v1

    .line 56
    invoke-static {p0, v0, v1, p1, p2}, Ldef/bjp;->a(Landroid/content/Context;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 51
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "context can\'t be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static d(Landroid/content/Context;III)Landroid/graphics/Bitmap;
    .locals 7

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 76
    :cond_0
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 77
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1}, Landroid/graphics/Canvas;-><init>()V

    int-to-float v6, p3

    move-object v2, v0

    move-object v3, p0

    move v4, p1

    move v5, p2

    .line 78
    invoke-static/range {v1 .. v6}, Ldef/bjp;->a(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/content/Context;IIF)Landroid/graphics/Bitmap;

    return-object v0

    :cond_1
    :goto_0
    const-string p0, "BlurUtils"

    const-string p1, "can\'t create bitmap when width / height = 0 "

    .line 73
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method
