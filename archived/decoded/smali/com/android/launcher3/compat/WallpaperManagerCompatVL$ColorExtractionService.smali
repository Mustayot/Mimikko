.class public Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;
.super Landroid/app/job/JobService;
.source "WallpaperManagerCompatVL.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/compat/WallpaperManagerCompatVL;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ColorExtractionService"
.end annotation


# static fields
.field private static final Ti:I = 0x3100


# instance fields
.field private Tj:Landroid/os/HandlerThread;

.field private xu:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 172
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 2

    .line 180
    invoke-super {p0}, Landroid/app/job/JobService;->onCreate()V

    .line 181
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "ColorExtractionService"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;->Tj:Landroid/os/HandlerThread;

    .line 182
    iget-object v0, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;->Tj:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 183
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;->Tj:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;->xu:Landroid/os/Handler;

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 188
    invoke-super {p0}, Landroid/app/job/JobService;->onDestroy()V

    .line 189
    iget-object v0, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;->Tj:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    return-void
.end method

.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .locals 0

    .line 194
    iget-object p1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;->xu:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .locals 1

    .line 200
    iget-object p1, p0, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;->xu:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public run()V
    .locals 18

    move-object/from16 v1, p0

    .line 209
    invoke-static/range {p0 .. p0}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL;->as(Landroid/content/Context;)I

    move-result v2

    .line 214
    invoke-static/range {p0 .. p0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v3

    .line 215
    invoke-virtual {v3}, Landroid/app/WallpaperManager;->getWallpaperInfo()Landroid/app/WallpaperInfo;

    move-result-object v0

    const-wide v4, 0x40c8800000000000L    # 12544.0

    const/16 v6, 0x3100

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eqz v0, :cond_0

    .line 218
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/app/WallpaperInfo;->loadThumbnail(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    move-object v10, v7

    goto/16 :goto_6

    .line 220
    :cond_0
    sget-boolean v0, Lcom/android/launcher3/bf;->Js:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    .line 221
    :try_start_0
    invoke-virtual {v3, v0}, Landroid/app/WallpaperManager;->getWallpaperFile(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5

    .line 223
    :try_start_1
    invoke-virtual {v9}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-static {v0, v8}, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/FileDescriptor;Z)Landroid/graphics/BitmapRegionDecoder;

    move-result-object v0

    .line 225
    invoke-virtual {v0}, Landroid/graphics/BitmapRegionDecoder;->getWidth()I

    move-result v10

    invoke-virtual {v0}, Landroid/graphics/BitmapRegionDecoder;->getHeight()I

    move-result v11

    mul-int v10, v10, v11

    .line 226
    new-instance v11, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v11}, Landroid/graphics/BitmapFactory$Options;-><init>()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-le v10, v6, :cond_1

    int-to-double v12, v10

    .line 229
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v12, v4

    .line 232
    :try_start_2
    invoke-static {v12, v13}, Ljava/lang/Math;->log(D)D

    move-result-wide v12

    const-wide/high16 v14, 0x4000000000000000L    # 2.0

    invoke-static {v14, v15}, Ljava/lang/Math;->log(D)D

    move-result-wide v16

    mul-double v16, v16, v14

    div-double v12, v12, v16

    invoke-static {v12, v13}, Ljava/lang/Math;->floor(D)D

    move-result-wide v12

    .line 233
    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v12

    double-to-int v10, v12

    iput v10, v11, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 235
    :cond_1
    new-instance v10, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/BitmapRegionDecoder;->getWidth()I

    move-result v12

    invoke-virtual {v0}, Landroid/graphics/BitmapRegionDecoder;->getHeight()I

    move-result v13

    invoke-direct {v10, v8, v8, v12, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 236
    invoke-virtual {v0, v10, v11}, Landroid/graphics/BitmapRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v10
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 237
    :try_start_3
    invoke-virtual {v0}, Landroid/graphics/BitmapRegionDecoder;->recycle()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v9, :cond_5

    .line 238
    :try_start_4
    invoke-virtual {v9}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    move-object v12, v10

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v11, v7

    move-object v12, v10

    goto :goto_1

    :catch_1
    move-exception v0

    move-object v11, v10

    move-object v10, v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v10, v0

    move-object v11, v7

    move-object v12, v11

    goto :goto_2

    :catch_2
    move-exception v0

    move-object v10, v0

    move-object v11, v7

    .line 221
    :goto_0
    :try_start_5
    throw v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    move-object v12, v11

    move-object v11, v10

    :goto_1
    move-object v10, v0

    :goto_2
    if-eqz v9, :cond_3

    if-eqz v11, :cond_2

    .line 238
    :try_start_6
    invoke-virtual {v9}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_3
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_3

    :catch_3
    move-exception v0

    move-object v9, v0

    :try_start_7
    invoke-virtual {v11, v9}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_2
    invoke-virtual {v9}, Landroid/os/ParcelFileDescriptor;->close()V

    :cond_3
    :goto_3
    throw v10
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    :catch_4
    move-exception v0

    goto :goto_4

    :catch_5
    move-exception v0

    move-object v12, v7

    :goto_4
    const-string v9, "WMCompatVL"

    const-string v10, "Fetching partial bitmap failed, trying old method"

    .line 239
    invoke-static {v9, v10, v0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v10, v12

    goto :goto_5

    :cond_4
    move-object v10, v7

    :cond_5
    :goto_5
    if-nez v10, :cond_6

    .line 244
    :try_start_8
    invoke-virtual {v3}, Landroid/app/WallpaperManager;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6

    goto :goto_6

    :catch_6
    move-exception v0

    move-object v3, v0

    const-string v0, "WMCompatVL"

    const-string v9, "WallpaperManager can not getDrawable"

    .line 246
    invoke-static {v0, v9, v3}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_6
    move-object v0, v7

    :goto_6
    if-eqz v0, :cond_8

    .line 255
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    .line 256
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v7

    mul-int v3, v3, v7

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    if-le v3, v6, :cond_7

    int-to-double v6, v3

    .line 259
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    .line 261
    :cond_7
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v9

    double-to-int v3, v3

    .line 262
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    int-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v9

    double-to-int v4, v4

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 261
    invoke-static {v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 263
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 264
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-virtual {v0, v8, v8, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 265
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 268
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "1,"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v10, :cond_b

    .line 271
    invoke-static {v10}, Landroid/support/v7/graphics/Palette;->from(Landroid/graphics/Bitmap;)Landroid/support/v7/graphics/Palette$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v7/graphics/Palette$Builder;->generate()Landroid/support/v7/graphics/Palette;

    move-result-object v2

    .line 272
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 274
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 275
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 276
    invoke-virtual {v2}, Landroid/support/v7/graphics/Palette;->getSwatches()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/support/v7/graphics/Palette$Swatch;

    .line 277
    new-instance v5, Landroid/util/Pair;

    invoke-virtual {v4}, Landroid/support/v7/graphics/Palette$Swatch;->getRgb()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4}, Landroid/support/v7/graphics/Palette$Swatch;->getPopulation()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v5, v6, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 280
    :cond_9
    new-instance v2, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService$1;

    invoke-direct {v2, v1}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService$1;-><init>(Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;)V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :goto_8
    const/4 v2, 0x3

    .line 287
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v8, v2, :cond_a

    const/16 v2, 0x2c

    .line 288
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_8

    .line 291
    :cond_a
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 295
    :cond_b
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.android.launcher3.compat.WallpaperManagerCompatVL.EXTRACTION_COMPLETE"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 296
    invoke-virtual/range {p0 .. p0}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "wallpaper_parsed_colors"

    .line 297
    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 295
    invoke-virtual {v1, v0}, Lcom/android/launcher3/compat/WallpaperManagerCompatVL$ColorExtractionService;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
