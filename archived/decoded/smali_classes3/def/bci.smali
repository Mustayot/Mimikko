.class public Ldef/bci;
.super Ljava/lang/Object;
.source "DefaultAlbumLoader.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/photo_process/album/d;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bci$a;,
        Ldef/bci$b;,
        Ldef/bci$c;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "bci"

.field private static cEP:Landroid/graphics/drawable/Drawable;

.field private static cEQ:Landroid/graphics/drawable/Drawable;

.field private static cER:Ldef/bci;

.field private static cES:Landroid/os/Handler;


# instance fields
.field private cET:Landroid/support/v4/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final cEU:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 50
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const-string v1, "#FF2B2B2B"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    sput-object v0, Ldef/bci;->cEP:Landroid/graphics/drawable/Drawable;

    .line 51
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const-string v1, "#FF2B2B2B"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    sput-object v0, Ldef/bci;->cEQ:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 113
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ldef/bci;->cEU:Ljava/util/concurrent/ExecutorService;

    .line 118
    new-instance v0, Ldef/bci$1;

    const/high16 v1, 0x500000

    invoke-direct {v0, p0, v1}, Ldef/bci$1;-><init>(Ldef/bci;I)V

    iput-object v0, p0, Ldef/bci;->cET:Landroid/support/v4/util/LruCache;

    return-void
.end method

