.class Lcom/mimikko/servant/function/choose/b$a;
.super Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;
.source "ServantChoosePresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/function/choose/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic dgq:Lcom/mimikko/servant/function/choose/b;


# direct methods
.method private constructor <init>(Lcom/mimikko/servant/function/choose/b;)V
    .locals 0

    .line 338
    iput-object p1, p0, Lcom/mimikko/servant/function/choose/b$a;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/servant/function/choose/b;Lcom/mimikko/servant/function/choose/b$1;)V
    .locals 0

    .line 338
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/choose/b$a;-><init>(Lcom/mimikko/servant/function/choose/b;)V

    return-void
.end method

.method private static synthetic a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Lcom/mimikko/servant/beans/ServantFileAction;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 346
    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayG()Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Lcom/mimikko/servant/beans/ServantFileAction;

    return-object p0
.end method

.method private a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 2

    .line 352
    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->DOWNLOAD:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayC()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 353
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/choose/b$a;->b(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V

    goto :goto_0

    .line 354
    :cond_0
    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->UNZIP:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayC()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 355
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/choose/b$a;->c(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static synthetic a(Lcom/mimikko/servant/beans/ServantFileAction;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "servant"

    .line 347
    invoke-virtual {p0}, Lcom/mimikko/servant/beans/ServantFileAction;->getHandler()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private b(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 3

    .line 360
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object p1

    .line 361
    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PROGRESS:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PAUSE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ERROR:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-eq p1, v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 365
    iget-object v1, p0, Lcom/mimikko/servant/function/choose/b$a;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getServantId()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Lcom/mimikko/servant/function/choose/b;->a(Lcom/mimikko/servant/function/choose/b;Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantItemModel;

    move-result-object p3

    if-nez p3, :cond_1

    return-void

    .line 369
    :cond_1
    sget-object v1, Lcom/mimikko/servant/function/choose/b$4;->dfZ:[I

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 p1, 0x6

    .line 383
    invoke-virtual {p3, p1}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    goto :goto_1

    :pswitch_1
    const/4 p1, 0x5

    .line 379
    invoke-virtual {p3, p1}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    goto :goto_1

    .line 371
    :pswitch_2
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantItemModel;->getStatus()I

    move-result p1

    const/4 v2, 0x4

    if-eq p1, v2, :cond_2

    .line 372
    invoke-virtual {p3, v2}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    .line 373
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/mimikko/servant/beans/ServantItemModel;->setResource(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_3

    .line 389
    iget-object p1, p0, Lcom/mimikko/servant/function/choose/b$a;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/choose/b;->c(Lcom/mimikko/servant/function/choose/b;)V

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static synthetic b(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 345
    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayG()Landroid/os/Parcelable;

    move-result-object p0

    instance-of p0, p0, Lcom/mimikko/servant/beans/ServantFileAction;

    return p0
.end method

.method private c(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 2

    .line 394
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object p1

    .line 395
    sget-object p2, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PROGRESS:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-eq p1, p2, :cond_0

    sget-object p2, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->PAUSE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-eq p1, p2, :cond_0

    sget-object p2, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ERROR:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-eq p1, p2, :cond_0

    sget-object p2, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->COMPLETE:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    if-eq p1, p2, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x0

    .line 399
    iget-object v0, p0, Lcom/mimikko/servant/function/choose/b$a;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getServantId()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Lcom/mimikko/servant/function/choose/b;->a(Lcom/mimikko/servant/function/choose/b;Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantItemModel;

    move-result-object p3

    if-nez p3, :cond_1

    return-void

    .line 403
    :cond_1
    sget-object v0, Lcom/mimikko/servant/function/choose/b$4;->dfZ:[I

    invoke-virtual {p1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/16 p1, 0xa

    .line 416
    invoke-virtual {p3, p1}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    goto :goto_1

    :pswitch_1
    const/16 p1, 0x9

    .line 412
    invoke-virtual {p3, p1}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    goto :goto_1

    .line 405
    :pswitch_2
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantItemModel;->getStatus()I

    move-result p1

    const/16 v1, 0x8

    if-eq p1, v1, :cond_2

    .line 406
    invoke-virtual {p3, v1}, Lcom/mimikko/servant/beans/ServantItemModel;->setStatus(I)V

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_3

    .line 422
    iget-object p1, p0, Lcom/mimikko/servant/function/choose/b$a;->dgq:Lcom/mimikko/servant/function/choose/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/choose/b;->c(Lcom/mimikko/servant/function/choose/b;)V

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static synthetic c(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 344
    sget-object v0, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getTag()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private synthetic d(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 348
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/choose/b$a;->a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V

    return-void
.end method

.method public static synthetic lambda$1dlokrcQvzm6WlFSgFCiHaAmtsI(Lcom/mimikko/servant/beans/ServantFileAction;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/choose/b$a;->a(Lcom/mimikko/servant/beans/ServantFileAction;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$5It9VB6wGOHK1W4M-EunO9GUm1w(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/choose/b$a;->b(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$643ZUc9EVak-Vx4xM_7MklCZCs4(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/choose/b$a;->c(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$C_8qFDuKB4I1XcG5y1pfHGUINh0(Lcom/mimikko/servant/function/choose/b$a;Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/function/choose/b$a;->d(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V

    return-void
.end method

.method public static synthetic lambda$lk5ne04n8Cc-2GqMmD7pR24HF3s(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Lcom/mimikko/servant/beans/ServantFileAction;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/servant/function/choose/b$a;->a(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)Lcom/mimikko/servant/beans/ServantFileAction;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 2

    .line 342
    invoke-static {p2}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v0

    .line 343
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$643ZUc9EVak-Vx4xM_7MklCZCs4;->INSTANCE:Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$643ZUc9EVak-Vx4xM_7MklCZCs4;

    .line 344
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$5It9VB6wGOHK1W4M-EunO9GUm1w;->INSTANCE:Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$5It9VB6wGOHK1W4M-EunO9GUm1w;

    .line 345
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$lk5ne04n8Cc-2GqMmD7pR24HF3s;->INSTANCE:Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$lk5ne04n8Cc-2GqMmD7pR24HF3s;

    .line 346
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$1dlokrcQvzm6WlFSgFCiHaAmtsI;->INSTANCE:Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$1dlokrcQvzm6WlFSgFCiHaAmtsI;

    .line 347
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$C_8qFDuKB4I1XcG5y1pfHGUINh0;

    invoke-direct {v1, p0, p1, p2}, Lcom/mimikko/servant/function/choose/-$$Lambda$b$a$C_8qFDuKB4I1XcG5y1pfHGUINh0;-><init>(Lcom/mimikko/servant/function/choose/b$a;Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V

    sget-object p1, Lcom/mimikko/servant/function/choose/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Lcom/mimikko/servant/function/choose/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 348
    invoke-virtual {v0, v1, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method
