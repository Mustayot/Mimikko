.class public Ldef/axw;
.super Ldef/axt;
.source "ServantBallProxy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantBallProxy"

.field public static final chc:I

.field public static final chd:I

.field public static final che:Ljava/lang/String; = "idle.json"

.field public static final chf:Ljava/lang/String; = "sleep.json"

.field public static final chg:Ljava/lang/String; = "com.mimikko.mimikkoui.SERVANT_PAGE"

.field public static final chh:Ljava/lang/String; = "com.mimikko.servant.function.servant.ServantPageActivity"

.field public static final chi:Ljava/lang/String; = "#lottie/"

.field public static final chj:Ljava/lang/String; = "lottie/"

.field public static final chk:Ljava/lang/String; = "mmn/"

.field public static final chl:Ljava/lang/String; = "nml/"

.field public static final chm:Z = true


# instance fields
.field private chn:Lcom/airbnb/lottie/LottieAnimationView;

.field private cho:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private chp:Ljava/lang/Object;

.field private chq:Ljava/lang/String;

.field private final chr:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    sget v0, Lcom/mimikko/mimikkoui/float_ball/f$h;->ic_float_ball_servant_normal_38dp:I

    sput v0, Ldef/axw;->chc:I

    .line 42
    sget v0, Lcom/mimikko/mimikkoui/float_ball/f$h;->ic_float_ball_servant_sleep_38dp:I

    sput v0, Ldef/axw;->chd:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 62
    invoke-direct {p0, p1}, Ldef/axt;-><init>(Landroid/content/Context;)V

    .line 56
    new-instance v0, Landroid/util/ArrayMap;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    iput-object v0, p0, Ldef/axw;->cho:Landroid/util/ArrayMap;

    const-string v0, "lottie/mmn/"

    .line 59
    iput-object v0, p0, Ldef/axw;->chq:Ljava/lang/String;

    .line 189
    new-instance v0, Ldef/axw$1;

    invoke-direct {v0, p0}, Ldef/axw$1;-><init>(Ldef/axw;)V

    iput-object v0, p0, Ldef/axw;->chr:Ljava/lang/Runnable;

    .line 63
    invoke-direct {p0, p1}, Ldef/axw;->ef(Landroid/content/Context;)V

    .line 64
    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/axw;->gc(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Ldef/axw;)Lcom/airbnb/lottie/LottieAnimationView;
    .locals 0

    .line 39
    iget-object p0, p0, Ldef/axw;->chn:Lcom/airbnb/lottie/LottieAnimationView;

    return-object p0
.end method

