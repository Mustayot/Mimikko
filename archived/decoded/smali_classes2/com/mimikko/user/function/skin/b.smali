.class public Lcom/mimikko/user/function/skin/b;
.super Ldef/big;
.source "CustomSkinPresenter.java"

# interfaces
.implements Lcom/mimikko/user/function/skin/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/user/function/skin/a$b;",
        ">;",
        "Lcom/mimikko/user/function/skin/a$a;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static final dtm:I = 0x0

.field private static final dtn:I = 0x19


# instance fields
.field private clC:Landroid/graphics/Canvas;

.field private final dto:I

.field dtp:Lio/reactivex/Observer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Observer<",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/UserInformation;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private dtq:Landroid/graphics/Bitmap;

.field private dtr:Z

.field private dts:I

.field private mBitmap:Landroid/graphics/Bitmap;

.field private paint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    const-class v0, Lcom/mimikko/user/function/skin/b;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/function/skin/b;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 71
    invoke-direct {p0}, Ldef/big;-><init>()V

    const/4 v0, 0x3

    .line 58
    iput v0, p0, Lcom/mimikko/user/function/skin/b;->dto:I

    .line 64
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/skin/b;->clC:Landroid/graphics/Canvas;

    .line 65
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/mimikko/user/function/skin/b;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    .line 66
    iput-boolean v0, p0, Lcom/mimikko/user/function/skin/b;->dtr:Z

    .line 68
    iput v0, p0, Lcom/mimikko/user/function/skin/b;->dts:I

    .line 72
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method

