.class public Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "WallpaperPickerActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/wallpaper/picker"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "WallpaperPickerActivity"


# instance fields
.field public dwE:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/wallpaper/beans/Wallpaper;",
            ">;"
        }
    .end annotation
.end field

.field private dwF:Lcom/mimikko/wallpaper/view/PickerRecycleView;

.field private dwG:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

.field private dwH:Landroid/widget/TextView;

.field private dwI:Lcom/tbruyelle/rxpermissions2/b;

.field private dwJ:Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;

.field private dwK:Z

.field private dwL:Z

.field private dwM:[I

.field private dwN:[I

.field private dwO:I

.field private dwP:Lio/reactivex/disposables/Disposable;

.field private dwQ:Lio/reactivex/disposables/Disposable;

.field private dwR:Lio/reactivex/disposables/Disposable;

.field private dwS:Lio/reactivex/disposables/Disposable;

.field private dwT:Lio/reactivex/disposables/Disposable;

.field private dwU:Lio/reactivex/disposables/Disposable;

.field private dwV:Lio/reactivex/disposables/Disposable;

.field private dwW:Lio/reactivex/disposables/CompositeDisposable;

.field private handler:Landroid/os/Handler;

.field public position:I
    .annotation build Ldef/fc;
        name = "position"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 56
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    const/4 v0, 0x3

    .line 72
    new-array v1, v0, [I

    sget v2, Ldef/bmh$p;->wallpaper_downloading_1:I

    const/4 v3, 0x0

    aput v2, v1, v3

    sget v2, Ldef/bmh$p;->wallpaper_downloading_2:I

    const/4 v4, 0x1

    aput v2, v1, v4

    sget v2, Ldef/bmh$p;->wallpaper_downloading_3:I

    const/4 v5, 0x2

    aput v2, v1, v5

    iput-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwM:[I

    .line 73
    new-array v0, v0, [I

    sget v1, Ldef/bmh$p;->wallpaper_setting_1:I

    aput v1, v0, v3

    sget v1, Ldef/bmh$p;->wallpaper_setting_2:I

    aput v1, v0, v4

    sget v1, Ldef/bmh$p;->wallpaper_setting_3:I

    aput v1, v0, v5

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwN:[I

    .line 78
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    return-void
.end method

.method private synthetic I(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 286
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Ldef/bmh$p;->setting_failed:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private J(Ljava/lang/String;I)V
    .locals 3

    .line 323
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwP:Lio/reactivex/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/disposables/Disposable;->dispose()V

    .line 324
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwH:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwH:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 326
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$ulZ4bT9jIvg3oHA2DQ-SCdNDEjY;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$ulZ4bT9jIvg3oHA2DQ-SCdNDEjY;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    int-to-long v1, p2

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private synthetic J(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 213
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Ldef/bmh$p;->dowload_failed:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private synthetic a(Landroid/support/v7/widget/RecyclerView;Landroid/view/View;I)V
    .locals 0

    .line 289
    iput p3, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->position:I

    .line 290
    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->aDj()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/String;Z)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->r(Ljava/lang/String;Z)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/wallpaper/beans/Wallpaper;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "WallpaperPickerActivity"

    const-string v1, "---RxView.clicks  subscribe---"

    .line 224
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    iget-boolean v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwK:Z

    const-wide/16 v1, 0x64

    if-nez v0, :cond_0

    .line 226
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v1, v2, v0}, Lio/reactivex/Observable;->interval(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object v0

    .line 227
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$AwHajQWW6qBgCjdNXeCq2IyiyEY;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$AwHajQWW6qBgCjdNXeCq2IyiyEY;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 228
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwP:Lio/reactivex/disposables/Disposable;

    .line 235
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwP:Lio/reactivex/disposables/Disposable;

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 236
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bmo;->a(Landroid/content/Context;Lcom/mimikko/wallpaper/beans/Wallpaper;)Lio/reactivex/Observable;

    move-result-object p1

    .line 237
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$meYma43csmmVp3z9YJpwRG4OW7M;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$meYma43csmmVp3z9YJpwRG4OW7M;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 238
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->doOnNext(Lio/reactivex/functions/Consumer;)Lio/reactivex/Observable;

    move-result-object p1

    .line 244
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$3;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$3;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 245
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    goto :goto_0

    .line 267
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/Wallpaper;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Ldef/bmo;->hx(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldef/bgw;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldef/bgw;->hw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 268
    sget p1, Ldef/bmh$p;->success_setting:I

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x3e8

    invoke-direct {p0, p1, v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->J(Ljava/lang/String;I)V

    return-void

    .line 271
    :cond_1
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v1, v2, v0}, Lio/reactivex/Observable;->interval(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object v0

    .line 272
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$LIA25W5FqQO9QAlmFFnGToDBJjY;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$LIA25W5FqQO9QAlmFFnGToDBJjY;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 273
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwP:Lio/reactivex/disposables/Disposable;

    .line 280
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwP:Lio/reactivex/disposables/Disposable;

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 281
    invoke-static {p1}, Ldef/bmo;->e(Lcom/mimikko/wallpaper/beans/Wallpaper;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p1

    .line 282
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$E7EPblDZi54gC22i55RDe7ExzpU;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$E7EPblDZi54gC22i55RDe7ExzpU;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 283
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwV:Lio/reactivex/disposables/Disposable;

    .line 284
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwV:Lio/reactivex/disposables/Disposable;

    invoke-virtual {p1, v0}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    :goto_0
    return-void
.end method

.method private synthetic a(Ljava/lang/String;Lio/reactivex/ObservableEmitter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ldef/bgw;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldef/bgw;->hw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".webp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 332
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ldef/bgw;->ga(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "wallpapers"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 333
    invoke-static {v1}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 334
    invoke-static {p0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v1

    .line 335
    invoke-static {p0}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v2

    .line 336
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1, v1, v2}, Ldef/bgq;->b(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 338
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 339
    invoke-static {p0}, Ldef/bgw;->ga(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "wallpapers"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->WEBP:Landroid/graphics/Bitmap$CompressFormat;

    .line 338
    invoke-static {p1, v1, v0, v2}, Ldef/bgw;->a(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap$CompressFormat;)Ljava/lang/String;

    move-result-object p1

    .line 341
    invoke-interface {p2, p1}, Lio/reactivex/ObservableEmitter;->onNext(Ljava/lang/Object;)V

    goto :goto_0

    .line 343
    :cond_0
    invoke-interface {p2, v1}, Lio/reactivex/ObservableEmitter;->onNext(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Z)Z
    .locals 0

    .line 56
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwL:Z

    return p1
.end method

.method private aDj()V
    .locals 2

    .line 372
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwJ:Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;

    iget v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->position:I

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/wallpaper/beans/Wallpaper;

    if-eqz v0, :cond_1

    .line 374
    invoke-static {v0}, Ldef/bmo;->e(Lcom/mimikko/wallpaper/beans/Wallpaper;)Ljava/lang/String;

    move-result-object v0

    .line 375
    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwK:Z

    .line 377
    :try_start_0
    sget v0, Ldef/bmh$i;->download_picker_textview:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwK:Z

    if-eqz v1, :cond_0

    sget v1, Ldef/bmh$p;->wallpaper_downloaded:I

    :goto_0
    invoke-virtual {p0, v1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_0
    sget v1, Ldef/bmh$p;->wallpaper_download:I

    goto :goto_0

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 378
    sget v0, Ldef/bmh$i;->download_picker_textview:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwK:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const-string v0, "WallpaperPickerActivity"

    const-string v1, "pls don\'t close list when scroll!!!"

    .line 380
    invoke-static {v0, v1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_2
    return-void
.end method

.method private synthetic aDk()V
    .locals 2

    .line 326
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwH:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private synthetic aT(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 152
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwF:Lcom/mimikko/wallpaper/view/PickerRecycleView;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/view/PickerRecycleView;->getScrollState()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private static synthetic av(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 346
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic b(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)Landroid/widget/TextView;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwH:Landroid/widget/TextView;

    return-object p0
.end method

.method private synthetic b(Lcom/mimikko/wallpaper/beans/Wallpaper;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 176
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x64

    invoke-static {v1, v2, v0}, Lio/reactivex/Observable;->interval(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object v0

    .line 177
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$uNHBgu_QYZY3mRSZr_Hu70Qkn0A;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$uNHBgu_QYZY3mRSZr_Hu70Qkn0A;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 178
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwP:Lio/reactivex/disposables/Disposable;

    .line 184
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwP:Lio/reactivex/disposables/Disposable;

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 185
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/bmo;->a(Landroid/content/Context;Lcom/mimikko/wallpaper/beans/Wallpaper;)Lio/reactivex/Observable;

    move-result-object v0

    .line 186
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$2;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Lcom/mimikko/wallpaper/beans/Wallpaper;)V

    .line 187
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/Observer;)V

    return-void
.end method

.method private synthetic b(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 307
    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->aDj()V

    if-eqz p1, :cond_1

    .line 309
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/16 p2, 0x1f4

    if-eqz p1, :cond_0

    const-string p1, "WallpaperPickerActivity"

    const-string p3, "---download_failed ---"

    .line 310
    invoke-static {p1, p3}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    sget p1, Ldef/bmh$p;->download_failed_short_tip:I

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->J(Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    const-string p1, "WallpaperPickerActivity"

    const-string p3, "---download_success_to ---"

    .line 313
    invoke-static {p1, p3}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget p3, Ldef/bmh$p;->download_success_to:I

    invoke-virtual {p0, p3}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "mimikko/wallpapers"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->J(Ljava/lang/String;I)V

    .line 317
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwJ:Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;

    iget p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->position:I

    invoke-virtual {p1, p2}, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->notifyItemChanged(I)V

    return-void
.end method

.method private synthetic bk(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 219
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwF:Lcom/mimikko/wallpaper/view/PickerRecycleView;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/view/PickerRecycleView;->getScrollState()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private synthetic bl(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 171
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwF:Lcom/mimikko/wallpaper/view/PickerRecycleView;

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/view/PickerRecycleView;->getScrollState()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private synthetic c(Lcom/mimikko/wallpaper/beans/Wallpaper;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 157
    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/Wallpaper;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bmo;->lP(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldef/bgw;->ii(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 158
    sget p1, Ldef/bmh$i;->download_picker_textview:I

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->kf(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    const/4 p1, 0x1

    .line 159
    iput-boolean p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwL:Z

    return-void

    .line 162
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/share/main"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "imagePath"

    invoke-virtual {p1}, Lcom/mimikko/wallpaper/beans/Wallpaper;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bmo;->lP(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    invoke-virtual {p1, p0}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic c(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)Z
    .locals 0

    .line 56
    iget-boolean p0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwL:Z

    return p0
.end method

.method private synthetic e(Ljava/lang/Long;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p1, "WallpaperPickerActivity"

    const-string v0, "---interval---"

    .line 274
    invoke-static {p1, v0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    iget p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    rem-int/lit8 p1, p1, 0x3

    iput p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    .line 276
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwH:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 277
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwH:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwN:[I

    iget v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 278
    iget p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    return-void
.end method

.method private synthetic f(Ljava/lang/Long;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p1, "WallpaperPickerActivity"

    const-string v0, "---interval---"

    .line 229
    invoke-static {p1, v0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    iget p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    rem-int/lit8 p1, p1, 0x3

    iput p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    .line 231
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwH:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 232
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwH:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwM:[I

    iget v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    iget p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    return-void
.end method

.method private synthetic g(Ljava/lang/Long;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 179
    iget p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    rem-int/lit8 p1, p1, 0x3

    iput p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    .line 180
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwH:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 181
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwH:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwM:[I

    iget v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 182
    iget p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    return-void
.end method

.method private synthetic j(Ljava/lang/Boolean;)Lcom/mimikko/wallpaper/beans/Wallpaper;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 222
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwJ:Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;

    iget v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->position:I

    invoke-virtual {p1, v0}, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/wallpaper/beans/Wallpaper;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private synthetic k(Ljava/lang/Boolean;)Lcom/mimikko/wallpaper/beans/Wallpaper;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 173
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwJ:Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;

    iget v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->position:I

    invoke-virtual {p1, v0}, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/wallpaper/beans/Wallpaper;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private synthetic l(Ljava/lang/Boolean;)Lcom/mimikko/wallpaper/beans/Wallpaper;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 154
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwJ:Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;

    iget v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->position:I

    invoke-virtual {p1, v0}, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/wallpaper/beans/Wallpaper;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private synthetic lI(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "WallpaperPickerActivity"

    const-string v1, "---setAsWallpaper subscribeOn ---"

    .line 350
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    invoke-static {p0}, Ldef/bmo;->hw(Landroid/content/Context;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    .line 354
    invoke-static {p0}, Ldef/bmo;->hx(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 356
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, p1, v3}, Ldef/bmo;->f(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result p1

    const/16 v2, 0x3e8

    if-eqz p1, :cond_2

    if-nez v0, :cond_1

    .line 359
    invoke-static {v1}, Ldef/bgw;->deleteFile(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 360
    invoke-static {p0, v1}, Ldef/bgw;->Y(Landroid/content/Context;Ljava/lang/String;)V

    .line 363
    :cond_1
    sget p1, Ldef/bmh$p;->success_setting:I

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->J(Ljava/lang/String;I)V

    goto :goto_0

    .line 365
    :cond_2
    sget p1, Ldef/bmh$p;->falied_setting:I

    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->J(Ljava/lang/String;I)V

    :goto_0
    return-void
.end method

.method private synthetic lJ(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "WallpaperPickerActivity"

    const-string v1, "---doOnNext ---"

    .line 239
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 241
    invoke-virtual {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->lH(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$6i3QoE9_nFTxe9sI5SVvdsAu63s(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Lcom/mimikko/wallpaper/beans/Wallpaper;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->b(Lcom/mimikko/wallpaper/beans/Wallpaper;)V

    return-void
.end method

.method public static synthetic lambda$AwHajQWW6qBgCjdNXeCq2IyiyEY(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Long;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->f(Ljava/lang/Long;)V

    return-void
.end method

.method public static synthetic lambda$FjqIWMn0jWDamAEWJqbVZLoT_aU(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Lcom/mimikko/wallpaper/beans/Wallpaper;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->a(Lcom/mimikko/wallpaper/beans/Wallpaper;)V

    return-void
.end method

.method public static synthetic lambda$HB8AztmUmQBpiLQFLcz88wAxW5Q(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->bk(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$JBuADQxkfwTzQ_LBQN7LfiXFqFo(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->av(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$LIA25W5FqQO9QAlmFFnGToDBJjY(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Long;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->e(Ljava/lang/Long;)V

    return-void
.end method

.method public static synthetic lambda$LjSHHK3WQ10RKrRHB7JtkIN96mM(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/String;Lio/reactivex/ObservableEmitter;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->a(Ljava/lang/String;Lio/reactivex/ObservableEmitter;)V

    return-void
.end method

.method public static synthetic lambda$MyG3xkLcFZdV0opzmeSEfvZpfSs(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->bl(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$QclsokfXFS80qlI2bfhUMYHP9bk(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Landroid/support/v7/widget/RecyclerView;Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->a(Landroid/support/v7/widget/RecyclerView;Landroid/view/View;I)V

    return-void
.end method

.method public static synthetic lambda$egsoPf1rQZil7YGNvc3daEUWzec(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->J(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$ic-7uMmUAVzMll_r0FSD7O89L6k(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->I(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$kUGuhmSKHo08ZviGsQX3-QWTGQU(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Object;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->aT(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$meYma43csmmVp3z9YJpwRG4OW7M(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->lJ(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$mr5QSARhlYYM6V0N9JFLarsIEBU(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Boolean;)Lcom/mimikko/wallpaper/beans/Wallpaper;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->l(Ljava/lang/Boolean;)Lcom/mimikko/wallpaper/beans/Wallpaper;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$n9EQ38c4Op95RsiO6p4q7iPnZfg(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Lcom/mimikko/wallpaper/beans/Wallpaper;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->c(Lcom/mimikko/wallpaper/beans/Wallpaper;)V

    return-void
.end method

.method public static synthetic lambda$tG7k2yU3GExpK0Wal0nq7InXn9Y(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->lI(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$uNHBgu_QYZY3mRSZr_Hu70Qkn0A(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Long;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->g(Ljava/lang/Long;)V

    return-void
.end method

.method public static synthetic lambda$ulZ4bT9jIvg3oHA2DQ-SCdNDEjY(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->aDk()V

    return-void
.end method

.method public static synthetic lambda$vjSyY2JUtlz9dMK9JomYipp_I_c(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Boolean;)Lcom/mimikko/wallpaper/beans/Wallpaper;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->k(Ljava/lang/Boolean;)Lcom/mimikko/wallpaper/beans/Wallpaper;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$x6n7SXL0N-IgacvGXV2DWXI7ERU(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/Boolean;)Lcom/mimikko/wallpaper/beans/Wallpaper;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->j(Ljava/lang/Boolean;)Lcom/mimikko/wallpaper/beans/Wallpaper;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$zQgRzRoIcsNGN4hdKfhB3gSJSP8(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->b(ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private r(Ljava/lang/String;Z)V
    .locals 2

    const/4 v0, 0x0

    .line 303
    iput v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwO:I

    .line 304
    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    .line 305
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$zQgRzRoIcsNGN4hdKfhB3gSJSP8;

    invoke-direct {v1, p0, p2, p1}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$zQgRzRoIcsNGN4hdKfhB3gSJSP8;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;ZLjava/lang/String;)V

    sget-object p1, Lcom/mimikko/wallpaper/activity/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 306
    invoke-virtual {v0, v1, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwT:Lio/reactivex/disposables/Disposable;

    .line 319
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    iget-object p2, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwT:Lio/reactivex/disposables/Disposable;

    invoke-virtual {p1, p2}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected abX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abY()V
    .locals 2

    .line 98
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->avt()V

    .line 99
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 100
    invoke-static {p0}, Ldef/bhm;->ad(Landroid/app/Activity;)V

    .line 101
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 102
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 103
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    sget v1, Ldef/bmh$f;->wp_navigation_bar_color:I

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 106
    :cond_0
    sget v0, Ldef/bmh$i;->switcher:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mimikko/wallpaper/view/PickerRecycleView;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwF:Lcom/mimikko/wallpaper/view/PickerRecycleView;

    .line 107
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwF:Lcom/mimikko/wallpaper/view/PickerRecycleView;

    iget v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->position:I

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/view/PickerRecycleView;->scrollToPosition(I)V

    .line 108
    new-instance v0, Lcom/tbruyelle/rxpermissions2/b;

    invoke-direct {v0, p0}, Lcom/tbruyelle/rxpermissions2/b;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwI:Lcom/tbruyelle/rxpermissions2/b;

    .line 109
    new-instance v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwG:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    .line 110
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwG:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    new-instance v1, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$a;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$a;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    invoke-virtual {v0, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->a(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$c;)V

    .line 111
    sget v0, Ldef/bmh$i;->hint_text:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwH:Landroid/widget/TextView;

    return-void
.end method

.method public aca()V
    .locals 3

    .line 121
    invoke-virtual {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "data_list"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwE:Ljava/util/ArrayList;

    .line 122
    new-instance v0, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwE:Ljava/util/ArrayList;

    invoke-direct {v0, p0, v1}, Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwJ:Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;

    .line 123
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwF:Lcom/mimikko/wallpaper/view/PickerRecycleView;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwJ:Lcom/mimikko/wallpaper/adapters/WallpaperPickerAdapter;

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/view/PickerRecycleView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 124
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwG:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwF:Lcom/mimikko/wallpaper/view/PickerRecycleView;

    iget v2, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->position:I

    invoke-virtual {v0, v1, v2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->b(Landroid/support/v7/widget/RecyclerView;I)V

    .line 125
    invoke-direct {p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->aDj()V

    .line 126
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->handler:Landroid/os/Handler;

    return-void
.end method

.method public acf()V
    .locals 5

    .line 133
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwF:Lcom/mimikko/wallpaper/view/PickerRecycleView;

    new-instance v1, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$1;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity$1;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/wallpaper/view/PickerRecycleView;->addOnScrollListener(Landroid/support/v7/widget/RecyclerView$OnScrollListener;)V

    .line 149
    sget v0, Ldef/bmh$i;->share_textview:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Ldef/ahz;->af(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1f4

    .line 150
    invoke-virtual {v0, v2, v3, v1}, Lio/reactivex/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object v0

    .line 151
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$kUGuhmSKHo08ZviGsQX3-QWTGQU;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$kUGuhmSKHo08ZviGsQX3-QWTGQU;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 152
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwI:Lcom/tbruyelle/rxpermissions2/b;

    const-string v4, "android.permission.ACCESS_NETWORK_STATE"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 153
    invoke-virtual {v1, v4}, Lcom/tbruyelle/rxpermissions2/b;->o([Ljava/lang/String;)Lio/reactivex/ObservableTransformer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$mr5QSARhlYYM6V0N9JFLarsIEBU;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$mr5QSARhlYYM6V0N9JFLarsIEBU;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 154
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 155
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$n9EQ38c4Op95RsiO6p4q7iPnZfg;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$n9EQ38c4Op95RsiO6p4q7iPnZfg;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    sget-object v4, Lcom/mimikko/wallpaper/activity/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 156
    invoke-virtual {v0, v1, v4}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwQ:Lio/reactivex/disposables/Disposable;

    .line 166
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwQ:Lio/reactivex/disposables/Disposable;

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 168
    sget v0, Ldef/bmh$i;->download_picker_textview:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Ldef/ahz;->af(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 169
    invoke-virtual {v0, v2, v3, v1}, Lio/reactivex/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object v0

    .line 170
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$MyG3xkLcFZdV0opzmeSEfvZpfSs;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$MyG3xkLcFZdV0opzmeSEfvZpfSs;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 171
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwI:Lcom/tbruyelle/rxpermissions2/b;

    const-string v4, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    .line 172
    invoke-virtual {v1, v4}, Lcom/tbruyelle/rxpermissions2/b;->o([Ljava/lang/String;)Lio/reactivex/ObservableTransformer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$vjSyY2JUtlz9dMK9JomYipp_I_c;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$vjSyY2JUtlz9dMK9JomYipp_I_c;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 173
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 174
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$6i3QoE9_nFTxe9sI5SVvdsAu63s;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$6i3QoE9_nFTxe9sI5SVvdsAu63s;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    new-instance v4, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$egsoPf1rQZil7YGNvc3daEUWzec;

    invoke-direct {v4, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$egsoPf1rQZil7YGNvc3daEUWzec;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 175
    invoke-virtual {v0, v1, v4}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwR:Lio/reactivex/disposables/Disposable;

    .line 214
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwR:Lio/reactivex/disposables/Disposable;

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    .line 216
    sget v0, Ldef/bmh$i;->set_wallpaper_textview:I

    invoke-virtual {p0, v0}, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->kf(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Ldef/ahz;->af(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 217
    invoke-virtual {v0, v2, v3, v1}, Lio/reactivex/Observable;->throttleFirst(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object v0

    .line 218
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$HB8AztmUmQBpiLQFLcz88wAxW5Q;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$HB8AztmUmQBpiLQFLcz88wAxW5Q;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 219
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwI:Lcom/tbruyelle/rxpermissions2/b;

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v3, "android.permission.SET_WALLPAPER"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 220
    invoke-virtual {v1, v2}, Lcom/tbruyelle/rxpermissions2/b;->o([Ljava/lang/String;)Lio/reactivex/ObservableTransformer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$x6n7SXL0N-IgacvGXV2DWXI7ERU;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$x6n7SXL0N-IgacvGXV2DWXI7ERU;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 222
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$FjqIWMn0jWDamAEWJqbVZLoT_aU;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$FjqIWMn0jWDamAEWJqbVZLoT_aU;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    new-instance v2, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$ic-7uMmUAVzMll_r0FSD7O89L6k;

    invoke-direct {v2, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$ic-7uMmUAVzMll_r0FSD7O89L6k;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    .line 223
    invoke-virtual {v0, v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwS:Lio/reactivex/disposables/Disposable;

    .line 288
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwG:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$QclsokfXFS80qlI2bfhUMYHP9bk;

    invoke-direct {v1, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$QclsokfXFS80qlI2bfhUMYHP9bk;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    invoke-virtual {v0, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->a(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;)V

    .line 292
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    iget-object v1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwS:Lio/reactivex/disposables/Disposable;

    invoke-virtual {v0, v1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method protected avs()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 83
    sget v0, Ldef/bmh$l;->activity_wallpaper_picker:I

    return v0
.end method

.method public lH(Ljava/lang/String;)V
    .locals 2

    .line 330
    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$LjSHHK3WQ10RKrRHB7JtkIN96mM;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$LjSHHK3WQ10RKrRHB7JtkIN96mM;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;Ljava/lang/String;)V

    invoke-static {v0}, Lio/reactivex/Observable;->create(Lio/reactivex/ObservableOnSubscribe;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$JBuADQxkfwTzQ_LBQN7LfiXFqFo;

    invoke-direct {v1, p1}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$JBuADQxkfwTzQ_LBQN7LfiXFqFo;-><init>(Ljava/lang/String;)V

    .line 346
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p1

    .line 347
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    .line 348
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p1

    new-instance v0, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$tG7k2yU3GExpK0Wal0nq7InXn9Y;

    invoke-direct {v0, p0}, Lcom/mimikko/wallpaper/activity/-$$Lambda$WallpaperPickerActivity$tG7k2yU3GExpK0Wal0nq7InXn9Y;-><init>(Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;)V

    sget-object v1, Lcom/mimikko/wallpaper/activity/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Lcom/mimikko/wallpaper/activity/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 349
    invoke-virtual {p1, v0, v1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwU:Lio/reactivex/disposables/Disposable;

    .line 368
    iget-object p1, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwU:Lio/reactivex/disposables/Disposable;

    invoke-virtual {p1, v0}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 298
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;->onDestroy()V

    .line 299
    iget-object v0, p0, Lcom/mimikko/wallpaper/activity/WallpaperPickerActivity;->dwW:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    return-void
.end method
