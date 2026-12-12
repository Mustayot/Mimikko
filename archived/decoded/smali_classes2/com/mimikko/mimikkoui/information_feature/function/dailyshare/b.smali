.class public Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;
.super Ljava/lang/Object;
.source "DailySharePresenter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DailySharePresenter"

.field public static cis:[I


# instance fields
.field private ceY:Lcom/mimikko/common/network/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mimikko/common/network/c<",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;",
            ">;>;"
        }
    .end annotation
.end field

.field private cin:Ljava/lang/String;

.field private cit:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

.field private ciu:Ldef/axy;

.field private civ:Ljava/util/TimeZone;

.field private ciw:Z

.field private cix:I

.field private ed:Ljava/util/Calendar;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x7

    .line 25
    new-array v0, v0, [I

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$h;->img_share_castalia:I

    const/4 v2, 0x0

    aput v1, v0, v2

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$h;->img_share_claudia:I

    const/4 v2, 0x1

    aput v1, v0, v2

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$h;->img_share_lilith:I

    const/4 v2, 0x2

    aput v1, v0, v2

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$h;->img_share_liuli:I

    const/4 v2, 0x3

    aput v1, v0, v2

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$h;->img_share_miruku:I

    const/4 v2, 0x4

    aput v1, v0, v2

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$h;->img_share_momona:I

    const/4 v2, 0x5

    aput v1, v0, v2

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$h;->img_share_nemuri:I

    const/4 v2, 0x6

    aput v1, v0, v2

    sput-object v0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cis:[I

    return-void
.end method

.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;)V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Asia/Shanghai"

    .line 36
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->civ:Ljava/util/TimeZone;

    .line 37
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->civ:Ljava/util/TimeZone;

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ed:Ljava/util/Calendar;

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ciw:Z

    .line 41
    new-instance v0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ceY:Lcom/mimikko/common/network/c;

    .line 73
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cit:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    .line 74
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cit:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/axy;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/axy;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ciu:Ldef/axy;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;I)I
    .locals 0

    .line 21
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cix:I

    return p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;)Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cit:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    return-object p0
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cin:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;Z)Z
    .locals 0

    .line 21
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ciw:Z

    return p1
.end method

.method private ahu()V
    .locals 2

    .line 117
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 118
    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cis:[I

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 119
    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cis:[I

    aget v0, v1, v0

    .line 120
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cit:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->setFrontImage(I)V

    return-void
.end method

.method private ahx()I
    .locals 4

    .line 132
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ed:Ljava/util/Calendar;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 133
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ed:Ljava/util/Calendar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    mul-int/lit16 v0, v0, 0x2710

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ed:Ljava/util/Calendar;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    add-int/2addr v2, v1

    mul-int/lit8 v2, v2, 0x64

    add-int/2addr v0, v2

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ed:Ljava/util/Calendar;

    const/4 v2, 0x5

    .line 134
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;)I
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ahx()I

    move-result p0

    return p0
.end method


# virtual methods
.method ahs()V
    .locals 3

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cin:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "DailySharePresenter"

    const-string v1, "goDailyShare: dailyShareArticleId null, turn to updateDailyShare"

    .line 79
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->aht()V

    return-void

    .line 83
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/information/dailyShare"

    .line 84
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$a;->activity_open_enter:I

    sget v2, Lcom/mimikko/mimikkoui/information_feature/c$a;->activity_open_exit:I

    .line 85
    invoke-virtual {v0, v1, v2}, Ldef/att;->bh(II)Ldef/att;

    move-result-object v0

    const-string v1, "dailyShareArticleId"

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cin:Ljava/lang/String;

    .line 86
    invoke-virtual {v0, v1, v2}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cit:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    .line 87
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method aht()V
    .locals 2

    .line 91
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ciw:Z

    if-eqz v0, :cond_0

    const-string v0, "DailySharePresenter"

    const-string v1, "updateDailyShare: is processing"

    .line 92
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 95
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ciw:Z

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ciu:Ldef/axy;

    invoke-interface {v0}, Ldef/axy;->ahO()Lio/reactivex/Observable;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ceY:Lcom/mimikko/common/network/c;

    invoke-static {v0, v1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;)V

    return-void
.end method

.method ahv()V
    .locals 0

    return-void
.end method

.method ahw()V
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ceY:Lcom/mimikko/common/network/c;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/common/network/c;->aG(Z)V

    return-void
.end method

.method refresh()V
    .locals 2

    .line 100
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ciw:Z

    if-eqz v0, :cond_0

    return-void

    .line 104
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ahx()I

    move-result v0

    .line 105
    iget v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cix:I

    if-eq v0, v1, :cond_1

    .line 106
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cit:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->aip()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 109
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->cit:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->ail()V

    .line 111
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->ahu()V

    :cond_1
    return-void
.end method
