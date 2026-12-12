.class public Lcom/android/launcher3/bh;
.super Ljava/lang/Object;
.source "WidgetPreviewLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/bh$c;,
        Lcom/android/launcher3/bh$b;,
        Lcom/android/launcher3/bh$a;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final TAG:Ljava/lang/String; = "WidgetPreviewLoader"


# instance fields
.field private final JJ:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation
.end field

.field final JK:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final JL:Lcom/android/launcher3/compat/b;

.field private final JM:Lcom/android/launcher3/bh$a;

.field private final mContext:Landroid/content/Context;

.field private final pk:Lcom/android/launcher3/t;

.field private final xl:Lcom/android/launcher3/ap;

.field private final xn:Lcom/android/launcher3/compat/s;

.field final xu:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/launcher3/t;)V
    .locals 1

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/bh;->JJ:Ljava/util/HashMap;

    .line 67
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 68
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/bh;->JK:Ljava/util/Set;

    .line 76
    new-instance v0, Lcom/android/launcher3/ap;

    invoke-direct {v0}, Lcom/android/launcher3/ap;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/bh;->xl:Lcom/android/launcher3/ap;

    .line 80
    iput-object p1, p0, Lcom/android/launcher3/bh;->mContext:Landroid/content/Context;

    .line 81
    iput-object p2, p0, Lcom/android/launcher3/bh;->pk:Lcom/android/launcher3/t;

    .line 82
    invoke-static {p1}, Lcom/android/launcher3/compat/b;->am(Landroid/content/Context;)Lcom/android/launcher3/compat/b;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/bh;->JL:Lcom/android/launcher3/compat/b;

    .line 83
    invoke-static {p1}, Lcom/android/launcher3/compat/s;->ap(Landroid/content/Context;)Lcom/android/launcher3/compat/s;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/bh;->xn:Lcom/android/launcher3/compat/s;

    .line 84
    new-instance p2, Lcom/android/launcher3/bh$a;

    invoke-direct {p2, p1}, Lcom/android/launcher3/bh$a;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/android/launcher3/bh;->JM:Lcom/android/launcher3/bh$a;

    .line 85
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Lcom/android/launcher3/LauncherModel;->lf()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/launcher3/bh;->xu:Landroid/os/Handler;

    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/bh;)Landroid/content/Context;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/launcher3/bh;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private a(Lcom/android/launcher3/BaseActivity;Lcom/android/launcher3/compat/q;IILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 5

    .line 454
    invoke-virtual {p1}, Lcom/android/launcher3/BaseActivity;->gT()Lcom/android/launcher3/k;

    move-result-object v0

    iget v0, v0, Lcom/android/launcher3/k;->vy:I

    .line 455
    invoke-virtual {p1}, Lcom/android/launcher3/BaseActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/android/launcher3/ba$g;->widget_preview_shortcut_padding:I

    .line 456
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    mul-int/lit8 v1, p1, 0x2

    add-int/2addr v1, v0

    if-lt p4, v1, :cond_4

    if-lt p3, v1, :cond_4

    .line 462
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3}, Landroid/graphics/Canvas;-><init>()V

    const/4 p4, 0x0

    if-eqz p5, :cond_3

    .line 463
    invoke-virtual {p5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-lt v2, v1, :cond_3

    invoke-virtual {p5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-ge v2, v1, :cond_0

    goto :goto_0

    .line 467
    :cond_0
    invoke-virtual {p5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-gt v2, v1, :cond_1

    invoke-virtual {p5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-le v2, v1, :cond_2

    .line 468
    :cond_1
    invoke-virtual {p5}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    invoke-virtual {p5, v1, v1, v2}, Landroid/graphics/Bitmap;->reconfigure(IILandroid/graphics/Bitmap$Config;)V

    .line 472
    :cond_2
    invoke-virtual {p3, p5}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 473
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p3, p4, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_1

    .line 464
    :cond_3
    :goto_0
    sget-object p5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, p5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p5

    .line 465
    invoke-virtual {p3, p5}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 475
    :goto_1
    invoke-direct {p0, p3, v1, v1}, Lcom/android/launcher3/bh;->a(Landroid/graphics/Canvas;II)Landroid/graphics/RectF;

    move-result-object v1

    .line 477
    iget-object v2, p0, Lcom/android/launcher3/bh;->pk:Lcom/android/launcher3/t;

    .line 478
    invoke-virtual {p2, v2}, Lcom/android/launcher3/compat/q;->c(Lcom/android/launcher3/t;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/launcher3/bh;->d(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iget-object v2, p0, Lcom/android/launcher3/bh;->mContext:Landroid/content/Context;

    .line 477
    invoke-static {p2, v2, p4}, Lcom/android/launcher3/graphics/LauncherIcons;->createScaledBitmapWithoutShadow(Landroid/graphics/drawable/Drawable;Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 479
    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-direct {v2, p4, p4, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    int-to-float p4, v0

    const/4 v0, 0x0

    .line 481
    invoke-virtual {v1, v0, v0, p4, p4}, Landroid/graphics/RectF;->set(FFFF)V

    int-to-float p1, p1

    .line 482
    invoke-virtual {v1, p1, p1}, Landroid/graphics/RectF;->offset(FF)V

    .line 483
    new-instance p1, Landroid/graphics/Paint;

    const/4 p4, 0x3

    invoke-direct {p1, p4}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {p3, p2, v2, v1, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 p1, 0x0

    .line 485
    invoke-virtual {p3, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    return-object p5

    .line 460
    :cond_4
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Max size is too small for preview"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(Lcom/android/launcher3/BaseActivity;Lcom/android/launcher3/model/p;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 7

    .line 296
    iget-object v0, p2, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    if-eqz v0, :cond_0

    .line 297
    iget-object v3, p2, Lcom/android/launcher3/model/p;->afg:Lcom/android/launcher3/LauncherAppWidgetProviderInfo;

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move v4, p4

    move-object v5, p3

    invoke-virtual/range {v1 .. v6}, Lcom/android/launcher3/bh;->a(Lcom/android/launcher3/BaseActivity;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;ILandroid/graphics/Bitmap;[I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 300
    :cond_0
    iget-object v2, p2, Lcom/android/launcher3/model/p;->afh:Lcom/android/launcher3/compat/q;

    move-object v0, p0

    move-object v1, p1

    move v3, p4

    move v4, p5

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/launcher3/bh;->a(Lcom/android/launcher3/BaseActivity;Lcom/android/launcher3/compat/q;IILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method static synthetic a(Lcom/android/launcher3/bh;Lcom/android/launcher3/BaseActivity;Lcom/android/launcher3/model/p;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 0

    .line 54
    invoke-direct/range {p0 .. p5}, Lcom/android/launcher3/bh;->a(Lcom/android/launcher3/BaseActivity;Lcom/android/launcher3/model/p;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private a(Landroid/graphics/Canvas;II)Landroid/graphics/RectF;
    .locals 5

    .line 438
    iget-object v0, p0, Lcom/android/launcher3/bh;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 440
    new-instance v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;

    const/4 v2, -0x1

    invoke-direct {v1, v2}, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;-><init>(I)V

    .line 441
    sget v2, Lcom/android/launcher3/ba$g;->widget_preview_shadow_blur:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    iput v2, v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->shadowBlur:F

    .line 442
    sget v2, Lcom/android/launcher3/ba$g;->widget_preview_corner_radius:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    iput v2, v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->radius:F

    .line 443
    sget v2, Lcom/android/launcher3/ba$g;->widget_preview_key_shadow_distance:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iput v0, v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->keyShadowDistance:F

    .line 445
    iget-object v0, v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->bounds:Landroid/graphics/RectF;

    iget v2, v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->shadowBlur:F

    iget v3, v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->shadowBlur:F

    int-to-float p2, p2

    iget v4, v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->shadowBlur:F

    sub-float/2addr p2, v4

    int-to-float p3, p3

    iget v4, v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->shadowBlur:F

    sub-float/2addr p3, v4

    iget v4, v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->keyShadowDistance:F

    sub-float/2addr p3, v4

    invoke-virtual {v0, v2, v3, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 448
    invoke-virtual {v1, p1}, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->drawShadow(Landroid/graphics/Canvas;)V

    .line 449
    iget-object p1, v1, Lcom/android/launcher3/graphics/ShadowGenerator$Builder;->bounds:Landroid/graphics/RectF;

    return-object p1
.end method

.method private a(Ljava/lang/String;Landroid/os/UserHandle;J)V
    .locals 3

    .line 164
    iget-object p2, p0, Lcom/android/launcher3/bh;->JJ:Ljava/util/HashMap;

    monitor-enter p2

    .line 165
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/bh;->JJ:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    iget-object p2, p0, Lcom/android/launcher3/bh;->JM:Lcom/android/launcher3/bh$a;

    const-string v0, "packageName = ? AND profileId = ?"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    .line 170
    invoke-static {p3, p4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p3

    aput-object p3, v1, p1

    .line 168
    invoke-virtual {p2, v0, v1}, Lcom/android/launcher3/bh$a;->a(Ljava/lang/String;[Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    .line 166
    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private d(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 491
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/bh;->xl:Lcom/android/launcher3/ap;

    new-instance v1, Lcom/android/launcher3/bh$1;

    invoke-direct {v1, p0, p1}, Lcom/android/launcher3/bh$1;-><init>(Lcom/android/launcher3/bh;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v1}, Lcom/android/launcher3/ap;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    .line 496
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 501
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p1

    .line 498
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 499
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public a(Lcom/android/launcher3/BaseActivity;Lcom/android/launcher3/LauncherAppWidgetProviderInfo;ILandroid/graphics/Bitmap;[I)Landroid/graphics/Bitmap;
    .locals 23

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    if-gez p3, :cond_0

    const v0, 0x7fffffff

    const v5, 0x7fffffff

    goto :goto_0

    :cond_0
    move/from16 v5, p3

    .line 322
    :goto_0
    iget v0, v2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->previewImage:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v0, :cond_2

    .line 324
    :try_start_0
    iget-object v0, v1, Lcom/android/launcher3/bh;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v0, v7}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->f(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v8, "WidgetPreviewLoader"

    .line 326
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Error loading widget preview for: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v0, v6

    :goto_1
    if-eqz v0, :cond_1

    .line 332
    invoke-direct {v1, v0}, Lcom/android/launcher3/bh;->d(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_2

    :cond_1
    const-string v8, "WidgetPreviewLoader"

    .line 334
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Can\'t load widget preview drawable 0x"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, v2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->previewImage:I

    .line 335
    invoke-static {v10}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " for provider: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 334
    invoke-static {v8, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_2
    move-object v0, v6

    :goto_2
    const/4 v8, 0x1

    if-eqz v0, :cond_3

    const/4 v9, 0x1

    goto :goto_3

    :cond_3
    const/4 v9, 0x0

    .line 340
    :goto_3
    iget v10, v2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanX:I

    .line 341
    iget v11, v2, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->spanY:I

    if-eqz v9, :cond_4

    .line 346
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v12

    if-lez v12, :cond_4

    .line 347
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v12

    if-lez v12, :cond_4

    .line 348
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v12

    .line 349
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v13

    goto :goto_4

    .line 351
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/BaseActivity;->gT()Lcom/android/launcher3/k;

    move-result-object v12

    .line 352
    iget v13, v12, Lcom/android/launcher3/k;->vC:I

    iget v12, v12, Lcom/android/launcher3/k;->vD:I

    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    mul-int v13, v12, v10

    mul-int v12, v12, v11

    move/from16 v22, v13

    move v13, v12

    move/from16 v12, v22

    :goto_4
    if-eqz p5, :cond_5

    .line 361
    aput v12, p5, v7

    :cond_5
    const/high16 v4, 0x3f800000    # 1.0f

    if-le v12, v5, :cond_6

    int-to-float v5, v5

    int-to-float v14, v12

    div-float/2addr v5, v14

    goto :goto_5

    :cond_6
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_5
    cmpl-float v4, v5, v4

    if-eqz v4, :cond_7

    int-to-float v4, v12

    mul-float v4, v4, v5

    float-to-int v4, v4

    .line 367
    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v12

    int-to-float v4, v13

    mul-float v4, v4, v5

    float-to-int v4, v4

    .line 368
    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 372
    :cond_7
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4}, Landroid/graphics/Canvas;-><init>()V

    if-nez v3, :cond_8

    .line 374
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v12, v13, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 375
    invoke-virtual {v4, v3}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_6

    .line 380
    :cond_8
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    if-le v14, v13, :cond_9

    .line 381
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v15

    invoke-virtual {v3, v14, v13, v15}, Landroid/graphics/Bitmap;->reconfigure(IILandroid/graphics/Bitmap$Config;)V

    .line 384
    :cond_9
    invoke-virtual {v4, v3}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 385
    sget-object v14, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v4, v7, v14}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 389
    :goto_6
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    sub-int/2addr v14, v12

    div-int/lit8 v14, v14, 0x2

    if-eqz v9, :cond_a

    add-int/2addr v12, v14

    .line 391
    invoke-virtual {v0, v14, v7, v12, v13}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 392
    invoke-virtual {v0, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto/16 :goto_9

    .line 394
    :cond_a
    invoke-direct {v1, v4, v12, v13}, Lcom/android/launcher3/bh;->a(Landroid/graphics/Canvas;II)Landroid/graphics/RectF;

    move-result-object v0

    .line 397
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v8}, Landroid/graphics/Paint;-><init>(I)V

    .line 398
    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 399
    iget-object v9, v1, Lcom/android/launcher3/bh;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    sget v14, Lcom/android/launcher3/ba$g;->widget_preview_cell_divider_width:I

    .line 400
    invoke-virtual {v9, v14}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v9

    .line 399
    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 401
    new-instance v9, Landroid/graphics/PorterDuffXfermode;

    sget-object v14, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v9, v14}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 403
    iget v9, v0, Landroid/graphics/RectF;->left:F

    .line 404
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v14

    int-to-float v15, v10

    div-float v20, v14, v15

    move v14, v9

    const/4 v9, 0x1

    :goto_7
    if-ge v9, v10, :cond_b

    add-float v21, v14, v20

    const/16 v16, 0x0

    int-to-float v15, v13

    move-object v14, v4

    move/from16 v18, v15

    move/from16 v15, v21

    move/from16 v17, v21

    move-object/from16 v19, v7

    .line 407
    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v9, v9, 0x1

    move/from16 v14, v21

    goto :goto_7

    .line 410
    :cond_b
    iget v9, v0, Landroid/graphics/RectF;->top:F

    .line 411
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v10

    int-to-float v14, v11

    div-float/2addr v10, v14

    :goto_8
    if-ge v8, v11, :cond_c

    add-float/2addr v9, v10

    const/4 v15, 0x0

    int-to-float v14, v12

    move/from16 v17, v14

    move-object v14, v4

    move/from16 v16, v9

    move/from16 v18, v9

    move-object/from16 v19, v7

    .line 414
    invoke-virtual/range {v14 .. v19}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    .line 419
    :cond_c
    :try_start_1
    iget-object v7, v1, Lcom/android/launcher3/bh;->pk:Lcom/android/launcher3/t;

    move-object/from16 v8, p1

    invoke-virtual {v2, v8, v7}, Lcom/android/launcher3/LauncherAppWidgetProviderInfo;->a(Landroid/content/Context;Lcom/android/launcher3/t;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_d

    .line 421
    invoke-virtual/range {p1 .. p1}, Lcom/android/launcher3/BaseActivity;->gT()Lcom/android/launcher3/k;

    move-result-object v7

    iget v7, v7, Lcom/android/launcher3/k;->vy:I

    int-to-float v7, v7

    mul-float v7, v7, v5

    .line 423
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 422
    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-int v0, v0

    .line 425
    invoke-direct {v1, v2}, Lcom/android/launcher3/bh;->d(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    sub-int/2addr v12, v0

    .line 426
    div-int/lit8 v12, v12, 0x2

    sub-int/2addr v13, v0

    .line 427
    div-int/lit8 v13, v13, 0x2

    add-int v5, v12, v0

    add-int/2addr v0, v13

    .line 428
    invoke-virtual {v2, v12, v13, v5, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 429
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_1
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 432
    :catch_1
    :cond_d
    invoke-virtual {v4, v6}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    :goto_9
    return-object v3
.end method

.method a(Lcom/android/launcher3/bh$c;Landroid/graphics/Bitmap;Lcom/android/launcher3/bh$b;)Landroid/graphics/Bitmap;
    .locals 9

    const/4 v0, 0x0

    .line 259
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/bh;->JM:Lcom/android/launcher3/bh$a;

    const-string v2, "preview_bitmap"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "componentName = ? AND profileId = ? AND size = ?"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    iget-object v5, p1, Lcom/android/launcher3/bh$c;->componentName:Landroid/content/ComponentName;

    .line 264
    invoke-virtual {v5}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const/4 v5, 0x1

    iget-object v7, p0, Lcom/android/launcher3/bh;->xn:Lcom/android/launcher3/compat/s;

    iget-object v8, p1, Lcom/android/launcher3/bh$c;->yl:Landroid/os/UserHandle;

    .line 265
    invoke-virtual {v7, v8}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v5

    const/4 v5, 0x2

    iget-object p1, p1, Lcom/android/launcher3/bh$c;->Kc:Ljava/lang/String;

    aput-object p1, v4, v5

    .line 259
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/launcher3/bh$a;->a([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 269
    :try_start_1
    invoke-virtual {p3}, Lcom/android/launcher3/bh$b;->isCancelled()Z

    move-result v1
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    .line 288
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_0
    return-object v0

    .line 272
    :cond_1
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 273
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v1

    .line 274
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 275
    iput-object p2, v2, Landroid/graphics/BitmapFactory$Options;->inBitmap:Landroid/graphics/Bitmap;
    :try_end_2
    .catch Landroid/database/SQLException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 277
    :try_start_3
    invoke-virtual {p3}, Lcom/android/launcher3/bh$b;->isCancelled()Z

    move-result p2

    if-nez p2, :cond_4

    .line 278
    array-length p2, v1

    invoke-static {v1, v6, p2, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz p1, :cond_2

    .line 288
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_2
    return-object p2

    :catch_0
    nop

    if-eqz p1, :cond_3

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_3
    return-object v0

    :cond_4
    if-eqz p1, :cond_5

    goto :goto_1

    :catch_1
    move-exception p2

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_2

    :catch_2
    move-exception p2

    move-object p1, v0

    :goto_0
    :try_start_4
    const-string p3, "WidgetPreviewLoader"

    const-string v1, "Error loading preview from DB"

    .line 285
    invoke-static {p3, v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz p1, :cond_5

    .line 288
    :goto_1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_5
    return-object v0

    :catchall_1
    move-exception p2

    move-object v0, p1

    :goto_2
    if-eqz v0, :cond_6

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 290
    :cond_6
    throw p2
.end method

.method public a(Lcom/android/launcher3/model/p;IILcom/android/launcher3/widget/WidgetCell;Z)Landroid/os/CancellationSignal;
    .locals 9

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 97
    new-instance v3, Lcom/android/launcher3/bh$c;

    iget-object v1, p1, Lcom/android/launcher3/model/p;->componentName:Landroid/content/ComponentName;

    iget-object v2, p1, Lcom/android/launcher3/model/p;->yl:Landroid/os/UserHandle;

    invoke-direct {v3, v1, v2, v0}, Lcom/android/launcher3/bh$c;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 99
    new-instance v0, Lcom/android/launcher3/bh$b;

    move-object v1, v0

    move-object v2, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    move v8, p5

    invoke-direct/range {v1 .. v8}, Lcom/android/launcher3/bh$b;-><init>(Lcom/android/launcher3/bh;Lcom/android/launcher3/bh$c;Lcom/android/launcher3/model/p;IILcom/android/launcher3/widget/WidgetCell;Z)V

    .line 101
    sget-object p1, Lcom/android/launcher3/bf;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/bh$b;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 103
    new-instance p1, Landroid/os/CancellationSignal;

    invoke-direct {p1}, Landroid/os/CancellationSignal;-><init>()V

    .line 104
    invoke-virtual {p1, v0}, Landroid/os/CancellationSignal;->setOnCancelListener(Landroid/os/CancellationSignal$OnCancelListener;)V

    return-object p1
.end method

.method a(Lcom/android/launcher3/bh$c;[JLandroid/graphics/Bitmap;)V
    .locals 4

    .line 144
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "componentName"

    .line 145
    iget-object v2, p1, Lcom/android/launcher3/bh$c;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "profileId"

    .line 146
    iget-object v2, p0, Lcom/android/launcher3/bh;->xn:Lcom/android/launcher3/compat/s;

    iget-object v3, p1, Lcom/android/launcher3/bh$c;->yl:Landroid/os/UserHandle;

    invoke-virtual {v2, v3}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v1, "size"

    .line 147
    iget-object v2, p1, Lcom/android/launcher3/bh$c;->Kc:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "packageName"

    .line 148
    iget-object p1, p1, Lcom/android/launcher3/bh$c;->componentName:Landroid/content/ComponentName;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "version"

    const/4 v1, 0x0

    .line 149
    aget-wide v1, p2, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string p1, "lastUpdated"

    const/4 v1, 0x1

    .line 150
    aget-wide v1, p2, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string p1, "preview_bitmap"

    .line 151
    invoke-static {p3}, Lcom/android/launcher3/bf;->i(Landroid/graphics/Bitmap;)[B

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 152
    iget-object p1, p0, Lcom/android/launcher3/bh;->JM:Lcom/android/launcher3/bh$a;

    invoke-virtual {p1, v0}, Lcom/android/launcher3/bh$a;->e(Landroid/content/ContentValues;)V

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 2

    .line 160
    iget-object v0, p0, Lcom/android/launcher3/bh;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v0, p2}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/launcher3/bh;->a(Ljava/lang/String;Landroid/os/UserHandle;J)V

    return-void
.end method

.method public a(Ljava/util/ArrayList;Lcom/android/launcher3/util/u;)V
    .locals 18
    .param p2    # Lcom/android/launcher3/util/u;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "+",
            "Lcom/android/launcher3/util/b;",
            ">;",
            "Lcom/android/launcher3/util/u;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    .line 184
    invoke-static {}, Lcom/android/launcher3/util/v;->sZ()V

    .line 186
    new-instance v2, Landroid/util/LongSparseArray;

    invoke-direct {v2}, Landroid/util/LongSparseArray;-><init>()V

    .line 188
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/launcher3/util/b;

    .line 189
    iget-object v5, v1, Lcom/android/launcher3/bh;->xn:Lcom/android/launcher3/compat/s;

    iget-object v6, v4, Lcom/android/launcher3/util/b;->yl:Landroid/os/UserHandle;

    invoke-virtual {v5, v6}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v5

    .line 190
    invoke-virtual {v2, v5, v6}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/HashSet;

    if-nez v7, :cond_0

    .line 192
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 193
    invoke-virtual {v2, v5, v6, v7}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 195
    :cond_0
    iget-object v4, v4, Lcom/android/launcher3/util/b;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 198
    :cond_1
    new-instance v3, Landroid/util/LongSparseArray;

    invoke-direct {v3}, Landroid/util/LongSparseArray;-><init>()V

    if-nez v0, :cond_2

    const-wide/16 v4, 0x0

    goto :goto_1

    .line 199
    :cond_2
    iget-object v4, v1, Lcom/android/launcher3/bh;->xn:Lcom/android/launcher3/compat/s;

    iget-object v5, v0, Lcom/android/launcher3/util/u;->xA:Landroid/os/UserHandle;

    .line 200
    invoke-virtual {v4, v5}, Lcom/android/launcher3/compat/s;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v4

    :goto_1
    const/4 v6, 0x0

    .line 203
    :try_start_0
    iget-object v7, v1, Lcom/android/launcher3/bh;->JM:Lcom/android/launcher3/bh$a;

    const-string v8, "profileId"

    const-string v9, "packageName"

    const-string v10, "lastUpdated"

    const-string v11, "version"

    filled-new-array {v8, v9, v10, v11}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8, v6, v6}, Lcom/android/launcher3/bh$a;->a([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 207
    :cond_3
    :goto_2
    :try_start_1
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    const/4 v8, 0x0

    if-eqz v6, :cond_7

    .line 208
    invoke-interface {v7, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    const/4 v6, 0x1

    .line 209
    invoke-interface {v7, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x2

    .line 210
    invoke-interface {v7, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    const/4 v14, 0x3

    .line 211
    invoke-interface {v7, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    if-eqz v0, :cond_4

    .line 213
    iget-object v6, v0, Lcom/android/launcher3/util/u;->mPackageName:Ljava/lang/String;

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    cmp-long v6, v9, v4

    if-eqz v6, :cond_4

    goto :goto_2

    .line 219
    :cond_4
    invoke-virtual {v2, v9, v10}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/HashSet;

    if-eqz v6, :cond_5

    .line 220
    invoke-virtual {v6, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 221
    invoke-virtual {v1, v11}, Lcom/android/launcher3/bh;->aC(Ljava/lang/String;)[J

    move-result-object v6

    .line 222
    aget-wide v16, v6, v8

    cmp-long v8, v16, v14

    if-nez v8, :cond_5

    const/4 v8, 0x1

    aget-wide v14, v6, v8

    cmp-long v6, v14, v12

    if-nez v6, :cond_5

    goto :goto_2

    .line 229
    :cond_5
    invoke-virtual {v3, v9, v10}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/HashSet;

    if-nez v6, :cond_6

    .line 231
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 232
    invoke-virtual {v3, v9, v10, v6}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 234
    :cond_6
    invoke-virtual {v6, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 237
    :cond_7
    :goto_3
    invoke-virtual {v3}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    if-ge v8, v0, :cond_9

    .line 238
    invoke-virtual {v3, v8}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v4

    .line 239
    iget-object v0, v1, Lcom/android/launcher3/bh;->xn:Lcom/android/launcher3/compat/s;

    invoke-virtual {v0, v4, v5}, Lcom/android/launcher3/compat/s;->getUserForSerialNumber(J)Landroid/os/UserHandle;

    move-result-object v0

    .line 240
    invoke-virtual {v3, v8}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 241
    invoke-direct {v1, v6, v0, v4, v5}, Lcom/android/launcher3/bh;->a(Ljava/lang/String;Landroid/os/UserHandle;J)V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :cond_8
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_9
    if-eqz v7, :cond_a

    .line 248
    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    goto :goto_6

    :catchall_0
    move-exception v0

    goto :goto_7

    :catch_0
    move-exception v0

    move-object v6, v7

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v7, v6

    goto :goto_7

    :catch_1
    move-exception v0

    :goto_5
    :try_start_2
    const-string v2, "WidgetPreviewLoader"

    const-string v3, "Error updating widget previews"

    .line 245
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v6, :cond_a

    .line 248
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_a
    :goto_6
    return-void

    :goto_7
    if-eqz v7, :cond_b

    invoke-interface {v7}, Landroid/database/Cursor;->close()V

    .line 250
    :cond_b
    throw v0
.end method

.method aC(Ljava/lang/String;)[J
    .locals 6

    .line 509
    iget-object v0, p0, Lcom/android/launcher3/bh;->JJ:Ljava/util/HashMap;

    monitor-enter v0

    .line 510
    :try_start_0
    iget-object v1, p0, Lcom/android/launcher3/bh;->JJ:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    if-nez v1, :cond_0

    const/4 v1, 0x2

    .line 512
    new-array v1, v1, [J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 516
    :try_start_1
    iget-object v2, p0, Lcom/android/launcher3/bh;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/16 v3, 0x2000

    invoke-virtual {v2, p1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    const/4 v3, 0x0

    .line 518
    iget v4, v2, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v4, v4

    aput-wide v4, v1, v3

    const/4 v3, 0x1

    .line 519
    iget-wide v4, v2, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    aput-wide v4, v1, v3
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v2

    :try_start_2
    const-string v3, "WidgetPreviewLoader"

    const-string v4, "PackageInfo not found"

    .line 521
    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 523
    :goto_0
    iget-object v2, p0, Lcom/android/launcher3/bh;->JJ:Ljava/util/HashMap;

    invoke-virtual {v2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 525
    :cond_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    .line 526
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public iB()V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/android/launcher3/bh;->JM:Lcom/android/launcher3/bh$a;

    invoke-virtual {v0}, Lcom/android/launcher3/bh$a;->clear()V

    return-void
.end method
