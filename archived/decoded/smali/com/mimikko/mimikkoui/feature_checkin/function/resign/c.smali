.class public Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;
.super Ldef/big;
.source "ReplenishSignPresenter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;",
        ">;",
        "Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$a;"
    }
.end annotation


# static fields
.field private static final bWE:I = 0x7

.field public static final bWG:Ljava/lang/String; = "M\u6708d\u65e5"


# instance fields
.field private bWF:I

.field private bWH:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;",
            ">;"
        }
    .end annotation
.end field

.field private bWI:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;",
            ">;>;"
        }
    .end annotation
.end field

.field private bWh:Ldef/awc;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Ldef/big;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWF:I

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;I)I
    .locals 0

    .line 32
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWF:I

    return p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Lio/reactivex/disposables/CompositeDisposable;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWK:Lio/reactivex/disposables/CompositeDisposable;

    return-object p0
.end method

.method private a(Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;)Ljava/lang/String;
    .locals 3

    .line 154
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 155
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->getSignDate()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bgs;->ie(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 156
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\u5e74"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\u6708"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;)Ljava/lang/String;
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->a(Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->ai(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Lio/reactivex/Observable;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->e(Lio/reactivex/Observable;)V

    return-void
.end method

.method private acl()V
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/awc;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/awc;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWh:Ldef/awc;

    .line 81
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->acn()V

    .line 82
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->acm()V

    .line 85
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWh:Ldef/awc;

    invoke-interface {v0}, Ldef/awc;->acT()Lio/reactivex/Observable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->d(Lio/reactivex/Observable;)V

    return-void
.end method

.method private acm()V
    .locals 2

    .line 100
    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$1;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$1;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWH:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private acn()V
    .locals 2

    .line 126
    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c$2;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWI:Lcom/mimikko/common/network/c;

    return-void
.end method

.method private ai(Ljava/util/List;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;",
            ">;"
        }
    .end annotation

    .line 160
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x7

    if-ge v1, v2, :cond_1

    .line 162
    new-instance v2, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;

    invoke-direct {v2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;-><init>()V

    .line 163
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;

    .line 164
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->getSignDate()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldef/bgs;->ie(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v4

    .line 165
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    .line 166
    invoke-virtual {v5, v4}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 167
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;

    invoke-virtual {v4}, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->getReward()I

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    .line 168
    invoke-virtual {v2, v4}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->setSign(Z)V

    .line 170
    :cond_0
    invoke-virtual {v3}, Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;->getSignDate()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->setSignDate(Ljava/lang/String;)V

    .line 171
    invoke-direct {p0, v5}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->c(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->setSignWeek(Ljava/lang/String;)V

    .line 172
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x5

    invoke-virtual {v5, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->setSignDay(Ljava/lang/String;)V

    .line 173
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 175
    :cond_1
    iget p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWF:I

    invoke-direct {p0, v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->g(Ljava/util/List;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private synthetic aj(Ljava/util/List;)V
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->ach()V

    .line 70
    new-instance v0, Lcom/google/gson/e;

    invoke-direct {v0}, Lcom/google/gson/e;-><init>()V

    invoke-virtual {v0, p1}, Lcom/google/gson/e;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "application/json; charset=utf-8"

    .line 71
    invoke-static {v1}, Lokhttp3/x;->oN(Ljava/lang/String;)Lokhttp3/x;

    move-result-object v1

    invoke-static {v1, v0}, Lokhttp3/ac;->create(Lokhttp3/x;Ljava/lang/String;)Lokhttp3/ac;

    move-result-object v0

    .line 72
    iget v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWF:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr v1, p1

    iput v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWF:I

    .line 73
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWh:Ldef/awc;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ldef/awc;->a(Lokhttp3/ac;Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->e(Lio/reactivex/Observable;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/awc;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWh:Ldef/awc;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)I
    .locals 0

    .line 32
    iget p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWF:I

    return p0
.end method

.method private c(Ljava/util/Calendar;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    const/4 v1, 0x7

    .line 196
    invoke-virtual {p1, v1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v0, "\u516d"

    goto :goto_0

    :pswitch_1
    const-string v0, "\u4e94"

    goto :goto_0

    :pswitch_2
    const-string v0, "\u56db"

    goto :goto_0

    :pswitch_3
    const-string v0, "\u4e09"

    goto :goto_0

    :pswitch_4
    const-string v0, "\u4e8c"

    goto :goto_0

    :pswitch_5
    const-string v0, "\u4e00"

    goto :goto_0

    :pswitch_6
    const-string v0, "\u65e5"

    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/bij;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private d(Lio/reactivex/Observable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;",
            ">;>;)V"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWH:Lcom/mimikko/common/network/c;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->agL()Ldef/bnu;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/bij;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private e(Lio/reactivex/Observable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/Observable<",
            "Lcom/mimikko/common/bean/d<",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;",
            ">;>;>;)V"
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWI:Lcom/mimikko/common/network/c;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->agL()Ldef/bnu;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/bij;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/bij;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private g(Ljava/util/List;I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;",
            ">;I)",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;",
            ">;"
        }
    .end annotation

    .line 179
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p2, :cond_2

    const/4 v0, 0x6

    :goto_0
    if-ltz v0, :cond_2

    if-gtz p2, :cond_0

    goto :goto_1

    .line 184
    :cond_0
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;

    .line 185
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isSign()Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x1

    .line 186
    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->setReplenishDate(Z)V

    add-int/lit8 p2, p2, -0x1

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object p1
.end method

.method static synthetic h(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;)Ldef/bij;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    return-object p0
.end method

.method public static synthetic lambda$h6j6904nqd5n_b7BDcuZse4mcs4(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->aj(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public f(Ljava/util/List;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;",
            ">;I)V"
        }
    .end annotation

    .line 53
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;

    if-eqz p1, :cond_3

    .line 54
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isSign()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_1

    .line 58
    :cond_0
    iget p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->bWF:I

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->isReplenishDate()Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    .line 63
    :cond_1
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 65
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->getSignDate()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/RelenishDataBean;->getSignDate()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldef/bgs;->ie(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    const-string v1, "M\u6708d\u65e5"

    .line 67
    invoke-static {p1, v1}, Ldef/bgs;->a(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 68
    new-instance p1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/-$$Lambda$c$h6j6904nqd5n_b7BDcuZse4mcs4;

    invoke-direct {p1, p0, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/-$$Lambda$c$h6j6904nqd5n_b7BDcuZse4mcs4;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;Ljava/util/List;)V

    .line 75
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    const-string v1, " "

    invoke-static {v1, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->a(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 59
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->cWJ:Ldef/bij;

    check-cast p2, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;

    invoke-interface {p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v0, Ldef/auu$m;->msg_not_resign_card:I

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/b$b;->fB(Ljava/lang/String;)V

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public init()V
    .locals 0

    .line 48
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resign/c;->acl()V

    return-void
.end method