.method private synthetic F(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    .line 254
    iput-boolean v0, p0, Lcom/mimikko/user/function/skin/b;->dtr:Z

    .line 255
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/b;->aBV()V

    .line 256
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private static synthetic G(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 207
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private static synthetic H(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 160
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private M(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 277
    iput-object p1, p0, Lcom/mimikko/user/function/skin/b;->mBitmap:Landroid/graphics/Bitmap;

    .line 278
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->mBitmap:Landroid/graphics/Bitmap;

    .line 279
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 278
    invoke-static {p1, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/user/function/skin/b;->dtq:Landroid/graphics/Bitmap;

    return-void
.end method

.method private N(Landroid/graphics/Bitmap;)V
    .locals 3

    if-nez p1, :cond_0

    .line 285
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    if-nez v0, :cond_0

    return-void

    .line 288
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/skin/a$b;

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v2}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-interface {v0, v1}, Lcom/mimikko/user/function/skin/a$b;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private synthetic O(Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 252
    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/skin/b;->L(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/user/function/skin/b;)Ldef/bij;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private synthetic a(Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;Z)V
    .locals 0

    if-eqz p3, :cond_0

    .line 115
    sget p3, Lcom/mimikko/user/b$q;->msg_change_skin_success:I

    goto :goto_0

    :cond_0
    sget p3, Lcom/mimikko/user/b$q;->msg_change_skin_fail:I

    :goto_0
    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    .line 118
    invoke-static {p1, p2}, Lcom/mimikko/user/theme/a;->a(Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;)V

    .line 119
    invoke-direct {p0}, Lcom/mimikko/user/function/skin/b;->aBW()V

    .line 120
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bjl;->avm()V

    return-void
.end method

.method private synthetic a(Landroid/graphics/drawable/BitmapDrawable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 160
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/user/function/skin/a$b;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private aBW()V
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/skin/a$b;->aBU()V

    :cond_0
    return-void
.end method

.method private aBX()V
    .locals 3

    .line 228
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->ave()Lcom/mimikko/common/bean/SkinInfo;

    move-result-object v0

    const/4 v1, 0x0

    .line 229
    iput v1, p0, Lcom/mimikko/user/function/skin/b;->dts:I

    .line 230
    iget-object v1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/skin/a$b;

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinAlpha()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/mimikko/user/function/skin/a$b;->ph(I)V

    .line 231
    iget-object v1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/skin/a$b;

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinFuzzy()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/mimikko/user/function/skin/a$b;->pi(I)V

    .line 232
    iget-object v1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/skin/a$b;

    invoke-virtual {v0}, Lcom/mimikko/common/bean/SkinInfo;->getSkinThemeColor()I

    move-result v0

    invoke-interface {v1, v0}, Lcom/mimikko/user/function/skin/a$b;->setThemeColor(I)V

    return-void
.end method

.method private aBY()V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 240
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 241
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v1

    invoke-virtual {v1}, Ldef/bja;->avc()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    .line 243
    iput-boolean v0, p0, Lcom/mimikko/user/function/skin/b;->dtr:Z

    .line 244
    invoke-virtual {p0}, Lcom/mimikko/user/function/skin/b;->aBV()V

    .line 245
    sget-object v0, Lcom/mimikko/user/function/skin/b;->TAG:Ljava/lang/String;

    const-string v1, "checkHasPicture skinUrl is null "

    invoke-static {v0, v1}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 248
    :cond_0
    invoke-static {v1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/user/function/skin/-$$Lambda$b$r30vP3SHg-AB-MDtiRlZsh9Pysg;

    invoke-direct {v2, v0}, Lcom/mimikko/user/function/skin/-$$Lambda$b$r30vP3SHg-AB-MDtiRlZsh9Pysg;-><init>(Landroid/content/Context;)V

    .line 249
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 250
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 251
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/skin/-$$Lambda$b$xF6C511zKTV9uGzMFePK1IR1oUU;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/skin/-$$Lambda$b$xF6C511zKTV9uGzMFePK1IR1oUU;-><init>(Lcom/mimikko/user/function/skin/b;)V

    new-instance v2, Lcom/mimikko/user/function/skin/-$$Lambda$b$AHXbf6DAru-o3hEkYR5YSzXzhO8;

    invoke-direct {v2, p0}, Lcom/mimikko/user/function/skin/-$$Lambda$b$AHXbf6DAru-o3hEkYR5YSzXzhO8;-><init>(Lcom/mimikko/user/function/skin/b;)V

    .line 252
    invoke-virtual {v0, v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private static synthetic an(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 249
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ldef/bja;->ag(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic ao(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 201
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ldef/bja;->ag(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/user/function/skin/b;)Ldef/bij;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private c(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 3

    .line 292
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->clC:Landroid/graphics/Canvas;

    invoke-virtual {v0, p2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 293
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->clC:Landroid/graphics/Canvas;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 294
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->clC:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/mimikko/user/function/skin/b;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 295
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b;->clC:Landroid/graphics/Canvas;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    return-object p2
.end method

.method static synthetic c(Lcom/mimikko/user/function/skin/b;)Ldef/bij;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/user/function/skin/b;)Ldef/bij;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private synthetic d(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 205
    invoke-static {p1}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    .line 206
    invoke-virtual {p0, p2}, Lcom/mimikko/user/function/skin/b;->L(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic e(Lcom/mimikko/user/function/skin/b;)Ldef/bij;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic f(Lcom/mimikko/user/function/skin/b;)Ldef/bij;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/user/function/skin/b;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/mimikko/user/function/skin/b;->dtr:Z

    return p0
.end method

.method static synthetic h(Lcom/mimikko/user/function/skin/b;)Ldef/bij;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic i(Lcom/mimikko/user/function/skin/b;)Ldef/bij;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method public static synthetic lambda$AHXbf6DAru-o3hEkYR5YSzXzhO8(Lcom/mimikko/user/function/skin/b;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/skin/b;->F(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$B4GpdB4GlFvwT_4Ji6VEVksYvIU(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/skin/b;->G(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$feAHGSChfFUfDFiqZkoE1bKvuKg(Lcom/mimikko/user/function/skin/b;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/user/function/skin/b;->d(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic lambda$gyYH_g7lyNliKH2FHJNOfZ5QLww(Lcom/mimikko/user/function/skin/b;Landroid/graphics/drawable/BitmapDrawable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/skin/b;->a(Landroid/graphics/drawable/BitmapDrawable;)V

    return-void
.end method

.method public static synthetic lambda$hnMdtKnzf1WChnx1D324lrYRCSk(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/user/function/skin/b;->H(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$mZ6npJ1D1GBtqtfM-robgTgolXo(Lcom/mimikko/user/function/skin/b;Ljava/lang/Integer;)Landroid/graphics/drawable/BitmapDrawable;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/skin/b;->q(Ljava/lang/Integer;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$n1filDssxs1aDsO-UBvmDysjtG4(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/user/function/skin/b;->ao(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$r30vP3SHg-AB-MDtiRlZsh9Pysg(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/user/function/skin/b;->an(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$xF6C511zKTV9uGzMFePK1IR1oUU(Lcom/mimikko/user/function/skin/b;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/user/function/skin/b;->O(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic lambda$xKI_Hpa0TlzdO0Ut56oSW_DFesI(Lcom/mimikko/user/function/skin/b;Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/user/function/skin/b;->a(Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;Z)V

    return-void
.end method

.method private pm(I)Z
    .locals 4

    .line 304
    iget v0, p0, Lcom/mimikko/user/function/skin/b;->dts:I

    sub-int/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-le v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 306
    :goto_0
    iget v3, p0, Lcom/mimikko/user/function/skin/b;->dts:I

    if-eq v3, p1, :cond_2

    if-eqz p1, :cond_1

    const/16 v3, 0x19

    if-ne p1, v3, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-nez p1, :cond_3

    if-eqz v0, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method private synthetic q(Ljava/lang/Integer;)Landroid/graphics/drawable/BitmapDrawable;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 151
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/mimikko/user/function/skin/b;->dtq:Landroid/graphics/Bitmap;

    invoke-direct {p0, v0, v1}, Lcom/mimikko/user/function/skin/b;->c(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 152
    iget-object v1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v1}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 153
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v3, p1}, Ldef/bja;->oh(I)F

    move-result p1

    .line 152
    invoke-static {v1, v0, v2, p1}, Ldef/bhx;->a(Landroid/content/Context;Landroid/graphics/Bitmap;IF)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 154
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v1}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0
.end method


# virtual methods
.method public L(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 266
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    if-nez v0, :cond_0

    return-void

    .line 269
    :cond_0
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/skin/b;->M(Landroid/graphics/Bitmap;)V

    .line 270
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/skin/b;->N(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x0

    .line 271
    iput p1, p0, Lcom/mimikko/user/function/skin/b;->dts:I

    .line 272
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/skin/a$b;->aBP()I

    move-result v0

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/skin/a$b;->pj(I)V

    .line 273
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/skin/a$b;->aBQ()I

    move-result v0

    invoke-interface {p1, v0}, Lcom/mimikko/user/function/skin/a$b;->pk(I)V

    return-void
.end method

.method public a(Landroid/graphics/Bitmap;IIIZ)V
    .locals 6

    if-nez p4, :cond_0

    .line 87
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_not_seleted_theme_color:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/skin/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 90
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/skin/a$b;->aBT()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 91
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->is_use_skin:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/skin/a$b;->fB(Ljava/lang/String;)V

    return-void

    .line 95
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/skin/a$b;->aBS()V

    .line 96
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    iget-object p5, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p5, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p5}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object p5

    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1, p5, v0}, Ldef/bja;->d(Landroid/content/Context;Landroid/graphics/Bitmap;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 99
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    iget-object p2, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget p3, Lcom/mimikko/user/b$q;->msg_change_skin_fail:I

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/user/function/skin/a$b;->fB(Ljava/lang/String;)V

    .line 100
    invoke-direct {p0}, Lcom/mimikko/user/function/skin/b;->aBW()V

    return-void

    .line 104
    :cond_2
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 105
    new-instance p5, Lcom/mimikko/user/theme/ThemeInfo;

    sget-object v0, Lcom/mimikko/user/enums/ThemeType;->CUSTOM:Lcom/mimikko/user/enums/ThemeType;

    iget v1, v0, Lcom/mimikko/user/enums/ThemeType;->id:I

    .line 106
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    iget-object v2, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v2}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldef/bja;->gD(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    move-object v0, p5

    move v2, p3

    move v3, p2

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/mimikko/user/theme/ThemeInfo;-><init>(IIILjava/lang/String;I)V

    .line 107
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result p2

    if-nez p2, :cond_3

    .line 108
    invoke-static {p1, p5}, Lcom/mimikko/user/theme/a;->a(Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;)V

    .line 109
    invoke-direct {p0}, Lcom/mimikko/user/function/skin/b;->aBW()V

    .line 110
    invoke-static {}, Ldef/bjl;->avl()Ldef/bjl;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bjl;->avm()V

    return-void

    .line 114
    :cond_3
    :try_start_0
    iget-object p2, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p2}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object p2

    new-instance p3, Lcom/mimikko/user/function/skin/-$$Lambda$b$xKI_Hpa0TlzdO0Ut56oSW_DFesI;

    invoke-direct {p3, p0, p1, p5}, Lcom/mimikko/user/function/skin/-$$Lambda$b$xKI_Hpa0TlzdO0Ut56oSW_DFesI;-><init>(Lcom/mimikko/user/function/skin/b;Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;)V

    invoke-static {p2, p5, p3}, Lcom/mimikko/user/theme/a;->a(Landroid/content/Context;Lcom/mimikko/user/theme/ThemeInfo;Lcom/mimikko/user/theme/a$a;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 123
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 124
    sget p2, Lcom/mimikko/user/b$q;->msg_change_skin_fail:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public aBV()V
    .locals 2

    .line 165
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    if-nez v0, :cond_0

    return-void

    .line 169
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/skin/b$1;

    invoke-direct {v1, p0}, Lcom/mimikko/user/function/skin/b$1;-><init>(Lcom/mimikko/user/function/skin/b;)V

    invoke-static {v0, v1}, Ldef/bee;->a(Landroid/content/Context;Ldef/bed;)V

    return-void
.end method

.method public init()V
    .locals 0

    .line 78
    invoke-direct {p0}, Lcom/mimikko/user/function/skin/b;->aBX()V

    .line 80
    invoke-direct {p0}, Lcom/mimikko/user/function/skin/b;->aBY()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 213
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 214
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/skin/a$b;->aBR()V

    .line 216
    iput-object v1, p0, Lcom/mimikko/user/function/skin/b;->mBitmap:Landroid/graphics/Bitmap;

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->dtq:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->dtq:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 219
    iput-object v1, p0, Lcom/mimikko/user/function/skin/b;->dtq:Landroid/graphics/Bitmap;

    .line 221
    :cond_1
    invoke-super {p0}, Ldef/big;->onDestroy()V

    return-void
.end method

.method public pl(I)V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->dtq:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    const v0, 0x3dcccccd    # 0.1f

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 143
    invoke-direct {p0, p1}, Lcom/mimikko/user/function/skin/b;->pm(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 144
    sget-object p1, Lcom/mimikko/user/function/skin/b;->TAG:Ljava/lang/String;

    const-string v0, "radius had not been change."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 147
    :cond_1
    iput p1, p0, Lcom/mimikko/user/function/skin/b;->dts:I

    .line 148
    iget p1, p0, Lcom/mimikko/user/function/skin/b;->dts:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/skin/-$$Lambda$b$mZ6npJ1D1GBtqtfM-robgTgolXo;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/skin/-$$Lambda$b$mZ6npJ1D1GBtqtfM-robgTgolXo;-><init>(Lcom/mimikko/user/function/skin/b;)V

    .line 149
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 158
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 159
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/user/function/skin/-$$Lambda$b$gyYH_g7lyNliKH2FHJNOfZ5QLww;

    invoke-direct {v0, p0}, Lcom/mimikko/user/function/skin/-$$Lambda$b$gyYH_g7lyNliKH2FHJNOfZ5QLww;-><init>(Lcom/mimikko/user/function/skin/b;)V

    sget-object v1, Lcom/mimikko/user/function/skin/-$$Lambda$b$hnMdtKnzf1WChnx1D324lrYRCSk;->INSTANCE:Lcom/mimikko/user/function/skin/-$$Lambda$b$hnMdtKnzf1WChnx1D324lrYRCSk;

    .line 160
    invoke-virtual {p1, v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public u(Landroid/content/Intent;)V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 196
    invoke-static {p1}, Ldef/bec;->p(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    .line 198
    iget-object v0, p0, Lcom/mimikko/user/function/skin/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {v0}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 199
    invoke-static {p1}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 200
    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/user/function/skin/-$$Lambda$b$n1filDssxs1aDsO-UBvmDysjtG4;

    invoke-direct {v2, v0}, Lcom/mimikko/user/function/skin/-$$Lambda$b$n1filDssxs1aDsO-UBvmDysjtG4;-><init>(Landroid/content/Context;)V

    .line 201
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 202
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 203
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/function/skin/-$$Lambda$b$feAHGSChfFUfDFiqZkoE1bKvuKg;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/user/function/skin/-$$Lambda$b$feAHGSChfFUfDFiqZkoE1bKvuKg;-><init>(Lcom/mimikko/user/function/skin/b;Ljava/lang/String;)V

    sget-object p1, Lcom/mimikko/user/function/skin/-$$Lambda$b$B4GpdB4GlFvwT_4Ji6VEVksYvIU;->INSTANCE:Lcom/mimikko/user/function/skin/-$$Lambda$b$B4GpdB4GlFvwT_4Ji6VEVksYvIU;

    .line 204
    invoke-virtual {v0, v1, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    :cond_0
    return-void
.end method
