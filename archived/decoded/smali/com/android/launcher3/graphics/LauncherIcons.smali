.class public Lcom/android/launcher3/graphics/LauncherIcons;
.super Ljava/lang/Object;
.source "LauncherIcons.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/graphics/LauncherIcons$FixedSizeBitmapDrawable;
    }
.end annotation


# static fields
.field private static final sCanvas:Landroid/graphics/Canvas;

.field private static final sOldBounds:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 58
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lcom/android/launcher3/graphics/LauncherIcons;->sOldBounds:Landroid/graphics/Rect;

    .line 59
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    sput-object v0, Lcom/android/launcher3/graphics/LauncherIcons;->sCanvas:Landroid/graphics/Canvas;

    .line 62
    sget-object v0, Lcom/android/launcher3/graphics/LauncherIcons;->sCanvas:Landroid/graphics/Canvas;

    new-instance v1, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v2, 0x4

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addShadowToIcon(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 0

    .line 193
    invoke-static {p1}, Lcom/android/launcher3/graphics/ShadowGenerator;->getInstance(Landroid/content/Context;)Lcom/android/launcher3/graphics/ShadowGenerator;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/launcher3/graphics/ShadowGenerator;->recreateIcon(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static badgeIconForUser(Landroid/graphics/Bitmap;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 1

    if-eqz p1, :cond_1

    .line 141
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 142
    new-instance v0, Lcom/android/launcher3/graphics/LauncherIcons$FixedSizeBitmapDrawable;

    invoke-direct {v0, p0}, Lcom/android/launcher3/graphics/LauncherIcons$FixedSizeBitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    .line 143
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->getUserBadgedIcon(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 145
    instance-of p1, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz p1, :cond_0

    .line 146
    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 148
    :cond_0
    invoke-static {p0, p2}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_1
    return-object p0
.end method

.method public static badgeWithBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 1

    .line 200
    new-instance v0, Lcom/android/launcher3/n;

    invoke-direct {v0, p1}, Lcom/android/launcher3/n;-><init>(Landroid/graphics/Bitmap;)V

    invoke-static {p0, v0, p2}, Lcom/android/launcher3/graphics/LauncherIcons;->badgeWithDrawable(Landroid/graphics/Bitmap;Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static badgeWithDrawable(Landroid/graphics/Bitmap;Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 2

    .line 204
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcom/android/launcher3/ba$g;->profile_badge_size:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    .line 205
    sget-object v0, Lcom/android/launcher3/graphics/LauncherIcons;->sCanvas:Landroid/graphics/Canvas;

    monitor-enter v0

    .line 206
    :try_start_0
    sget-object v1, Lcom/android/launcher3/graphics/LauncherIcons;->sCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, p0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 207
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int p2, v1, p2

    .line 208
    invoke-virtual {p1, p2, p2, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 209
    sget-object p2, Lcom/android/launcher3/graphics/LauncherIcons;->sCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 210
    sget-object p1, Lcom/android/launcher3/graphics/LauncherIcons;->sCanvas:Landroid/graphics/Canvas;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 211
    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static createBadgedIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 1

    const/high16 p3, 0x3f800000    # 1.0f

    .line 129
    invoke-static {p0, p2, p3}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/content/Context;F)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 130
    sget-boolean v0, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz v0, :cond_0

    instance-of p0, p0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz p0, :cond_0

    .line 132
    invoke-static {p2}, Lcom/android/launcher3/graphics/ShadowGenerator;->getInstance(Landroid/content/Context;)Lcom/android/launcher3/graphics/ShadowGenerator;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/android/launcher3/graphics/ShadowGenerator;->recreateIcon(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 134
    :cond_0
    invoke-static {p3, p1, p2}, Lcom/android/launcher3/graphics/LauncherIcons;->badgeIconForUser(Landroid/graphics/Bitmap;Landroid/os/UserHandle;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static createIconBitmap(Landroid/content/Intent$ShortcutIconResource;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 3

    .line 71
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    .line 74
    :try_start_0
    iget-object v2, p0, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 76
    iget-object p0, p0, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    invoke-virtual {v0, p0, v1, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 78
    invoke-static {p1}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v2

    iget v2, v2, Lcom/android/launcher3/y;->yR:I

    .line 77
    invoke-virtual {v0, p0, v2}, Landroid/content/res/Resources;->getDrawableForDensity(II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 79
    invoke-static {p1}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v0

    .line 80
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/launcher3/t;->c(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 79
    invoke-static {p0, p1}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_0
    return-object v1
.end method

.method public static createIconBitmap(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 2

    .line 92
    invoke-static {p1}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v0

    iget v0, v0, Lcom/android/launcher3/y;->yQ:I

    .line 93
    invoke-static {p1}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/android/launcher3/t;->d(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 94
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ne v0, v1, :cond_0

    return-object p0

    .line 97
    :cond_0
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-static {v0, p1}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static createIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 2

    .line 220
    sget-boolean v0, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz v0, :cond_0

    instance-of v0, p0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz v0, :cond_0

    .line 222
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {v0}, Lcom/android/launcher3/graphics/ShadowGenerator;->getScaleForBounds(Landroid/graphics/RectF;)F

    move-result v0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 224
    :goto_0
    invoke-static {p0, p1, v0}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/content/Context;F)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 225
    sget-boolean v1, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz v1, :cond_1

    instance-of p0, p0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz p0, :cond_1

    .line 227
    invoke-static {p1}, Lcom/android/launcher3/graphics/ShadowGenerator;->getInstance(Landroid/content/Context;)Lcom/android/launcher3/graphics/ShadowGenerator;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/launcher3/graphics/ShadowGenerator;->recreateIcon(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public static createIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/content/Context;F)Landroid/graphics/Bitmap;
    .locals 9

    .line 236
    sget-object v0, Lcom/android/launcher3/graphics/LauncherIcons;->sCanvas:Landroid/graphics/Canvas;

    monitor-enter v0

    .line 237
    :try_start_0
    invoke-static {p1}, Lcom/android/launcher3/ad;->U(Landroid/content/Context;)Lcom/android/launcher3/y;

    move-result-object v1

    iget v1, v1, Lcom/android/launcher3/y;->yQ:I

    .line 241
    instance-of v2, p0, Landroid/graphics/drawable/PaintDrawable;

    if-eqz v2, :cond_0

    .line 242
    move-object p1, p0

    check-cast p1, Landroid/graphics/drawable/PaintDrawable;

    .line 243
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/PaintDrawable;->setIntrinsicWidth(I)V

    .line 244
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/PaintDrawable;->setIntrinsicHeight(I)V

    goto :goto_0

    .line 245
    :cond_0
    instance-of v2, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v2, :cond_1

    .line 247
    move-object v2, p0

    check-cast v2, Landroid/graphics/drawable/BitmapDrawable;

    .line 248
    invoke-virtual {v2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 249
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getDensity()I

    move-result v3

    if-nez v3, :cond_1

    .line 250
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/BitmapDrawable;->setTargetDensity(Landroid/util/DisplayMetrics;)V

    .line 254
    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    .line 255
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    if-lez p1, :cond_3

    if-lez v2, :cond_3

    int-to-float v3, p1

    int-to-float v4, v2

    div-float/2addr v3, v4

    if-le p1, v2, :cond_2

    int-to-float p1, v1

    div-float/2addr p1, v3

    float-to-int p1, p1

    move v2, p1

    move p1, v1

    goto :goto_1

    :cond_2
    if-le v2, p1, :cond_3

    int-to-float p1, v1

    mul-float p1, p1, v3

    float-to-int p1, p1

    move v2, v1

    goto :goto_1

    :cond_3
    move p1, v1

    move v2, p1

    .line 269
    :goto_1
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 271
    sget-object v4, Lcom/android/launcher3/graphics/LauncherIcons;->sCanvas:Landroid/graphics/Canvas;

    .line 272
    invoke-virtual {v4, v3}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    sub-int v5, v1, p1

    .line 274
    div-int/lit8 v5, v5, 0x2

    sub-int v6, v1, v2

    .line 275
    div-int/lit8 v6, v6, 0x2

    .line 277
    sget-object v7, Lcom/android/launcher3/graphics/LauncherIcons;->sOldBounds:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 278
    sget-boolean v7, Lcom/android/launcher3/bf;->Jq:Z

    if-eqz v7, :cond_4

    instance-of v7, p0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-eqz v7, :cond_4

    const v7, 0x3c2aaaab

    int-to-float v8, v1

    mul-float v8, v8, v7

    float-to-int v7, v8

    .line 280
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 279
    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 281
    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 282
    invoke-virtual {p0, v5, v5, p1, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_2

    :cond_4
    add-int/2addr p1, v5

    add-int/2addr v2, v6

    .line 284
    invoke-virtual {p0, v5, v6, p1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 287
    :goto_2
    invoke-virtual {v4}, Landroid/graphics/Canvas;->save()I

    .line 288
    div-int/lit8 p1, v1, 0x2

    int-to-float p1, p1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {v4, p2, p2, p1, v1}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 289
    invoke-virtual {p0, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 290
    invoke-virtual {v4}, Landroid/graphics/Canvas;->restore()V

    .line 291
    sget-object p1, Lcom/android/launcher3/graphics/LauncherIcons;->sOldBounds:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    const/4 p0, 0x0

    .line 292
    invoke-virtual {v4, p0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 294
    monitor-exit v0

    return-object v3

    :catchall_0
    move-exception p0

    .line 295
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static createScaledBitmapWithoutShadow(Landroid/graphics/drawable/Drawable;Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 1

    .line 160
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    .line 184
    invoke-static {p2}, Lcom/android/launcher3/graphics/ShadowGenerator;->getScaleForBounds(Landroid/graphics/RectF;)F

    move-result p2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 185
    invoke-static {p0, p1, p2}, Lcom/android/launcher3/graphics/LauncherIcons;->createIconBitmap(Landroid/graphics/drawable/Drawable;Landroid/content/Context;F)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x1

    .line 325
    invoke-static {p0, p1, v0}, Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 1

    .line 335
    new-instance v0, Lcom/android/launcher3/graphics/LauncherIcons$1;

    invoke-direct {v0, p2}, Lcom/android/launcher3/graphics/LauncherIcons$1;-><init>(Landroid/graphics/Bitmap;)V

    const/4 p2, 0x1

    .line 343
    invoke-static {p0, p1, p2, v0}, Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;ZLcom/android/launcher3/util/w;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;Z)Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    .line 330
    invoke-static {p0, p1, p2, v0}, Lcom/android/launcher3/graphics/LauncherIcons;->createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;ZLcom/android/launcher3/util/w;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static createShortcutIcon(Lcom/android/launcher3/shortcuts/e;Landroid/content/Context;ZLcom/android/launcher3/util/w;)Landroid/graphics/Bitmap;
    .locals 3
    .param p3    # Lcom/android/launcher3/util/w;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/shortcuts/e;",
            "Landroid/content/Context;",
            "Z",
            "Lcom/android/launcher3/util/w<",
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Landroid/graphics/Bitmap;"
        }
    .end annotation

    .line 348
    invoke-static {p1}, Lcom/android/launcher3/ad;->T(Landroid/content/Context;)Lcom/android/launcher3/ad;

    move-result-object v0

    .line 349
    invoke-static {p1}, Lcom/android/launcher3/shortcuts/a;->aM(Landroid/content/Context;)Lcom/android/launcher3/shortcuts/a;

    move-result-object v1

    .line 351
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kA()Lcom/android/launcher3/y;

    move-result-object v2

    iget v2, v2, Lcom/android/launcher3/y;->yR:I

    .line 350
    invoke-virtual {v1, p0, v2}, Lcom/android/launcher3/shortcuts/a;->a(Lcom/android/launcher3/shortcuts/e;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 352
    invoke-virtual {v0}, Lcom/android/launcher3/ad;->kw()Lcom/android/launcher3/t;

    move-result-object v0

    if-eqz v1, :cond_0

    .line 356
    invoke-virtual {v0, v1}, Lcom/android/launcher3/t;->c(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    const/4 v1, 0x0

    .line 357
    invoke-static {p3, p1, v1}, Lcom/android/launcher3/graphics/LauncherIcons;->createScaledBitmapWithoutShadow(Landroid/graphics/drawable/Drawable;Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p3

    goto :goto_1

    :cond_0
    if-eqz p3, :cond_1

    .line 361
    invoke-virtual {p3}, Lcom/android/launcher3/util/w;->get()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_1
    const/4 p3, 0x0

    :goto_0
    if-nez p3, :cond_2

    .line 364
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object p3

    invoke-virtual {v0, p3}, Lcom/android/launcher3/t;->b(Landroid/os/UserHandle;)Landroid/graphics/Bitmap;

    move-result-object p3

    :cond_2
    :goto_1
    if-nez p2, :cond_3

    return-object p3

    .line 371
    :cond_3
    invoke-static {p3, p1}, Lcom/android/launcher3/graphics/LauncherIcons;->addShadowToIcon(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 372
    invoke-static {p0, v0}, Lcom/android/launcher3/graphics/LauncherIcons;->getShortcutInfoBadge(Lcom/android/launcher3/shortcuts/e;Lcom/android/launcher3/t;)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-static {p2, p0, p1}, Lcom/android/launcher3/graphics/LauncherIcons;->badgeWithBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getShortcutInfoBadge(Lcom/android/launcher3/shortcuts/e;Lcom/android/launcher3/t;)Landroid/graphics/Bitmap;
    .locals 4

    .line 377
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/e;->getActivity()Landroid/content/ComponentName;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 380
    new-instance v2, Lcom/android/launcher3/e;

    invoke-direct {v2}, Lcom/android/launcher3/e;-><init>()V

    .line 381
    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/e;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p0

    iput-object p0, v2, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    .line 382
    iput-object v0, v2, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    .line 383
    new-instance p0, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {p0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.LAUNCHER"

    .line 384
    invoke-virtual {p0, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    .line 385
    invoke-virtual {p0, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    iput-object p0, v2, Lcom/android/launcher3/e;->intent:Landroid/content/Intent;

    .line 386
    invoke-virtual {p1, v2, v1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Z)V

    .line 387
    iget-object p0, v2, Lcom/android/launcher3/e;->zi:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 389
    :cond_0
    new-instance v0, Lcom/android/launcher3/model/l;

    invoke-virtual {p0}, Lcom/android/launcher3/shortcuts/e;->getPackage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/launcher3/model/l;-><init>(Ljava/lang/String;)V

    .line 390
    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/model/l;Z)V

    .line 391
    iget-object p0, v0, Lcom/android/launcher3/model/l;->zi:Landroid/graphics/Bitmap;

    :goto_0
    return-object p0
.end method

.method static wrapToAdaptiveIconDrawable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;F)Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation build Landroid/support/annotation/RequiresApi;
        api = 0x1a
    .end annotation

    .line 305
    sget-boolean v0, Lcom/android/launcher3/bf;->Jq:Z

    if-nez v0, :cond_0

    return-object p1

    .line 310
    :cond_0
    :try_start_0
    instance-of v0, p1, Landroid/graphics/drawable/AdaptiveIconDrawable;

    if-nez v0, :cond_1

    .line 311
    sget v0, Lcom/android/launcher3/ba$h;->adaptive_icon_drawable_wrapper:I

    .line 312
    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/AdaptiveIconDrawable;

    .line 313
    invoke-virtual {p0}, Landroid/graphics/drawable/AdaptiveIconDrawable;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/graphics/FixedScaleDrawable;

    .line 314
    invoke-virtual {v0, p1}, Lcom/android/launcher3/graphics/FixedScaleDrawable;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 315
    invoke-virtual {v0, p2}, Lcom/android/launcher3/graphics/FixedScaleDrawable;->setScale(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :cond_1
    return-object p1

    :catch_0
    return-object p1
.end method
