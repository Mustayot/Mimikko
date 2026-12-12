.class public final Lcom/mimikko/mimikkoui/share_feature/ShareService;
.super Ljava/lang/Object;
.source "ShareService.kt"

# interfaces
.implements Lcom/mimikko/mimikkoui/share_service/IShareService;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/share_feature/ShareService$Companion;
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u0005\u00a2\u0006\u0002\u0010\u0002J>\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00042\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0002JF\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0005\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u00042\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0017\u00a8\u0006\u0015"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/share_feature/ShareService;",
        "Lcom/mimikko/mimikkoui/share_service/IShareService;",
        "()V",
        "generateImage",
        "",
        "context",
        "Landroid/content/Context;",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "offset",
        "Landroid/graphics/Rect;",
        "minHeight",
        "",
        "fileName",
        "bgs",
        "",
        "generateShareImage",
        "",
        "callback",
        "Lcom/mimikko/mimikkoui/share_service/IResultCallback;",
        "Companion",
        "share_feature_release"
    }
    k = 0x1
.end annotation


# static fields
.field public static final Companion:Lcom/mimikko/mimikkoui/share_feature/ShareService$Companion;

.field public static final TAG:Ljava/lang/String; = "ShareService"
    .annotation build Ldef/cka;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/mimikko/mimikkoui/share_feature/ShareService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/share_feature/ShareService$Companion;-><init>(Ldef/bzf;)V

    sput-object v0, Lcom/mimikko/mimikkoui/share_feature/ShareService;->Companion:Lcom/mimikko/mimikkoui/share_feature/ShareService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$generateImage(Lcom/mimikko/mimikkoui/share_feature/ShareService;Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[I)Ljava/lang/String;
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/Bitmap;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .param p3    # Landroid/graphics/Rect;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p6    # [I
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation build Ldef/ckb;
    .end annotation

    .line 28
    invoke-direct/range {p0 .. p6}, Lcom/mimikko/mimikkoui/share_feature/ShareService;->generateImage(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final generateImage(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[I)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    if-eqz p2, :cond_4

    if-nez p6, :cond_0

    goto/16 :goto_1

    .line 58
    :cond_0
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    array-length v2, p6

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    aget v1, p6, v1

    invoke-static {p1, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-nez v1, :cond_1

    const-string p1, "ShareService"

    .line 60
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "generateImage can not get bg bgs="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p6}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 63
    :cond_1
    new-instance p6, Landroid/graphics/Rect;

    iget v2, p3, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    invoke-static {p1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    .line 64
    iget v3, p3, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    invoke-static {p1, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v3

    .line 65
    iget v4, p3, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    invoke-static {p1, v4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v4

    .line 66
    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    int-to-float p3, p3

    invoke-static {p1, p3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p3

    .line 63
    invoke-direct {p6, v2, v3, v4, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 68
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    iget v2, p6, Landroid/graphics/Rect;->left:I

    add-int/2addr p3, v2

    iget v2, p6, Landroid/graphics/Rect;->right:I

    add-int/2addr p3, v2

    .line 71
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float p4, p4

    invoke-static {p1, p4}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 72
    iget p4, p6, Landroid/graphics/Rect;->top:I

    add-int/2addr p1, p4

    iget p4, p6, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, p4

    .line 73
    sget-object p4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p3, p1, p4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 75
    instance-of p3, v1, Landroid/graphics/drawable/NinePatchDrawable;

    if-eqz p3, :cond_2

    .line 76
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    .line 77
    invoke-virtual {v1, p3}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    const-string p4, "ShareService"

    .line 78
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "generateImage drawable.padding:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p4, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    :cond_2
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    const/4 p4, 0x1

    .line 81
    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 82
    new-instance p4, Landroid/graphics/Canvas;

    invoke-direct {p4, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const-string v2, "targetBitmap"

    .line 84
    invoke-static {p1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 86
    invoke-virtual {v1, p4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 88
    invoke-virtual {p4}, Landroid/graphics/Canvas;->save()I

    .line 90
    iget v1, p6, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget p6, p6, Landroid/graphics/Rect;->top:I

    int-to-float p6, p6

    invoke-virtual {p4, v1, p6}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 p6, 0x0

    .line 93
    invoke-virtual {p4, p2, p6, p6, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 95
    invoke-virtual {p4}, Landroid/graphics/Canvas;->restore()V

    .line 97
    new-instance p2, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p3

    const-string p4, "mimikko/share"

    invoke-direct {p2, p3, p4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 98
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p3

    if-nez p3, :cond_3

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result p3

    if-nez p3, :cond_3

    return-object v0

    .line 99
    :cond_3
    new-instance p3, Ljava/io/File;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, ".png"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p3, p2, p4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 100
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast p2, Ljava/io/Closeable;

    check-cast v0, Ljava/lang/Throwable;

    :try_start_0
    move-object p4, p2

    check-cast p4, Ljava/io/FileOutputStream;

    .line 101
    sget-object p5, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 p6, 0x64

    check-cast p4, Ljava/io/OutputStream;

    invoke-virtual {p1, p5, p6, p4}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    invoke-static {p2, v0}, Lkotlin/io/c;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 103
    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v0, p1

    .line 100
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    invoke-static {p2, v0}, Lkotlin/io/c;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1

    :cond_4
    :goto_1
    return-object v0
.end method


# virtual methods
.method public generateShareImage(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[ILcom/mimikko/mimikkoui/share_service/IResultCallback;)V
    .locals 10
    .param p1    # Landroid/content/Context;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Landroid/graphics/Bitmap;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .param p3    # Landroid/graphics/Rect;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p5    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p6    # [I
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .param p7    # Lcom/mimikko/mimikkoui/share_service/IResultCallback;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    const-string v0, "context"

    move-object v1, p1

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "offset"

    move-object v5, p3

    invoke-static {p3, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileName"

    move-object v7, p5

    invoke-static {p5, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 44
    invoke-static {p2}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    .line 45
    new-instance v9, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;

    move-object v1, v9

    move-object v2, p0

    move-object v4, p2

    move v6, p4

    move-object/from16 v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$1;-><init>(Lcom/mimikko/mimikkoui/share_feature/ShareService;Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[I)V

    check-cast v9, Lio/reactivex/functions/Function;

    invoke-virtual {v0, v9}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 47
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 48
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 49
    new-instance v1, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$2;

    move-object/from16 v2, p7

    invoke-direct {v1, v2}, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$2;-><init>(Lcom/mimikko/mimikkoui/share_service/IResultCallback;)V

    check-cast v1, Lio/reactivex/functions/Consumer;

    .line 50
    sget-object v2, Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$3;->INSTANCE:Lcom/mimikko/mimikkoui/share_feature/ShareService$generateShareImage$3;

    check-cast v2, Lio/reactivex/functions/Consumer;

    .line 49
    invoke-virtual {v0, v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method