.method public static A(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 100
    sput-object p0, Ldef/bci;->cEP:Landroid/graphics/drawable/Drawable;

    :cond_0
    return-void
.end method

.method public static a(Landroid/graphics/BitmapFactory$Options;II)I
    .locals 3

    .line 321
    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 322
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/4 v1, 0x1

    if-gt v0, p2, :cond_0

    if-le p0, p1, :cond_1

    .line 326
    :cond_0
    :goto_0
    div-int v2, v0, v1

    if-gt v2, p2, :cond_2

    div-int v2, p0, v1

    if-le v2, p1, :cond_1

    goto :goto_1

    :cond_1
    return v1

    :cond_2
    :goto_1
    mul-int/lit8 v1, v1, 0x2

    goto :goto_0
.end method

.method static synthetic a(Ldef/bci;Ljava/lang/String;IILandroid/graphics/Bitmap;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3, p4}, Ldef/bci;->a(Ljava/lang/String;IILandroid/graphics/Bitmap;)V

    return-void
.end method

.method private a(Ljava/lang/String;IILandroid/graphics/Bitmap;)V
    .locals 3

    .line 367
    invoke-direct {p0, p1, p2, p3}, Ldef/bci;->h(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    if-eqz p4, :cond_0

    .line 368
    iget-object v0, p0, Ldef/bci;->cET:Landroid/support/v4/util/LruCache;

    monitor-enter v0

    .line 369
    :try_start_0
    iget-object v1, p0, Ldef/bci;->cET:Landroid/support/v4/util/LruCache;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, p4}, Landroid/support/v4/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    :goto_0
    return-void
.end method

.method public static aqF()Ldef/bci;
    .locals 2

    .line 68
    sget-object v0, Ldef/bci;->cER:Ldef/bci;

    if-nez v0, :cond_1

    .line 69
    const-class v0, Ldef/bci;

    monitor-enter v0

    .line 70
    :try_start_0
    sget-object v1, Ldef/bci;->cER:Ldef/bci;

    if-nez v1, :cond_0

    .line 71
    new-instance v1, Ldef/bci;

    invoke-direct {v1}, Ldef/bci;-><init>()V

    sput-object v1, Ldef/bci;->cER:Ldef/bci;

    .line 72
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 73
    :cond_1
    :goto_0
    sget-object v0, Ldef/bci;->cER:Ldef/bci;

    return-object v0
.end method

.method static synthetic aqG()Ljava/lang/String;
    .locals 1

    .line 46
    sget-object v0, Ldef/bci;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic aqH()Landroid/os/Handler;
    .locals 1

    .line 46
    invoke-static {}, Ldef/bci;->getHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method static synthetic aqI()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 46
    sget-object v0, Ldef/bci;->cEP:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public static g(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 12

    .line 249
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 250
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    .line 253
    :try_start_0
    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 254
    :try_start_1
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v4, 0x1

    .line 255
    iput-boolean v4, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 256
    invoke-static {v1, v2, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 257
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V

    .line 259
    invoke-static {v3, p1, p2}, Ldef/bci;->a(Landroid/graphics/BitmapFactory$Options;II)I

    move-result p1

    iput p1, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 p1, 0x0

    .line 260
    iput-boolean p1, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    move-object v5, v2

    :goto_0
    if-nez p1, :cond_0

    .line 266
    new-instance p2, Ljava/io/BufferedInputStream;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p2, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 268
    :try_start_2
    invoke-static {p2, v2, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v5, v1

    const/4 p1, 0x1

    goto :goto_1

    :catchall_0
    move-exception p0

    move-object v1, p2

    goto/16 :goto_3

    :catch_0
    move-exception v1

    .line 274
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 275
    iget v1, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v1, v1, 0x2

    iput v1, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_1

    :catch_1
    move-exception v1

    .line 271
    invoke-virtual {v1}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 272
    iget v1, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v1, v1, 0x2

    iput v1, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 277
    :goto_1
    invoke-virtual {p2}, Ljava/io/BufferedInputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v1, p2

    goto :goto_0

    :catch_2
    move-object v1, p2

    goto :goto_5

    :cond_0
    :try_start_4
    const-string p1, ".jpg"

    .line 280
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, ".JPG"

    .line 281
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, ".jpeg"

    .line 282
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, ".JPEG"

    .line 283
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 284
    :cond_1
    invoke-static {p0}, Ldef/bci;->hu(Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_2

    .line 286
    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p0, p0

    .line 287
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    invoke-virtual {v10, p0, p1, p2}, Landroid/graphics/Matrix;->setRotate(FFF)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 292
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    .line 293
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v11, 0x1

    .line 288
    invoke-static/range {v5 .. v11}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 303
    :cond_2
    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_2

    :catch_3
    move-exception p0

    .line 305
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_2
    return-object v5

    :catchall_1
    move-exception p0

    goto :goto_3

    :catch_4
    nop

    goto :goto_5

    :catchall_2
    move-exception p0

    move-object v1, v2

    :goto_3
    if-eqz v1, :cond_3

    .line 303
    :try_start_6
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_4

    :catch_5
    move-exception p1

    .line 305
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 307
    :cond_3
    :goto_4
    throw p0

    :catch_6
    move-object v1, v2

    :goto_5
    if-eqz v1, :cond_4

    .line 303
    :try_start_7
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_6

    :catch_7
    move-exception p0

    .line 305
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_4
    :goto_6
    return-object v2
.end method

.method private static getHandler()Landroid/os/Handler;
    .locals 3

    .line 82
    sget-object v0, Ldef/bci;->cES:Landroid/os/Handler;

    if-nez v0, :cond_1

    .line 83
    const-class v0, Ldef/bci;

    monitor-enter v0

    .line 84
    :try_start_0
    sget-object v1, Ldef/bci;->cES:Landroid/os/Handler;

    if-nez v1, :cond_0

    .line 85
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Ldef/bci;->cES:Landroid/os/Handler;

    .line 86
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 87
    :cond_1
    :goto_0
    sget-object v0, Ldef/bci;->cES:Landroid/os/Handler;

    return-object v0
.end method

.method private h(Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .locals 3

    .line 361
    iget-object v0, p0, Ldef/bci;->cET:Landroid/support/v4/util/LruCache;

    monitor-enter v0

    .line 362
    :try_start_0
    iget-object v1, p0, Ldef/bci;->cET:Landroid/support/v4/util/LruCache;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/support/v4/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 363
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public static hu(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 341
    :try_start_0
    new-instance v1, Landroid/media/ExifInterface;

    invoke-direct {v1, p0}, Landroid/media/ExifInterface;-><init>(Ljava/lang/String;)V

    const-string p0, "Orientation"

    const/4 v2, 0x1

    .line 342
    invoke-virtual {v1, p0, v2}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_2

    const/4 v1, 0x6

    if-eq p0, v1, :cond_1

    const/16 v1, 0x8

    if-eq p0, v1, :cond_0

    return v0

    :cond_0
    const/16 p0, 0x10e

    return p0

    :cond_1
    const/16 p0, 0x5a

    return p0

    :cond_2
    const/16 p0, 0xb4

    return p0

    :catch_0
    return v0
.end method

.method public static z(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 92
    sput-object p0, Ldef/bci;->cEQ:Landroid/graphics/drawable/Drawable;

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Landroid/widget/ImageView;Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;II)V
    .locals 2

    .line 130
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->aqc()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 131
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/bci;->a(Landroid/widget/ImageView;Ljava/lang/String;II)V

    goto :goto_0

    .line 133
    :cond_0
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3, p4}, Ldef/bci;->b(Landroid/widget/ImageView;Ljava/lang/String;II)V

    :goto_0
    return-void
.end method

.method public a(Landroid/widget/ImageView;Ljava/lang/String;II)V
    .locals 8

    .line 139
    sget v0, Ldef/bbg$h;->album_image_load_tag:I

    invoke-virtual {p1, v0, p2}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 140
    invoke-direct {p0, p2, p3, p4}, Ldef/bci;->h(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    .line 142
    sget-object v0, Ldef/bci;->cEQ:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 143
    iget-object v0, p0, Ldef/bci;->cEU:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Ldef/bci$b;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Ldef/bci$b;-><init>(Ldef/bci;Landroid/widget/ImageView;Ljava/lang/String;II)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 145
    :cond_0
    new-instance p3, Ldef/bci$a;

    const/4 p4, 0x0

    invoke-direct {p3, p4}, Ldef/bci$a;-><init>(Ldef/bci$1;)V

    .line 146
    iput-object p1, p3, Ldef/bci$a;->mImageView:Landroid/widget/ImageView;

    .line 147
    iput-object p2, p3, Ldef/bci$a;->cEW:Ljava/lang/String;

    .line 148
    iput-object v0, p3, Ldef/bci$a;->mBitmap:Landroid/graphics/Bitmap;

    .line 149
    invoke-static {}, Ldef/bci;->getHandler()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public b(Landroid/widget/ImageView;Ljava/lang/String;II)V
    .locals 8

    .line 154
    sget v0, Ldef/bbg$h;->album_image_load_tag:I

    invoke-virtual {p1, v0, p2}, Landroid/widget/ImageView;->setTag(ILjava/lang/Object;)V

    .line 155
    invoke-direct {p0, p2, p3, p4}, Ldef/bci;->h(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    .line 157
    sget-object v0, Ldef/bci;->cEQ:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 158
    iget-object v0, p0, Ldef/bci;->cEU:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Ldef/bci$c;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Ldef/bci$c;-><init>(Ldef/bci;Landroid/widget/ImageView;Ljava/lang/String;II)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 160
    :cond_0
    new-instance p3, Ldef/bci$a;

    const/4 p4, 0x0

    invoke-direct {p3, p4}, Ldef/bci$a;-><init>(Ldef/bci$1;)V

    .line 161
    iput-object p1, p3, Ldef/bci$a;->mImageView:Landroid/widget/ImageView;

    .line 162
    iput-object p2, p3, Ldef/bci$a;->cEW:Ljava/lang/String;

    .line 163
    iput-object v0, p3, Ldef/bci$a;->mBitmap:Landroid/graphics/Bitmap;

    .line 164
    invoke-static {}, Ldef/bci;->getHandler()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method
