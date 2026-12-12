.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;
.super Ljava/lang/Object;
.source "GreetingHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GreetingHelper"

.field private static final cxe:Ljava/lang/String; = "midnightkey"

.field private static final cxf:Ljava/lang/String; = "earlymorningkey"

.field private static final cxg:Ljava/lang/String; = "morningKey"

.field private static final cxh:Ljava/lang/String; = "middaykey"

.field private static final cxi:Ljava/lang/String; = "afternoonkey"

.field private static final cxj:Ljava/lang/String; = "duskkey"

.field private static final cxk:Ljava/lang/String; = "eveningkey"

.field public static final cxl:Ljava/lang/String; = "day_key"

.field private static final cxm:I = 0x0

.field private static final cxn:I = 0x1

.field private static final cxo:I = 0x2

.field private static final cxp:I = 0x3

.field private static final cxq:I = 0x4

.field private static final cxr:I = 0x5

.field private static final cxs:I = 0x6


# instance fields
.field private cxt:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;",
            ">;"
        }
    .end annotation
.end field

.field private cxu:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxt:Ljava/util/ArrayList;

    .line 52
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxu:Landroid/util/SparseArray;

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->mContext:Landroid/content/Context;

    .line 57
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxu:Landroid/util/SparseArray;

    const-string v0, "midnightkey"

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 58
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxu:Landroid/util/SparseArray;

    const-string v0, "earlymorningkey"

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 59
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxu:Landroid/util/SparseArray;

    const-string v0, "morningKey"

    const/4 v1, 0x2

    invoke-virtual {p1, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 60
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxu:Landroid/util/SparseArray;

    const-string v0, "middaykey"

    const/4 v1, 0x3

    invoke-virtual {p1, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 61
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxu:Landroid/util/SparseArray;

    const-string v0, "afternoonkey"

    const/4 v1, 0x4

    invoke-virtual {p1, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 62
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxu:Landroid/util/SparseArray;

    const-string v0, "duskkey"

    const/4 v1, 0x5

    invoke-virtual {p1, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 63
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxu:Landroid/util/SparseArray;

    const-string v0, "eveningkey"

    const/4 v1, 0x6

    invoke-virtual {p1, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private static synthetic a(Landroid/content/Context;Ljava/lang/Integer;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const-class v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;

    .line 70
    invoke-static {p0, p1, v0}, Lcom/mimikko/common/utils/g;->b(Landroid/content/Context;ILjava/lang/Class;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic a(Ljava/lang/Runnable;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxt:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxt:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    if-eqz p1, :cond_0

    .line 77
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method private static synthetic a(ILcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getStartTime()I

    move-result v0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getEndTime()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ge v0, v1, :cond_1

    .line 89
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getStartTime()I

    move-result v0

    if-lt p0, v0, :cond_0

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getEndTime()I

    move-result p1

    if-ge p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2

    .line 91
    :cond_1
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getStartTime()I

    move-result v0

    if-ge p0, v0, :cond_3

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getEndTime()I

    move-result p1

    if-ge p0, p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :cond_3
    :goto_1
    return v2
.end method

.method private anQ()Landroid/content/SharedPreferences;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private bB(II)V
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxu:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 136
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p2, "GreetingHelper"

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "putTypeIndex not corret type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 140
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->anQ()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static synthetic lambda$54RS-pxtPZ42EaZNVJ3Rk3S8pNw(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;Ljava/lang/Runnable;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->a(Ljava/lang/Runnable;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$cmrUBaCGTp4DmBTIubKQYMl1dDM(ILcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->a(ILcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$elCEI_X6chLmNt1lWfWFFOWg3XY(Landroid/content/Context;Ljava/lang/Integer;)Ljava/util/List;
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->a(Landroid/content/Context;Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$spcLq4sgulQOLKI7jnr_RCwaUTc(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->r(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static synthetic r(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "GreetingHelper"

    .line 79
    invoke-static {v0, p0}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public B(Ljava/lang/Runnable;)V
    .locals 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 69
    sget v1, Ldef/bak$n;->greeting:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$elCEI_X6chLmNt1lWfWFFOWg3XY;

    invoke-direct {v2, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$elCEI_X6chLmNt1lWfWFFOWg3XY;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 71
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    .line 72
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$54RS-pxtPZ42EaZNVJ3Rk3S8pNw;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$54RS-pxtPZ42EaZNVJ3Rk3S8pNw;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;Ljava/lang/Runnable;)V

    sget-object p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$spcLq4sgulQOLKI7jnr_RCwaUTc;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$spcLq4sgulQOLKI7jnr_RCwaUTc;

    .line 73
    invoke-virtual {v0, v1, p1}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;)Ljava/lang/String;
    .locals 4
    .param p1    # Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 103
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getType()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->mc(I)I

    move-result v0

    .line 104
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getContent()Ljava/util/List;

    move-result-object v1

    .line 105
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 107
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    const/4 p1, 0x0

    .line 108
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 110
    :cond_1
    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    .line 113
    :cond_2
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getContent()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    if-eq v3, v0, :cond_2

    .line 115
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    rem-int/2addr v3, v0

    .line 116
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;->getType()I

    move-result p1

    invoke-direct {p0, p1, v3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->bB(II)V

    .line 117
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public mb(I)Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;
    .locals 4

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxt:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 86
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxt:Ljava/util/ArrayList;

    invoke-static {v0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$cmrUBaCGTp4DmBTIubKQYMl1dDM;

    invoke-direct {v2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$cmrUBaCGTp4DmBTIubKQYMl1dDM;-><init>(I)V

    .line 87
    invoke-virtual {v0, v2}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    .line 93
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->blockingFirst(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/beans/GreetingModel;

    if-nez v0, :cond_1

    const-string v0, "GreetingHelper"

    .line 95
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "findGreetingString not find greetingModel hour="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_1
    return-object v0
.end method

.method public mc(I)I
    .locals 3

    .line 125
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->cxu:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 126
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "GreetingHelper"

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getTypeIndex not corret type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1

    .line 130
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->anQ()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 131
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method
