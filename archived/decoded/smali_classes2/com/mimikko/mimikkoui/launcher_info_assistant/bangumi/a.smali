.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;
.super Ljava/lang/Object;
.source "BangumiUtils.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BangumiUtils"

.field public static final cuU:I = 0x6f

.field public static final cuV:I = 0x1

.field public static final cuW:I = 0x2

.field public static final cuX:Ljava/lang/String; = "key_bgm_search_history"

.field public static final cuY:Ljava/lang/String; = "key_bgm_local_followed_ids"

.field public static final cuZ:Ljava/lang/String; = "bangumi_"

.field public static final cva:Ljava/lang/String; = "mybangumi_"

.field public static final cvb:[I

.field public static final cvc:[I

.field private static cvd:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final cve:I

.field public static final cvf:[I

.field public static final cvg:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x3

    .line 72
    new-array v1, v0, [I

    sget v2, Ldef/bak$h;->ui_share_bangumi_1:I

    const/4 v3, 0x0

    aput v2, v1, v3

    sget v2, Ldef/bak$h;->ui_share_bangumi_2:I

    const/4 v4, 0x1

    aput v2, v1, v4

    sget v2, Ldef/bak$h;->ui_share_bangumi_3:I

    const/4 v5, 0x2

    aput v2, v1, v5

    sput-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvb:[I

    .line 77
    new-array v0, v0, [I

    sget v1, Ldef/bak$h;->ui_share_ban_followed_1:I

    aput v1, v0, v3

    sget v1, Ldef/bak$h;->ui_share_ban_followed_2:I

    aput v1, v0, v4

    sget v1, Ldef/bak$h;->ui_share_ban_followed_3:I

    aput v1, v0, v5

    sput-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvc:[I

    .line 82
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    .line 85
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v1, "bilibili"

    const-string v2, "tv.danmaku.bili"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v1, "\u7231\u5947\u827a"

    const-string v2, "com.qiyi.video"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v1, "\u4f18\u9177"

    const-string v2, "com.youku.phone"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v1, "\u8292\u679cTV"

    const-string v2, "com.hunantv.imgo.activity"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v1, "\u817e\u8baf"

    const-string v2, "com.tencent.qqlive"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x7

    .line 93
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvf:[I

    .line 102
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvg:Ljava/util/Set;

    return-void

    :array_0
    .array-data 4
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x1
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static G(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 225
    invoke-static {p0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "key_bgm_local_followed_ids"

    .line 226
    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvg:Ljava/util/Set;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    .line 228
    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvg:Ljava/util/Set;

    .line 229
    invoke-interface {v1}, Ljava/util/Set;->clear()V

    if-eqz v0, :cond_0

    .line 230
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 231
    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 234
    :cond_0
    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 235
    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v0, "BangumiUtils"

    .line 236
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "addLocalBgmFollowed banId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "key_bgm_local_followed_ids"

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static synthetic a(Lio/requery/query/au;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 195
    invoke-interface {p0, v0}, Lio/requery/query/au;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static a(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/graphics/Rect;I[ILjava/lang/String;)V
    .locals 9

    .line 407
    const-class v0, Lcom/mimikko/mimikkoui/share_service/IShareService;

    invoke-static {v0}, Ldef/bhj;->ac(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/mimikko/mimikkoui/share_service/IShareService;

    if-nez v1, :cond_0

    const-string p0, "generateShareImage"

    const-string p1, "can\'t find the service"

    .line 409
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 412
    :cond_0
    invoke-static {p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 414
    new-instance v8, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$X-OsEw1pA3f6XzlaBSnSvan4-1k;

    invoke-direct {v8, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$X-OsEw1pA3f6XzlaBSnSvan4-1k;-><init>(Landroid/app/Activity;)V

    move-object v2, p0

    move-object v4, p2

    move v5, p3

    move-object v6, p5

    move-object v7, p4

    invoke-interface/range {v1 .. v8}, Lcom/mimikko/mimikkoui/share_service/IShareService;->generateShareImage(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Rect;ILjava/lang/String;[ILcom/mimikko/mimikkoui/share_service/IResultCallback;)V

    return-void
.end method

.method public static a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;[ILjava/util/List;)V
    .locals 6
    .param p0    # Landroid/app/Activity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[I",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    .line 358
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 359
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 360
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->getSkinThemeColor()I

    move-result v0

    const-string v1, "# #"

    .line 362
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/common/bean/a;

    .line 363
    new-instance v3, Ldef/atx;

    invoke-virtual {v2}, Lcom/mimikko/common/bean/a;->Xv()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p0, v0, v4}, Ldef/atx;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 364
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Ldef/bak$g;->ban_tag_min_size:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Ldef/atx;->aB(F)V

    .line 365
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/mimikko/common/bean/a;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$LhuzWiLoMPCE6N0Ed12MBxOL-ME;

    invoke-direct {v4, v3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$LhuzWiLoMPCE6N0Ed12MBxOL-ME;-><init>(Ldef/atx;)V

    invoke-static {v2, v4}, Ldef/bho;->a(Ljava/lang/String;Ldef/bho$a;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    .line 366
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 368
    :cond_0
    new-instance p4, Lcom/tbruyelle/rxpermissions2/b;

    invoke-direct {p4, p0}, Lcom/tbruyelle/rxpermissions2/b;-><init>(Landroid/app/Activity;)V

    .line 369
    new-instance v0, Ldef/bfz$a;

    invoke-direct {v0, p0}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    .line 370
    invoke-virtual {v0, p1}, Ldef/bfz$a;->l(Ljava/lang/CharSequence;)Ldef/bfz$a;

    move-result-object v0

    const/4 v1, 0x0

    .line 371
    invoke-virtual {v0, p2, v1}, Ldef/bfz$a;->a(Ljava/util/List;Landroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p2

    const/high16 v0, 0x43af0000    # 350.0f

    .line 372
    invoke-static {p0, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p2, v0}, Ldef/bfz$a;->nQ(I)Ldef/bfz$a;

    move-result-object p2

    sget v0, Ldef/bak$o;->app_share:I

    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0;

    invoke-direct {v2, p4, p0, p1, p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$2aoisbQPwBbJ61MwX9n3TJsTjW0;-><init>(Lcom/tbruyelle/rxpermissions2/b;Landroid/app/Activity;Ljava/lang/String;[I)V

    .line 373
    invoke-virtual {p2, v0, v2}, Ldef/bfz$a;->a(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p0

    sget p1, Ldef/bak$o;->cancel:I

    .line 396
    invoke-virtual {p0, p1, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p0

    .line 397
    invoke-virtual {p0}, Ldef/bfz$a;->atM()Ldef/bfz;

    move-result-object p0

    .line 398
    invoke-virtual {p0}, Ldef/bfz;->show()V

    goto :goto_1

    :cond_1
    const-string p1, "\u6ca1\u6709\u6570\u636e\u662f\u65e0\u6cd5\u5206\u4eab\u7684\u54df~"

    .line 400
    invoke-static {p0, p1}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/util/List;Lio/reactivex/functions/Consumer;)V
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lio/reactivex/functions/Consumer;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lio/reactivex/functions/Consumer<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 440
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 441
    invoke-static {p0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object v1

    const-class v2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    const/4 v3, 0x0

    new-array v3, v3, [Lio/requery/meta/n;

    .line 442
    invoke-virtual {v1, v2, v3}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v1

    sget-object v2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE_EXTRA:Lio/requery/meta/n;

    .line 443
    invoke-interface {v2, p1}, Lio/requery/meta/n;->g(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/query/f;

    invoke-interface {v1, v2}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v1

    sget-object v2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE:Lio/requery/meta/n;

    sget-object v3, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BAN:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 444
    invoke-interface {v2, v3}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/requery/query/f;

    invoke-interface {v1, v2}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/ay;

    .line 445
    invoke-interface {v1}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldef/brc;

    .line 446
    invoke-virtual {v1}, Ldef/brc;->aJl()Lio/reactivex/Observable;

    move-result-object v1

    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$1ExJ33KINexZ93aWHGdUay28sUs;

    invoke-direct {v2, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$1ExJ33KINexZ93aWHGdUay28sUs;-><init>(Landroid/content/Context;)V

    .line 447
    invoke-virtual {v1, v2}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$_g55FfSmfqMZFARywmR3dHCdaAM;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$_g55FfSmfqMZFARywmR3dHCdaAM;

    .line 449
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$dEcD7KY5Tq4vbe7iTQrKqBziGMg;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$dEcD7KY5Tq4vbe7iTQrKqBziGMg;

    .line 450
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$BoLSKQ_RYyhOIso4sKifH0gX4_A;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$BoLSKQ_RYyhOIso4sKifH0gX4_A;

    .line 451
    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object v0

    .line 454
    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->g(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 453
    invoke-static {p0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p0

    invoke-static {v0, p0}, Lio/reactivex/Observable;->concat(Lio/reactivex/ObservableSource;Lio/reactivex/ObservableSource;)Lio/reactivex/Observable;

    move-result-object p0

    .line 455
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 456
    invoke-static {}, Lio/reactivex/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/Observable;->observeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    const/4 p1, 0x4

    .line 457
    invoke-virtual {p0, p1}, Lio/reactivex/Observable;->toList(I)Lio/reactivex/Single;

    move-result-object p0

    sget-object p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$Jxp4LOjD5wh7hYvpBAWXzgH0LNY;

    .line 458
    invoke-virtual {p0, p2, p1}, Lio/reactivex/Single;->subscribe(Lio/reactivex/functions/Consumer;Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private static synthetic a(Landroid/widget/ListView;Landroid/app/Activity;Ljava/lang/String;[ILjava/lang/Boolean;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 380
    invoke-virtual {p0}, Landroid/widget/ListView;->buildDrawingCache()V

    .line 382
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    sget v0, Ldef/bak$o;->has_followed_bangumi:I

    invoke-virtual {p4, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p4

    .line 383
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 384
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "mybangumi_"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->getDate()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    move-object v5, p2

    goto :goto_1

    .line 386
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "bangumi_"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->getDate()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    .line 389
    :goto_1
    invoke-virtual {p0}, Landroid/widget/ListView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Rect;

    const/16 p0, 0x32

    const/16 p2, 0x3c

    const/4 p4, 0x0

    invoke-direct {v2, p4, p0, p4, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    const/16 v3, 0x12c

    move-object v0, p1

    move-object v4, p3

    .line 388
    invoke-static/range {v0 .. v5}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->a(Landroid/app/Activity;Landroid/graphics/Bitmap;Landroid/graphics/Rect;I[ILjava/lang/String;)V

    return-void
.end method

.method private static synthetic a(Lcom/tbruyelle/rxpermissions2/b;Landroid/app/Activity;Ljava/lang/String;[ILandroid/content/DialogInterface;I)V
    .locals 1

    .line 374
    move-object p5, p4

    check-cast p5, Ldef/bfz;

    invoke-virtual {p5}, Ldef/bfz;->getListView()Landroid/widget/ListView;

    move-result-object p5

    .line 376
    invoke-static {p4}, Lio/reactivex/Observable;->just(Ljava/lang/Object;)Lio/reactivex/Observable;

    move-result-object p4

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 377
    invoke-virtual {p0, v0}, Lcom/tbruyelle/rxpermissions2/b;->o([Ljava/lang/String;)Lio/reactivex/ObservableTransformer;

    move-result-object p0

    invoke-virtual {p4, p0}, Lio/reactivex/Observable;->compose(Lio/reactivex/ObservableTransformer;)Lio/reactivex/Observable;

    move-result-object p0

    sget-object p4, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$JXU-O6b8Coi6vovphCdGIxh_mGY;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$JXU-O6b8Coi6vovphCdGIxh_mGY;

    .line 378
    invoke-virtual {p0, p4}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p0

    new-instance p4, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$VgzDHvLY2hu4GK7IDk_7GYUft-Q;

    invoke-direct {p4, p5, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$VgzDHvLY2hu4GK7IDk_7GYUft-Q;-><init>(Landroid/widget/ListView;Landroid/app/Activity;Ljava/lang/String;[I)V

    .line 379
    invoke-virtual {p0, p4}, Lio/reactivex/Observable;->subscribe(Lio/reactivex/functions/Consumer;)Lio/reactivex/disposables/Disposable;

    return-void
.end method

.method private static synthetic a(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 448
    invoke-static {p0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    .line 447
    invoke-static {p0, v0, p1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->removeAlarmBySchedule(Landroid/content/Context;Ldef/bra;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result p0

    return p0
.end method

.method public static amM()I
    .locals 4

    .line 292
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x7

    .line 293
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 295
    :goto_0
    sget-object v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvf:[I

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 296
    sget-object v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvf:[I

    aget v3, v3, v2

    if-ne v3, v0, :cond_0

    move v1, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v1
.end method

.method private static synthetic b(Ldef/atx;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    return-object p0
.end method

.method private static synthetic c(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "BangumiUtils"

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startIntentWithClassName packageName="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", className="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 152
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 153
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 154
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 156
    :catch_0
    invoke-static {p3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->j(Landroid/content/Context;Landroid/net/Uri;)V

    :goto_0
    return-void
.end method

.method public static eH(Landroid/content/Context;)Ljava/util/List;
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "BangumiUtilsgetFollowedBangumiIds"

    .line 190
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 191
    invoke-static {p0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Lio/requery/query/l;

    sget-object v2, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE_EXTRA:Lio/requery/meta/n;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 192
    invoke-virtual {v0, v1}, Ldef/bra;->a([Lio/requery/query/l;)Lio/requery/query/aq;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE_EXTRA:Lio/requery/meta/n;

    .line 193
    invoke-interface {v1}, Lio/requery/meta/n;->aHQ()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {v0, v1}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->TYPE:Lio/requery/meta/n;

    sget-object v2, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BAN:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    .line 194
    invoke-interface {v1, v2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {v0, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/ay;

    .line 195
    invoke-interface {v0}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/brc;

    invoke-virtual {v0}, Ldef/brc;->aJl()Lio/reactivex/Observable;

    move-result-object v0

    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$ez14bvRW3_zTwYJUVvO465PgKfE;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$ez14bvRW3_zTwYJUVvO465PgKfE;

    invoke-virtual {v0, v1}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object v0

    .line 196
    invoke-virtual {v0}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 197
    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->eI(Landroid/content/Context;)Ljava/util/Set;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 198
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    if-nez v0, :cond_0

    .line 200
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 202
    :cond_0
    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1
    const-string p0, "BangumiUtilsgetFollowedBangumiIds"

    .line 204
    invoke-static {p0}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-object v0
.end method

.method public static eI(Landroid/content/Context;)Ljava/util/Set;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 209
    invoke-static {p0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_0

    .line 211
    sget-object p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvg:Ljava/util/Set;

    return-object p0

    :cond_0
    const-string v0, "key_bgm_local_followed_ids"

    .line 213
    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvg:Ljava/util/Set;

    .line 214
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    if-nez p0, :cond_1

    .line 216
    sget-object p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvg:Ljava/util/Set;

    return-object p0

    :cond_1
    return-object p0
.end method

.method public static eJ(Landroid/content/Context;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;",
            ">;"
        }
    .end annotation

    .line 274
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 275
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Ldef/bak$c;->tab_title_week:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    .line 276
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 277
    aget-object v2, p0, v1

    .line 278
    new-instance v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    invoke-direct {v3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;-><init>()V

    .line 279
    iput-object v2, v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->title:Ljava/lang/String;

    .line 280
    sget-object v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvf:[I

    aget v2, v2, v1

    iput v2, v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    .line 281
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static eK(Landroid/content/Context;)Ljava/util/List;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 312
    invoke-static {p0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "key_bgm_search_history"

    .line 313
    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    .line 315
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 316
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 318
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 319
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 320
    invoke-static {v0}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p0

    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$jdhaqnGCGuUuMdtKwSmKY17jJkc;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$jdhaqnGCGuUuMdtKwSmKY17jJkc;

    .line 321
    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p0

    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$LjvXvw0CAfztE9SHQWyN5uFudtY;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$LjvXvw0CAfztE9SHQWyN5uFudtY;

    .line 322
    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p0

    .line 329
    invoke-virtual {p0}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object p0

    invoke-virtual {p0}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static g(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 246
    invoke-static {p0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "key_bgm_local_followed_ids"

    .line 247
    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvg:Ljava/util/Set;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    .line 249
    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvg:Ljava/util/Set;

    .line 250
    invoke-interface {v1}, Ljava/util/Set;->clear()V

    if-eqz v0, :cond_0

    .line 251
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 252
    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 254
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 255
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 256
    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 257
    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 258
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 261
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "BangumiUtils"

    .line 262
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "removeLocalBanIds removedIds="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "key_bgm_local_followed_ids"

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_3
    return-object v0
.end method

.method private static synthetic g(Ljava/lang/Boolean;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 378
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static synthetic gD(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x5f

    .line 323
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 325
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p0
.end method

.method private static synthetic gE(Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 321
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static getDate()Ljava/lang/String;
    .locals 2

    .line 423
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 425
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic h(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .line 416
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    const-string v1, "/share/main"

    .line 417
    invoke-virtual {v0, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object v0

    const-string v1, "imagePath"

    .line 418
    invoke-virtual {v0, v1, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const/16 v0, 0x1bd3

    .line 419
    invoke-virtual {p1, p0, v0}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void
.end method

.method public static h(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 106
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 107
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "\u8292\u679cTV"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_1
    const-string v2, "bilibili"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :sswitch_2
    const-string v0, "\u7231\u5947\u827a"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_3
    const-string v0, "\u817e\u8baf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_4
    const-string v0, "\u4f18\u9177"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 139
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->j(Landroid/content/Context;Landroid/net/Uri;)V

    .line 140
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto/16 :goto_2

    .line 133
    :pswitch_0
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v2, "\u817e\u8baf"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0}, Ldef/bgp;->S(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 134
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v1, "\u817e\u8baf"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "com.tencent.qqlive.ona.activity.WelcomeActivity"

    invoke-static {p0, v0, v1, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto/16 :goto_2

    .line 127
    :pswitch_1
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v2, "\u8292\u679cTV"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0}, Ldef/bgp;->S(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 128
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v1, "\u8292\u679cTV"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "com.hunantv.imgo.activity.MainActivity"

    invoke-static {p0, v0, v1, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_2

    .line 121
    :pswitch_2
    sget-object p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v0, "\u4f18\u9177"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Ldef/bgp;->S(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 122
    sget-object p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v0, "\u4f18\u9177"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->i(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_2

    .line 115
    :pswitch_3
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v2, "\u7231\u5947\u827a"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0}, Ldef/bgp;->S(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 116
    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v1, "\u7231\u5947\u827a"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "com.qiyi.video.WelcomeActivity"

    invoke-static {p0, v0, v1, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_2

    .line 109
    :pswitch_4
    sget-object p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v0, "bilibili"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Ldef/bgp;->S(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 110
    sget-object p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->cvd:Ljava/util/HashMap;

    const-string v0, "bilibili"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->i(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 143
    :cond_1
    :goto_2
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_2

    .line 144
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->j(Landroid/content/Context;Landroid/net/Uri;)V

    :cond_2
    return-void

    :sswitch_data_0
    .sparse-switch
        0xa255f -> :sswitch_4
        0x1039f1 -> :sswitch_3
        0x1b7fc04 -> :sswitch_2
        0x34e2a608 -> :sswitch_1
        0x3cdf974c -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static h(Landroid/content/Context;Ljava/util/List;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 340
    invoke-static {p0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 341
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 342
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "key_bgm_search_history"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 345
    :cond_0
    invoke-static {p1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {v1, p1}, Lio/reactivex/Observable;->range(II)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$D_22lU5tZdPOefeGu_Jts2PcdzY;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$a$D_22lU5tZdPOefeGu_Jts2PcdzY;

    invoke-static {v0, p1, v1}, Lio/reactivex/Observable;->zip(Lio/reactivex/ObservableSource;Lio/reactivex/ObservableSource;Lio/reactivex/functions/BiFunction;)Lio/reactivex/Observable;

    move-result-object p1

    .line 346
    invoke-virtual {p1}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$wCwqcqZUyduJU5omCeWxkWwOwTk;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/-$$Lambda$wCwqcqZUyduJU5omCeWxkWwOwTk;

    .line 347
    invoke-virtual {p1, v0}, Lio/reactivex/Single;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object p1

    .line 348
    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/HashSet;

    .line 349
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "key_bgm_search_history"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static i(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "BangumiUtils"

    .line 170
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startIntentWithPackageAndData packageName="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 173
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 174
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 175
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 176
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 178
    :catch_0
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->j(Landroid/content/Context;Landroid/net/Uri;)V

    :goto_0
    return-void
.end method

.method private static j(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const-string v0, "BangumiUtils"

    .line 162
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startIntentWithData data="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 164
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 165
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 166
    invoke-static {p0, v0}, Lcom/mimikko/common/utils/b;->g(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic lambda$1ExJ33KINexZ93aWHGdUay28sUs(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->a(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$2aoisbQPwBbJ61MwX9n3TJsTjW0(Lcom/tbruyelle/rxpermissions2/b;Landroid/app/Activity;Ljava/lang/String;[ILandroid/content/DialogInterface;I)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->a(Lcom/tbruyelle/rxpermissions2/b;Landroid/app/Activity;Ljava/lang/String;[ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$D_22lU5tZdPOefeGu_Jts2PcdzY(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->c(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$JXU-O6b8Coi6vovphCdGIxh_mGY(Ljava/lang/Boolean;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->g(Ljava/lang/Boolean;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$LhuzWiLoMPCE6N0Ed12MBxOL-ME(Ldef/atx;Ljava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->b(Ldef/atx;Ljava/lang/CharSequence;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$LjvXvw0CAfztE9SHQWyN5uFudtY(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->gD(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$VgzDHvLY2hu4GK7IDk_7GYUft-Q(Landroid/widget/ListView;Landroid/app/Activity;Ljava/lang/String;[ILjava/lang/Boolean;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->a(Landroid/widget/ListView;Landroid/app/Activity;Ljava/lang/String;[ILjava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic lambda$X-OsEw1pA3f6XzlaBSnSvan4-1k(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->h(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic lambda$ez14bvRW3_zTwYJUVvO465PgKfE(Lio/requery/query/au;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->a(Lio/requery/query/au;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$jdhaqnGCGuUuMdtKwSmKY17jJkc(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->gE(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
