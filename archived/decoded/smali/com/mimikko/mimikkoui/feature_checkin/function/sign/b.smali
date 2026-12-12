.class public Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;
.super Ldef/big;
.source "SignPresenter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/big<",
        "Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;",
        ">;",
        "Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$a;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SignPresenter"


# instance fields
.field private bWh:Ldef/awc;

.field private bXL:Ljava/util/Date;

.field private bXM:I

.field private bXN:Lcom/mimikko/common/bean/ShareInfo;

.field private bXO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private bXP:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Ldef/big;-><init>()V

    .line 52
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXL:Ljava/util/Date;

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXM:I

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXO:Ljava/util/List;

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXP:Ljava/util/List;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;I)I
    .locals 0

    .line 46
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXM:I

    return p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;Lcom/mimikko/common/bean/ShareInfo;)Lcom/mimikko/common/bean/ShareInfo;
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXN:Lcom/mimikko/common/bean/ShareInfo;

    return-object p1
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private synthetic a(ILjava/lang/CharSequence;)Ljava/lang/Object;
    .locals 2

    .line 344
    new-instance v0, Ldef/atx;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, v1, p1, p2}, Ldef/atx;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    return-object v0
.end method

.method private static synthetic a(Ldef/atx;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    return-object p0
.end method

.method private a(Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;)V
    .locals 6

    .line 326
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "M\u6708dd\u65e5\u53d1\u552e "

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 327
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->getPlatform()Ljava/lang/String;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 328
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->getGameName()Ljava/lang/String;

    move-result-object v2

    .line 329
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;->getSaleDate()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u300a"

    .line 331
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u300b\n"

    .line 333
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    .line 335
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 336
    array-length p1, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_0

    aget-object v4, v1, v3

    const-string v5, " "

    .line 337
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x23

    .line 338
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 339
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 342
    :cond_0
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    .line 343
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$b$GBlXghgGoVHHtb6qLjB12jSZ2xw;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$b$GBlXghgGoVHHtb6qLjB12jSZ2xw;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;I)V

    invoke-static {v0, v1}, Ldef/bho;->a(Ljava/lang/String;Ldef/bho$a;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    .line 345
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Ldef/auu$f;->grey:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 346
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const/16 v3, 0x22

    .line 345
    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 347
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXO:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;Lcom/mimikko/common/bean/f;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->b(Lcom/mimikko/common/bean/f;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->a(Lcom/mimikko/mimikkoui/feature_checkin/beans/GamesInformation;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;Z)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cW(Z)V

    return-void
.end method

.method private acM()V
    .locals 3

    .line 169
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bWh:Ldef/awc;

    invoke-interface {v0}, Ldef/awc;->acS()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$2;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    .line 197
    invoke-interface {v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->agL()Ldef/bnu;

    move-result-object v2

    .line 169
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private acN()V
    .locals 3

    .line 201
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bWh:Ldef/awc;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/awc;->fx(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$3;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$3;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    .line 221
    invoke-interface {v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->agL()Ldef/bnu;

    move-result-object v2

    .line 201
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private acO()V
    .locals 3

    .line 225
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->acz()V

    .line 226
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bWh:Ldef/awc;

    invoke-interface {v0}, Ldef/awc;->acV()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$4;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$4;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    .line 239
    invoke-interface {v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->agL()Ldef/bnu;

    move-result-object v2

    .line 226
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private acP()V
    .locals 3

    .line 243
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->acz()V

    .line 244
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bWh:Ldef/awc;

    invoke-interface {v0}, Ldef/awc;->acW()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$5;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$5;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    .line 261
    invoke-interface {v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->agL()Ldef/bnu;

    move-result-object v2

    .line 244
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private acQ()V
    .locals 3

    .line 265
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->acz()V

    .line 266
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bWh:Ldef/awc;

    invoke-interface {v0}, Ldef/awc;->acX()Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$6;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$6;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    .line 278
    invoke-interface {v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->agL()Ldef/bnu;

    move-result-object v2

    .line 266
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private acR()V
    .locals 4

    .line 282
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 283
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->acz()V

    .line 284
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bWh:Ldef/awc;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXL:Ljava/util/Date;

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-interface {v1, v0, v2, v3}, Ldef/awc;->d(Ljava/lang/String;II)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$7;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    .line 299
    invoke-interface {v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->agL()Ldef/bnu;

    move-result-object v2

    .line 284
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private b(Lcom/mimikko/common/bean/f;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    .line 303
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 304
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 305
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXL:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 v1, 0x7

    .line 306
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 307
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "# #"

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    .line 310
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/common/bean/a;

    invoke-virtual {v4}, Lcom/mimikko/common/bean/a;->Xs()I

    move-result v4

    if-ne v4, v0, :cond_0

    .line 311
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mimikko/common/bean/a;

    invoke-virtual {v4}, Lcom/mimikko/common/bean/a;->Xv()Ljava/lang/String;

    move-result-object v4

    .line 312
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mimikko/common/bean/a;

    invoke-virtual {v5}, Lcom/mimikko/common/bean/a;->getTitle()Ljava/lang/String;

    move-result-object v5

    .line 313
    new-instance v6, Ldef/atx;

    iget-object v7, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v7, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v7}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 314
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v8

    invoke-virtual {v8}, Ldef/bja;->getSkinThemeColor()I

    move-result v8

    invoke-direct {v6, v7, v8, v4}, Ldef/atx;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 315
    iget-object v4, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v4, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v4}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v7, Ldef/auu$g;->ban_tag_min_size:I

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v6, v4}, Ldef/atx;->aB(F)V

    .line 316
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$b$DaCiWqFk8Rky27DAlAAwqZ8LJpo;

    invoke-direct {v5, v6}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/-$$Lambda$b$DaCiWqFk8Rky27DAlAAwqZ8LJpo;-><init>(Ldef/atx;)V

    .line 317
    invoke-static {v4, v5}, Ldef/bho;->a(Ljava/lang/String;Ldef/bho$a;)Landroid/text/SpannableStringBuilder;

    move-result-object v4

    .line 319
    iget-object v5, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXP:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method private cW(Z)V
    .locals 1

    .line 351
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->cS(Z)V

    .line 352
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->cT(Z)V

    .line 353
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXM:I

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->kb(I)V

    return-void
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)I
    .locals 2

    .line 46
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXM:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXM:I

    return v0
.end method

.method static synthetic f(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic g(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic h(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)I
    .locals 0

    .line 46
    iget p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXM:I

    return p0
.end method

.method static synthetic i(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic j(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic k(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic l(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method public static synthetic lambda$DaCiWqFk8Rky27DAlAAwqZ8LJpo(Ldef/atx;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->a(Ldef/atx;Ljava/lang/CharSequence;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$GBlXghgGoVHHtb6qLjB12jSZ2xw(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;ILjava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->a(ILjava/lang/CharSequence;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic m(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic n(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Lcom/mimikko/common/bean/ShareInfo;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXN:Lcom/mimikko/common/bean/ShareInfo;

    return-object p0
.end method

.method static synthetic o(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic p(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic q(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic r(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ljava/util/List;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXP:Ljava/util/List;

    return-object p0
.end method

.method static synthetic s(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic t(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method

.method static synthetic u(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ljava/util/List;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXO:Ljava/util/List;

    return-object p0
.end method

.method static synthetic v(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)Ldef/bij;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;)V
    .locals 1

    .line 61
    invoke-super {p0, p1}, Ldef/big;->a(Ldef/bij;)V

    .line 62
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->ap(Ljava/lang/Object;)V

    .line 63
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object p1

    const-class v0, Ldef/awc;

    invoke-virtual {p1, v0}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/awc;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bWh:Ldef/awc;

    return-void
.end method

.method public bridge synthetic a(Ldef/bij;)V
    .locals 0

    .line 46
    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;)V

    return-void
.end method

.method public acE()V
    .locals 4

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXL:Ljava/util/Date;

    sget v3, Ldef/auu$m;->dateformat_date_with_year_zh:I

    invoke-static {v1, v2, v3}, Ldef/bgs;->a(Landroid/content/Context;Ljava/util/Date;I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->fu(Ljava/lang/String;)V

    .line 75
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acF()V

    return-void
.end method

.method public acF()V
    .locals 1

    .line 80
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 81
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cW(Z)V

    return-void

    .line 84
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acN()V

    return-void
.end method

.method public acG()V
    .locals 2

    .line 89
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 90
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acM()V

    return-void

    .line 93
    :cond_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/user/saveLoginInfo"

    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public acH()V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXN:Lcom/mimikko/common/bean/ShareInfo;

    if-eqz v0, :cond_0

    .line 99
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXN:Lcom/mimikko/common/bean/ShareInfo;

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->a(Lcom/mimikko/common/bean/ShareInfo;)V

    return-void

    .line 102
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acP()V

    return-void
.end method

.method public acI()V
    .locals 2

    .line 107
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXP:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 108
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXP:Ljava/util/List;

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->ak(Ljava/util/List;)V

    return-void

    .line 111
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acQ()V

    return-void
.end method

.method public acJ()V
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXO:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bXO:Ljava/util/List;

    invoke-interface {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->ak(Ljava/util/List;)V

    return-void

    .line 120
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acR()V

    return-void
.end method

.method public acK()V
    .locals 1

    .line 125
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 128
    :cond_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acO()V

    return-void
.end method

.method public acL()V
    .locals 3

    .line 133
    invoke-static {}, Lcom/mimikko/common/b;->Xq()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 134
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->bWh:Ldef/awc;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-interface {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ldef/awc;->fA(Ljava/lang/String;)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b$1;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;)V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->cWJ:Ldef/bij;

    check-cast v2, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    .line 153
    invoke-interface {v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;->agL()Ldef/bnu;

    move-result-object v2

    .line 134
    invoke-static {v0, v1, v2}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    :cond_0
    return-void
.end method

.method public synthetic ar(Ljava/lang/Object;)V
    .locals 0

    .line 46
    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/sign/a$b;)V

    return-void
.end method

.method public cU(Z)V
    .locals 0
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30009
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 159
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acF()V

    return-void
.end method

.method public cV(Z)V
    .locals 0
    .annotation runtime Lcom/mimikko/common/utils/eventbus/b;
        XV = 0x30001
        XW = .enum Lcom/mimikko/common/utils/eventbus/EventThread;->MAIN_THREAD:Lcom/mimikko/common/utils/eventbus/EventThread;
    .end annotation

    .line 164
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/sign/b;->acF()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 68
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mimikko/common/utils/eventbus/a;->aq(Ljava/lang/Object;)V

    .line 69
    invoke-super {p0}, Ldef/big;->onDestroy()V

    return-void
.end method
