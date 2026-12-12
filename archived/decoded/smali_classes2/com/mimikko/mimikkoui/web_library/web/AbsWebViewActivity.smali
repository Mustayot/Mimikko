.class public abstract Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;
.source "AbsWebViewActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BaseWebViewActivity"

.field public static final bOU:Z = true

.field protected static final czU:Ljava/lang/String; = "android"


# instance fields
.field protected bXf:Landroid/widget/ProgressBar;

.field protected das:Lio/reactivex/disposables/CompositeDisposable;

.field protected dbL:Ljava/lang/String;

.field protected dbM:Z

.field protected dbN:Landroid/view/ViewGroup;

.field protected dbO:Landroid/view/ViewGroup;

.field protected mUrl:Ljava/lang/String;

.field protected mWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;-><init>()V

    return-void
.end method

.method private static synthetic A(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "BaseWebViewActivity doubleClickToolbar"

    .line 119
    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static synthetic J(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x2

    .line 338
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {}, Ldef/bgw;->asm()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "mimikko/download"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldef/bgw;->a(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic a(Landroid/app/Dialog;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 332
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private aww()V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 111
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-static {v0}, Ldef/ahz;->af(Landroid/view/View;)Lio/reactivex/Observable;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Observable;->share()Lio/reactivex/Observable;

    move-result-object v0

    .line 112
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v2, v3, v1}, Lio/reactivex/Observable;->debounce(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Observable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->buffer(Lio/reactivex/ObservableSource;)Lio/reactivex/Observable;

    move-result-object v0

    .line 113
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$PtCvb10R6GeASDgSxmhiUlrAxAY;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$PtCvb10R6GeASDgSxmhiUlrAxAY;-><init>(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;)V

    sget-object v2, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$9sUz2x8L65ytOu9h5YGwC13n_yQ;->INSTANCE:Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$9sUz2x8L65ytOu9h5YGwC13n_yQ;

    .line 114
    invoke-virtual {v0, v1, v2}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private static synthetic b(Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 352
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private synthetic b(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 305
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->downloadPicture(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic bk(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 115
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x2

    if-lt p1, v0, :cond_0

    .line 116
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->awy()V

    :cond_0
    return-void
.end method

.method private c(Landroid/content/Intent;Ljava/lang/String;)V
    .locals 7

    const-string v0, "intent://"

    .line 260
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "BaseWebViewActivity compeletIntentWithUrl "

    .line 261
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->log(Ljava/lang/String;)V

    const-string v0, ";"

    .line 262
    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 265
    array-length v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v2

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v4, p2, v1

    const-string v5, "intent://"

    .line 266
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v3, v4

    goto :goto_1

    :cond_0
    const-string v5, "package="

    .line 268
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    const-string v5, "="

    .line 269
    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v6

    invoke-virtual {p1, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_1

    :cond_1
    const-string v5, "scheme="

    .line 270
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v2, "="

    .line 271
    invoke-virtual {v4, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v6

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    if-eqz v2, :cond_4

    if-eqz v3, :cond_4

    const-string p2, "intent"

    .line 275
    invoke-virtual {v3, p2, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 277
    :cond_4
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " compeletIntentWithUrl:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->log(Ljava/lang/String;)V

    .line 278
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    goto :goto_2

    .line 280
    :cond_5
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    :goto_2
    return-void
.end method

.method private synthetic cn(Landroid/view/View;)V
    .locals 0

    .line 188
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->refresh()V

    return-void
.end method

.method private synthetic f(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "BaseWebViewActivity"

    .line 349
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "downloadPicture failure pickUrl="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    sget p1, Lcom/mimikko/mimikkoui/web_library/b$m;->download_picture_tip_failure:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private iS(Ljava/lang/String;)V
    .locals 4

    .line 325
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 327
    invoke-virtual {v0}, Ldef/bfz$a;->atL()Ldef/bfz$a;

    move-result-object v0

    const/4 v1, 0x0

    .line 328
    invoke-virtual {v0, v1}, Ldef/bfz$a;->eJ(Z)Ldef/bfz$a;

    move-result-object v0

    .line 329
    invoke-virtual {v0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object v0

    .line 330
    invoke-static {p1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v1

    sget-object v2, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$NL_uSrXWSK6SWoP-kFc9ZhIjdjA;->INSTANCE:Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$NL_uSrXWSK6SWoP-kFc9ZhIjdjA;

    .line 331
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$-aw_1EAogSigQ03Ciq8nj1pD6WM;

    invoke-direct {v2, v0}, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$-aw_1EAogSigQ03Ciq8nj1pD6WM;-><init>(Landroid/app/Dialog;)V

    .line 332
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->doOnNext(Lio/reactivex/functions/Consumer;)Lio/reactivex/Observable;

    move-result-object v1

    .line 333
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v1

    .line 334
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$ZQg8d5HQxqgo9aoksyZElxR9EHo;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$ZQg8d5HQxqgo9aoksyZElxR9EHo;-><init>(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;)V

    .line 335
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v1

    sget-object v2, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$xKIgRUwVDRT3mhfPWVSMaM7Q6Zo;->INSTANCE:Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$xKIgRUwVDRT3mhfPWVSMaM7Q6Zo;

    .line 337
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v1

    .line 340
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$Nu3cNw73n50j7P71gs_D7kYjnAc;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$Nu3cNw73n50j7P71gs_D7kYjnAc;-><init>(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;)V

    new-instance v3, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$ykPZjV_XE9BwSDk--gUrYOLi7vE;

    invoke-direct {v3, p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$ykPZjV_XE9BwSDk--gUrYOLi7vE;-><init>(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;Ljava/lang/String;)V

    new-instance p1, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$qhjDeePtaInz2PGeFQeeMxtULj8;

    invoke-direct {p1, v0}, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$qhjDeePtaInz2PGeFQeeMxtULj8;-><init>(Landroid/app/Dialog;)V

    .line 341
    invoke-virtual {v1, v2, v3, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Action;)Lio/reactivex/disposables/Disposable;

    move-result-object p1

    .line 354
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->das:Lio/reactivex/disposables/CompositeDisposable;

    if-nez v0, :cond_0

    .line 355
    new-instance v0, Lio/reactivex/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->das:Lio/reactivex/disposables/CompositeDisposable;

    .line 357
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->das:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/disposables/CompositeDisposable;->add(Lio/reactivex/disposables/Disposable;)Z

    return-void
.end method

.method private synthetic iT(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 343
    invoke-static {p0, p1}, Ldef/bgw;->Y(Landroid/content/Context;Ljava/lang/String;)V

    .line 344
    sget v0, Lcom/mimikko/mimikkoui/web_library/b$m;->download_picture_tip_success:I

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 346
    :cond_0
    sget p1, Lcom/mimikko/mimikkoui/web_library/b$m;->download_picture_tip_failure:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private synthetic iU(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 336
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->af(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private static synthetic iV(Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static synthetic lambda$-aw_1EAogSigQ03Ciq8nj1pD6WM(Landroid/app/Dialog;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->a(Landroid/app/Dialog;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$7gdViEJr4EH7tJIyh0vl6clbr2I(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->b(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$9sUz2x8L65ytOu9h5YGwC13n_yQ(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->A(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$NL_uSrXWSK6SWoP-kFc9ZhIjdjA(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->iV(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$Nu3cNw73n50j7P71gs_D7kYjnAc(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->iT(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$PtCvb10R6GeASDgSxmhiUlrAxAY(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->bk(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$Rd52KTFbuy8AE7f5UEaSVF7SOnw(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->cn(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$ZQg8d5HQxqgo9aoksyZElxR9EHo(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->iU(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$qhjDeePtaInz2PGeFQeeMxtULj8(Landroid/app/Dialog;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->b(Landroid/app/Dialog;)V

    return-void
.end method

.method public static synthetic lambda$xKIgRUwVDRT3mhfPWVSMaM7Q6Zo(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->J(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$ykPZjV_XE9BwSDk--gUrYOLi7vE(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->f(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method protected a(Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Exception;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const-string v0, "BaseWebViewActivity"

    .line 291
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public abY()V
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongViewCast"
        }
    .end annotation

    .line 100
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->aww()V

    .line 101
    sget v0, Lcom/mimikko/mimikkoui/web_library/b$i;->progressbar:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->bXf:Landroid/widget/ProgressBar;

    .line 102
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->bXf:Landroid/widget/ProgressBar;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 103
    sget v0, Lcom/mimikko/mimikkoui/web_library/b$i;->webView:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mWebView:Landroid/webkit/WebView;

    .line 104
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->b(Landroid/webkit/WebView;)V

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->e(Landroid/webkit/WebView;)V

    return-void
.end method

.method protected agA()I
    .locals 1

    .line 177
    sget v0, Lcom/mimikko/mimikkoui/web_library/b$l;->include_loading_failed:I

    return v0
.end method

.method protected agC()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public aj(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 248
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 249
    invoke-direct {p0, v0, p2}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->c(Landroid/content/Intent;Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 250
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 251
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    .line 254
    :catch_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "BaseWebViewActivity open url error:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    const/4 p1, 0x0

    return p1
.end method

.method protected avt()V
    .locals 1

    .line 124
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->getSupportActionBar()Landroid/support/v7/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->getSupportActionBar()Landroid/support/v7/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/app/ActionBar;->hide()V

    :cond_0
    return-void
.end method

.method protected awv()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mUrl:Ljava/lang/String;

    return-object v0
.end method

.method protected awx()V
    .locals 1

    .line 130
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->getSupportActionBar()Landroid/support/v7/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 131
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->getSupportActionBar()Landroid/support/v7/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v7/app/ActionBar;->show()V

    :cond_0
    return-void
.end method

.method protected awy()V
    .locals 5

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getScrollY()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mWebView:Landroid/webkit/WebView;

    const-string v1, "scrollY"

    const/4 v2, 0x2

    new-array v2, v2, [I

    iget-object v3, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getScrollY()I

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    const/4 v3, 0x1

    aput v4, v2, v3

    invoke-static {v0, v1, v2}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    .line 140
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public b(ILandroid/view/View$OnClickListener;)V
    .locals 0

    .line 243
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method protected abstract b(Landroid/webkit/WebView;)V
.end method

.method protected abstract canGoBack()Z
.end method

.method public final downloadPicture(Ljava/lang/String;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 313
    iput-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbL:Ljava/lang/String;

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 314
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x7d1

    invoke-static {p0, v1, v0}, Ldef/bhf;->a(Landroid/app/Activity;I[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 317
    sget p1, Lcom/mimikko/mimikkoui/web_library/b$m;->no_sd_write:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 319
    :cond_0
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->iS(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected abstract e(Landroid/webkit/WebView;)V
.end method

.method protected ft(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "BaseWebViewActivity"

    .line 204
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "interceptUrlLoading url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "http"

    .line 205
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "https"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 208
    :cond_0
    invoke-virtual {p0, p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->aj(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method protected abstract goBack()V
.end method

.method protected iP(Ljava/lang/String;)V
    .locals 2

    .line 228
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->awv()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->awv()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 229
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->iQ(Ljava/lang/String;)V

    goto :goto_0

    .line 231
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "receivedTitle url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->awv()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    const/16 p1, -0x64

    .line 232
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->oq(I)V

    :goto_0
    return-void
.end method

.method protected iQ(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method protected iR(Ljava/lang/String;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 301
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 302
    sget v1, Lcom/mimikko/mimikkoui/web_library/b$m;->download_picture_tip_title:I

    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/web_library/b$m;->download_picture_tip:I

    .line 303
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nO(I)Ldef/bfz$a;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$7gdViEJr4EH7tJIyh0vl6clbr2I;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$7gdViEJr4EH7tJIyh0vl6clbr2I;-><init>(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;Ljava/lang/String;)V

    const p1, 0x104000a

    .line 304
    invoke-virtual {v0, p1, v1}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/web_library/b$m;->cancel:I

    const/4 v1, 0x0

    .line 307
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 308
    invoke-virtual {p1}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p1

    .line 309
    invoke-virtual {p1}, Ldef/bfz;->show()V

    return-void
.end method

.method protected kZ(I)V
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->bXf:Landroid/widget/ProgressBar;

    if-nez v0, :cond_0

    return-void

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->bXf:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    const/16 v0, 0x64

    if-ne p1, v0, :cond_1

    const-string p1, "loading url complete  ==> title:"

    .line 220
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->log(Ljava/lang/String;)V

    .line 221
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->bXf:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method protected loadUrl(Ljava/lang/String;)V
    .locals 1

    .line 158
    iput-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mUrl:Ljava/lang/String;

    const/4 p1, 0x0

    .line 159
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbM:Z

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 161
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->bXf:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 162
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbO:Landroid/view/ViewGroup;

    if-eqz p1, :cond_0

    .line 163
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbO:Landroid/view/ViewGroup;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method protected log(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "BaseWebViewActivity"

    .line 286
    invoke-static {v0, p1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 169
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 170
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->goBack()V

    goto :goto_0

    .line 172
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 61
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 62
    invoke-static {p0}, Ldef/bhm;->ac(Landroid/app/Activity;)V

    .line 63
    sget p1, Lcom/mimikko/mimikkoui/web_library/b$i;->web_container:I

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbN:Landroid/view/ViewGroup;

    .line 64
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->agC()Z

    move-result p1

    if-nez p1, :cond_0

    .line 65
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbN:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 66
    invoke-static {p0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v0

    .line 67
    invoke-static {p0}, Ldef/bhm;->gu(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 69
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->abY()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->das:Lio/reactivex/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->das:Lio/reactivex/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/disposables/CompositeDisposable;->clear()V

    .line 148
    :cond_0
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 153
    invoke-super {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0
    .param p2    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # [I
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 363
    invoke-super {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x7d1

    if-ne p1, p2, :cond_0

    .line 365
    invoke-static {p3}, Ldef/bhf;->o([I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 366
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbL:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->iS(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected oq(I)V
    .locals 2

    .line 181
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->agA()I

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 185
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbO:Landroid/view/ViewGroup;

    if-nez v0, :cond_1

    .line 186
    sget v0, Lcom/mimikko/mimikkoui/web_library/b$i;->error_load_container:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbO:Landroid/view/ViewGroup;

    .line 187
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 188
    sget v0, Lcom/mimikko/mimikkoui/web_library/b$i;->error_btn:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$Rd52KTFbuy8AE7f5UEaSVF7SOnw;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/web_library/web/-$$Lambda$AbsWebViewActivity$Rd52KTFbuy8AE7f5UEaSVF7SOnw;-><init>(Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 189
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbO:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 191
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbO:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 192
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mWebView:Landroid/webkit/WebView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 193
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->bXf:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 194
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->agC()Z

    move-result p1

    if-nez p1, :cond_2

    .line 195
    iget-object p1, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->dbN:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 196
    invoke-static {p0}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v0

    .line 197
    invoke-static {p0}, Ldef/bhm;->gu(Landroid/content/Context;)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 198
    sget p1, Lcom/mimikko/mimikkoui/web_library/b$f;->colorPrimary:I

    invoke-static {p0, p1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->or(I)V

    :cond_2
    return-void
.end method

.method protected or(I)V
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->cvU:Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/widget/MToolbar;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method protected refresh()V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->mUrl:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/web_library/web/AbsWebViewActivity;->loadUrl(Ljava/lang/String;)V

    return-void
.end method
