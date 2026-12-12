.class public Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;
.super Ljava/lang/Object;
.source "Shotter.java"


# annotations
.annotation build Landroid/support/annotation/RequiresApi;
    api = 0x15
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Shotter"

.field public static final cgO:Ljava/lang/String; = "mimikko/screenShoot"

.field public static final cgP:Ljava/lang/String; = "yyyy_MM_dd_hh_mm_ss"

.field public static final cgQ:J = 0x32L

.field public static final cgR:J = 0x190L

.field public static final cgS:I = 0x5


# instance fields
.field private cgT:Landroid/media/projection/MediaProjectionManager;

.field private cgU:Landroid/media/ImageReader;

.field private cgV:Landroid/hardware/display/VirtualDisplay;

.field private cgW:Landroid/media/projection/MediaProjection;

.field private cgX:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

.field private cgY:I

.field private cgZ:Ljava/lang/String;

.field private cgk:Landroid/graphics/Point;

.field private cha:Landroid/content/Intent;

.field private chb:I

.field private final mContext:Landroid/content/Context;

.field private mResultCode:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILandroid/content/Intent;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgk:Landroid/graphics/Point;

    .line 66
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->mContext:Landroid/content/Context;

    .line 67
    iput p2, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->mResultCode:I

    .line 68
    iput-object p3, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cha:Landroid/content/Intent;

    .line 69
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->mContext:Landroid/content/Context;

    const-string p2, "media_projection"

    .line 70
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/projection/MediaProjectionManager;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgT:Landroid/media/projection/MediaProjectionManager;

    .line 71
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->mContext:Landroid/content/Context;

    invoke-static {p1}, Ldef/bhk;->gj(Landroid/content/Context;)Landroid/graphics/Point;

    move-result-object p1

    .line 72
    iget-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgk:Landroid/graphics/Point;

    iget p3, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p2, p3, p1}, Landroid/graphics/Point;->set(II)V

    .line 73
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgk:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->x:I

    iget-object p2, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgk:Landroid/graphics/Point;

    iget p2, p2, Landroid/graphics/Point;->y:I

    const/4 p3, 0x1

    invoke-static {p1, p2, p3, p3}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgU:Landroid/media/ImageReader;

    .line 75
    new-instance p1, Ljava/io/File;

    invoke-static {}, Ldef/bgw;->asm()Ljava/lang/String;

    move-result-object p2

    const-string p3, "mimikko/screenShoot"

    invoke-direct {p1, p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgZ:Ljava/lang/String;

    .line 76
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->mContext:Landroid/content/Context;

    invoke-static {p1}, Ldef/bgt;->fZ(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgY:I

    return-void
.end method

.method private synthetic C(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgZ:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    const-string v3, "yyyy_MM_dd_hh_mm_ss"

    .line 143
    invoke-static {v2, v3}, Ldef/bgs;->a(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".jpg"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    .line 142
    invoke-static {p1, v0, v1, v2}, Ldef/bgw;->a(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static synthetic a(Landroid/media/Image;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Landroid/media/Image;->getWidth()I

    move-result p1

    .line 127
    invoke-virtual {p0}, Landroid/media/Image;->getHeight()I

    move-result v0

    .line 128
    invoke-virtual {p0}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v1

    const/4 v2, 0x0

    .line 129
    aget-object v3, v1, v2

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 131
    aget-object v4, v1, v2

    invoke-virtual {v4}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v4

    .line 133
    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v1

    mul-int v5, v4, p1

    sub-int/2addr v1, v5

    .line 135
    div-int/2addr v1, v4

    add-int/2addr v1, p1

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 137
    invoke-virtual {v1, v3}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 138
    invoke-static {v1, v2, v2, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 139
    invoke-virtual {p0}, Landroid/media/Image;->close()V

    .line 140
    invoke-static {v1}, Ldef/bgq;->F(Landroid/graphics/Bitmap;)V

    return-object p1
.end method

.method private ahc()V
    .locals 10

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgT:Landroid/media/projection/MediaProjectionManager;

    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->mResultCode:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cha:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgW:Landroid/media/projection/MediaProjection;

    .line 81
    iget-object v1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgW:Landroid/media/projection/MediaProjection;

    const-string v2, "screen-mirror"

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgk:Landroid/graphics/Point;

    iget v3, v0, Landroid/graphics/Point;->x:I

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgk:Landroid/graphics/Point;

    iget v4, v0, Landroid/graphics/Point;->y:I

    iget v5, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgY:I

    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgU:Landroid/media/ImageReader;

    .line 86
    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v7

    const/16 v6, 0x10

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 81
    invoke-virtual/range {v1 .. v9}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgV:Landroid/hardware/display/VirtualDisplay;

    return-void
.end method

.method private ahd()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgV:Landroid/hardware/display/VirtualDisplay;

    if-nez v0, :cond_0

    return-void

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgV:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    const/4 v0, 0x0

    .line 94
    iput-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgV:Landroid/hardware/display/VirtualDisplay;

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgU:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    return-void
.end method

.method private synthetic ahf()V
    .locals 0

    .line 115
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->ahe()V

    return-void
.end method

.method private synthetic gb(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Ldef/bgw;->Y(Landroid/content/Context;Ljava/lang/String;)V

    .line 149
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgX:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;->ga(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$2eRhLwdUFTK-TW-d9X0po3pwpcw(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->q(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$5FEZm7gxGTIVspRJjz9u5GFgDVk(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->ahf()V

    return-void
.end method

.method public static synthetic lambda$MKJSRKgVCc23ZFBDkHMw61bEgvY(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->gb(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$QELImWkT_VKY0opFFLPfb4VL8_4(Landroid/media/Image;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->a(Landroid/media/Image;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$TKl3E4EoYWv3HTHM7MCXhsO4ugs(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->ahd()V

    return-void
.end method

.method public static synthetic lambda$lLdDrTDfUaOteYPenhFDW2x34wU(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->C(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic q(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p1, "Shotter"

    const-string v0, "startCapture"

    .line 151
    invoke-static {p1, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    iget-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgX:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;->ga(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;)V
    .locals 2
    .param p1    # Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 99
    iput-object p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgX:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    if-eqz p1, :cond_0

    .line 101
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;->onStart()V

    .line 103
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->ahc()V

    const/4 p1, 0x0

    .line 105
    iput p1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->chb:I

    .line 106
    new-instance p1, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$TmYy1uV6aft4H-rQqQ9MT66vNY4;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$TmYy1uV6aft4H-rQqQ9MT66vNY4;-><init>(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;)V

    const-wide/16 v0, 0x190

    invoke-static {p1, v0, v1}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public ahe()V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgU:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object v0

    .line 113
    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->chb:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->chb:I

    if-nez v0, :cond_0

    .line 114
    iget v1, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->chb:I

    const/4 v2, 0x5

    if-ge v1, v2, :cond_0

    .line 115
    new-instance v1, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$5FEZm7gxGTIVspRJjz9u5GFgDVk;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$5FEZm7gxGTIVspRJjz9u5GFgDVk;-><init>(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;)V

    const-wide/16 v2, 0x32

    invoke-static {v1, v2, v3}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    :cond_0
    if-nez v0, :cond_2

    .line 118
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgX:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    if-eqz v0, :cond_1

    .line 119
    iget-object v0, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->cgX:Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b$a;->ga(Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    const-string v1, "Shotter"

    .line 123
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startCapture mRetryCount="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;->chb:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, ""

    .line 124
    invoke-static {v1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$QELImWkT_VKY0opFFLPfb4VL8_4;

    invoke-direct {v2, v0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$QELImWkT_VKY0opFFLPfb4VL8_4;-><init>(Landroid/media/Image;)V

    .line 125
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$lLdDrTDfUaOteYPenhFDW2x34wU;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$lLdDrTDfUaOteYPenhFDW2x34wU;-><init>(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;)V

    .line 142
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 144
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 145
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 146
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$MKJSRKgVCc23ZFBDkHMw61bEgvY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$MKJSRKgVCc23ZFBDkHMw61bEgvY;-><init>(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;)V

    new-instance v2, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$2eRhLwdUFTK-TW-d9X0po3pwpcw;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$2eRhLwdUFTK-TW-d9X0po3pwpcw;-><init>(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;)V

    new-instance v3, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$TKl3E4EoYWv3HTHM7MCXhsO4ugs;

    invoke-direct {v3, p0}, Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/-$$Lambda$b$TKl3E4EoYWv3HTHM7MCXhsO4ugs;-><init>(Lcom/mimikko/mimikkoui/float_ball/funs/screen_shoot/b;)V

    .line 147
    invoke-virtual {v0, v1, v2, v3}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Action;)Lio/reactivex/disposables/Disposable;

    return-void
.end method