.method static synthetic a(Ldef/axw;Ljava/lang/Object;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Ldef/axw;->aA(Ljava/lang/Object;)V

    return-void
.end method

.method private aA(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 148
    invoke-direct {p0, p1, v0}, Ldef/axw;->b(Ljava/lang/Object;Z)V

    return-void
.end method

.method private b(Ljava/lang/Object;Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 152
    iget-object v0, p0, Ldef/axw;->chn:Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/axw;->chp:Ljava/lang/Object;

    invoke-static {v0, p1}, Ldef/bhe;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    if-eqz p2, :cond_3

    :cond_1
    const-string p2, "ServantBallProxy"

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " changeEmotion mMotionRes = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/axw;->chp:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " resId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    instance-of p2, p1, Ljava/lang/Integer;

    if-eqz p2, :cond_2

    .line 155
    iget-object p2, p0, Ldef/axw;->chn:Lcom/airbnb/lottie/LottieAnimationView;

    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setImageResource(I)V

    goto :goto_0

    :cond_2
    const-string p2, "Lottie#LoadComposition"

    .line 157
    invoke-static {p2}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 158
    iget-object p2, p0, Ldef/axw;->mContext:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ldef/axw;->chq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 158
    invoke-static {p2, v0}, Lcom/airbnb/lottie/g;->l(Landroid/content/Context;Ljava/lang/String;)Lcom/airbnb/lottie/n;

    move-result-object p2

    new-instance v0, Ldef/-$$Lambda$axw$SOy_0_61tumdpGCZXRaMKMVfKfc;

    invoke-direct {v0, p0}, Ldef/-$$Lambda$axw$SOy_0_61tumdpGCZXRaMKMVfKfc;-><init>(Ldef/axw;)V

    .line 160
    invoke-virtual {p2, v0}, Lcom/airbnb/lottie/n;->a(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    .line 168
    :goto_0
    iput-object p1, p0, Ldef/axw;->chp:Ljava/lang/Object;

    goto :goto_1

    :cond_3
    if-nez p1, :cond_4

    const-string p1, "ServantBallProxy"

    const-string p2, "changeEmotion not found resId"

    .line 170
    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method

.method private ef(Landroid/content/Context;)V
    .locals 7
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "loadActionIconMap"

    .line 101
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/float_ball/f$c;->float_ball_servant_action_icons:I

    .line 103
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 104
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->length()I

    move-result v0

    .line 106
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    .line 109
    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    const-string v4, "ServantBallProxy"

    .line 110
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "loadActionIconMap , index="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", id="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", string="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    iget v4, v1, Landroid/util/TypedValue;->resourceId:I

    if-eqz v4, :cond_0

    .line 115
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_1

    .line 116
    :cond_0
    iget-object v4, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    if-eqz v4, :cond_1

    iget-object v4, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "#lottie/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 117
    iget-object v3, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "#lottie/"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    if-eqz v3, :cond_3

    .line 118
    iget-object v4, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 119
    iget-object v4, p0, Ldef/axw;->cho:Landroid/util/ArrayMap;

    iget-object v5, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 120
    iget-object v4, p0, Ldef/axw;->cho:Landroid/util/ArrayMap;

    iget-object v5, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    const-string v4, "ServantBallProxy"

    .line 122
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "loadActionIconMap had string="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v1, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 127
    :cond_4
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    const-string p1, "loadActionIconMap"

    .line 128
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    const-string p1, "ServantBallProxy"

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "loadActionIconMap map="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/axw;->cho:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic f(Lcom/airbnb/lottie/f;)V
    .locals 2

    const-string v0, "Lottie#LoadComposition"

    .line 161
    invoke-static {v0}, Ldef/bhr;->end(Ljava/lang/String;)V

    .line 162
    iget-object v0, p0, Ldef/axw;->chn:Lcom/airbnb/lottie/LottieAnimationView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->setRepeatCount(I)V

    .line 163
    iget-object v0, p0, Ldef/axw;->chn:Lcom/airbnb/lottie/LottieAnimationView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/LottieAnimationView;->o(Z)V

    .line 164
    iget-object v0, p0, Ldef/axw;->chn:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->setComposition(Lcom/airbnb/lottie/f;)V

    .line 165
    iget-object p1, p0, Ldef/axw;->chn:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->bd()V

    return-void
.end method

.method public static synthetic lambda$SOy_0_61tumdpGCZXRaMKMVfKfc(Ldef/axw;Lcom/airbnb/lottie/f;)V
    .locals 0

    invoke-direct {p0, p1}, Ldef/axw;->f(Lcom/airbnb/lottie/f;)V

    return-void
.end method


# virtual methods
.method public agT()V
    .locals 1

    .line 92
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    return-void
.end method

.method public agU()V
    .locals 1

    .line 97
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    return-void
.end method

.method public b(Lcom/mimikko/mimikkoui/servant_service/ServantOrder;)V
    .locals 5
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30022
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 137
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getActionName()Ljava/lang/String;

    move-result-object v0

    .line 138
    iget-object v1, p0, Ldef/axw;->cho:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "ServantBallProxy"

    .line 139
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onReceiveSound actionName="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", resId="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    invoke-direct {p0, v1}, Ldef/axw;->aA(Ljava/lang/Object;)V

    if-eqz v1, :cond_1

    .line 142
    iget-object v0, p0, Ldef/axw;->chr:Ljava/lang/Runnable;

    invoke-static {v0}, Ldef/bhp;->G(Ljava/lang/Runnable;)V

    .line 143
    iget-object v0, p0, Ldef/axw;->chr:Ljava/lang/Runnable;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getDurMsec()I

    move-result p1

    add-int/lit8 p1, p1, 0x14

    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Ldef/bhp;->d(Ljava/lang/Runnable;J)V

    :cond_1
    return-void
.end method

.method public gc(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30023
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 176
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "c5c7026d-fc46-4972-81f6-ceb4978b691d"

    .line 179
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "lottie/nml/"

    .line 180
    iput-object p1, p0, Ldef/axw;->chq:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p1, "lottie/mmn/"

    .line 182
    iput-object p1, p0, Ldef/axw;->chq:Ljava/lang/String;

    .line 184
    :goto_0
    iget-object p1, p0, Ldef/axw;->chn:Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldef/axw;->chn:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView;->isAnimating()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 185
    iget-object p1, p0, Ldef/axw;->chp:Ljava/lang/Object;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ldef/axw;->b(Ljava/lang/Object;Z)V

    :cond_1
    return-void

    :cond_2
    return-void
.end method

.method public getType()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public i(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 84
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/float_ball/f$l;->layout_servant_ball_view:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/airbnb/lottie/LottieAnimationView;

    iput-object p1, p0, Ldef/axw;->chn:Lcom/airbnb/lottie/LottieAnimationView;

    .line 86
    iget-object p1, p0, Ldef/axw;->chr:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 87
    iget-object p1, p0, Ldef/axw;->chn:Lcom/airbnb/lottie/LottieAnimationView;

    return-object p1
.end method

.method public onClick()V
    .locals 3

    const-string v0, "ServantBallProxy"

    const-string v1, "onClick"

    .line 69
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mimikko.mimikkoui.SERVANT_PAGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 71
    iget-object v1, p0, Ldef/axw;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.mimikko.servant.function.servant.ServantPageActivity"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 72
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 73
    iget-object v1, p0, Ldef/axw;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/mimikko/common/utils/b;->h(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method
