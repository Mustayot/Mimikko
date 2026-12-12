.class public Lcom/mimikko/servant/utils/d;
.super Ljava/lang/Object;
.source "ServantDebugManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ServantDebugUtils"

.field private static dkh:Lcom/mimikko/servant/utils/d;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field


# instance fields
.field private dgM:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/servant/models/ServantAction;",
            ">;"
        }
    .end annotation
.end field

.field private dki:Ljava/io/PrintWriter;

.field private dkj:Z

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 399
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/utils/d;->dgM:Ljava/util/List;

    .line 401
    new-instance v0, Lcom/mimikko/servant/utils/d$1;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/servant/utils/d$1;-><init>(Lcom/mimikko/servant/utils/d;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mimikko/servant/utils/d;->mHandler:Landroid/os/Handler;

    .line 73
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/utils/d;->mContext:Landroid/content/Context;

    return-void
.end method

.method private a(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 12

    .line 267
    array-length v0, p2

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return-void

    .line 270
    :cond_0
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v0

    const/4 v2, 0x1

    .line 271
    aget-object v3, p2, v2

    const-string v4, "servant"

    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 272
    const-class p2, Lcom/mimikko/servant/models/ServantEntity;

    new-array v1, v4, [Lio/requery/meta/n;

    invoke-virtual {v0, p2, v1}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p2

    invoke-interface {p2}, Lio/requery/query/aq;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/brc;

    invoke-virtual {p2}, Ldef/brc;->ve()Ljava/util/List;

    move-result-object p2

    .line 273
    invoke-static {p2}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p2

    sget-object v0, Lcom/mimikko/servant/utils/-$$Lambda$3B8R-57BQgeROXiWJER9y-Y2rH8;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$3B8R-57BQgeROXiWJER9y-Y2rH8;

    .line 274
    invoke-virtual {p2, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p2

    .line 275
    invoke-virtual {p2}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object p2

    invoke-virtual {p2}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "servant="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/mimikko/common/utils/g;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 277
    :cond_1
    aget-object v3, p2, v2

    const-string v5, "action_category"

    invoke-static {v3, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 278
    invoke-static {}, Lcom/mimikko/servant/utils/a;->ayI()Ljava/util/List;

    move-result-object p2

    .line 279
    invoke-static {p2}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p2

    sget-object v0, Lcom/mimikko/servant/utils/-$$Lambda$HCpY1-1YJyZHUexlEJxG9Xb1PGk;->INSTANCE:Lcom/mimikko/servant/utils/-$$Lambda$HCpY1-1YJyZHUexlEJxG9Xb1PGk;

    .line 280
    invoke-virtual {p2, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p2

    .line 281
    invoke-virtual {p2}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object p2

    invoke-virtual {p2}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "action_category="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/mimikko/common/utils/g;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    goto/16 :goto_5

    .line 283
    :cond_2
    array-length v3, p2

    const/4 v5, 0x3

    if-lt v3, v5, :cond_d

    .line 284
    array-length v3, p2

    sub-int/2addr v3, v2

    aget-object v3, p2, v3

    const-string v6, "--miss"

    invoke-static {v3, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    .line 285
    aget-object v6, p2, v2

    .line 288
    :try_start_0
    aget-object v7, p2, v1

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v7, 0x1

    .line 291
    :goto_0
    invoke-static {}, Lcom/mimikko/servant/utils/a;->ayI()Ljava/util/List;

    move-result-object v8

    .line 292
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 293
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/mimikko/servant/models/ActionCategory;

    .line 294
    invoke-virtual {v10}, Lcom/mimikko/servant/models/ActionCategory;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10}, Lcom/mimikko/servant/models/ActionCategory;->getMachineName()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 298
    :cond_3
    const-class v8, Lcom/mimikko/servant/models/ServantActionEntity;

    new-array v10, v4, [Lio/requery/meta/n;

    invoke-virtual {v0, v8, v10}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    sget-object v8, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 299
    invoke-interface {v8, v6}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lio/requery/query/f;

    invoke-interface {v0, v8}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v0

    sget-object v8, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    .line 300
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v8, v7}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lio/requery/query/f;

    invoke-interface {v0, v7}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/ay;

    .line 301
    array-length v7, p2

    const/4 v8, 0x4

    if-gt v7, v8, :cond_4

    array-length v7, p2

    if-ne v7, v8, :cond_5

    if-nez v3, :cond_5

    .line 302
    :cond_4
    sget-object v7, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    aget-object v5, p2, v5

    invoke-interface {v7, v5}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/requery/query/f;

    invoke-interface {v0, v5}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/ay;

    .line 304
    :cond_5
    array-length v5, p2

    const/4 v7, 0x5

    if-gt v5, v7, :cond_6

    array-length v5, p2

    if-ne v5, v7, :cond_7

    if-nez v3, :cond_7

    .line 305
    :cond_6
    sget-object v5, Lcom/mimikko/servant/models/ServantActionEntity;->CATEGORY_ID:Lio/requery/meta/n;

    aget-object p2, p2, v8

    invoke-interface {v5, p2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/f;

    invoke-interface {v0, p2}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Lio/requery/query/ay;

    .line 308
    :cond_7
    invoke-static {v6}, Lcom/mimikko/servant/utils/g;->ki(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 309
    invoke-interface {v0}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/brc;

    invoke-virtual {v0}, Ldef/brc;->ve()Ljava/util/List;

    move-result-object v0

    .line 310
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 311
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mimikko/servant/models/ServantActionEntity;

    .line 312
    invoke-virtual {v6}, Lcom/mimikko/servant/models/ServantActionEntity;->getSoundPath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_9

    const-string v7, ""

    goto :goto_3

    :cond_9
    new-array v7, v1, [Ljava/lang/String;

    aput-object p2, v7, v4

    .line 313
    invoke-virtual {v6}, Lcom/mimikko/servant/models/ServantActionEntity;->getSoundPath()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v2

    invoke-static {v7}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 314
    :goto_3
    invoke-virtual {v6}, Lcom/mimikko/servant/models/ServantActionEntity;->getMotionPath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_a

    const-string v8, ""

    goto :goto_4

    :cond_a
    new-array v8, v1, [Ljava/lang/String;

    aput-object p2, v8, v4

    .line 315
    invoke-virtual {v6}, Lcom/mimikko/servant/models/ServantActionEntity;->getMotionPath()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v2

    invoke-static {v8}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 316
    :goto_4
    invoke-static {v7}, Ldef/aum;->eR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 317
    new-instance v11, Lcom/mimikko/servant/models/DumpAction;

    invoke-direct {v11, v6}, Lcom/mimikko/servant/models/DumpAction;-><init>(Lcom/mimikko/servant/models/ServantAction;)V

    .line 318
    invoke-virtual {v6}, Lcom/mimikko/servant/models/ServantActionEntity;->getCategoryId()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iput-object v6, v11, Lcom/mimikko/servant/models/DumpAction;->actionName:Ljava/lang/String;

    .line 319
    invoke-static {v7}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result v6

    iput-boolean v6, v11, Lcom/mimikko/servant/models/DumpAction;->soundExist:Z

    .line 320
    invoke-static {v10}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result v6

    iput-boolean v6, v11, Lcom/mimikko/servant/models/DumpAction;->lipsExist:Z

    .line 321
    invoke-static {v8}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result v6

    iput-boolean v6, v11, Lcom/mimikko/servant/models/DumpAction;->motionExist:Z

    if-eqz v3, :cond_b

    .line 322
    iget-boolean v6, v11, Lcom/mimikko/servant/models/DumpAction;->soundExist:Z

    if-eqz v6, :cond_b

    iget-boolean v6, v11, Lcom/mimikko/servant/models/DumpAction;->lipsExist:Z

    if-eqz v6, :cond_b

    iget-boolean v6, v11, Lcom/mimikko/servant/models/DumpAction;->motionExist:Z

    if-nez v6, :cond_8

    .line 323
    :cond_b
    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 326
    :cond_c
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "actions="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcom/mimikko/common/utils/g;->W(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    :cond_d
    :goto_5
    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/io/PrintWriter;)V
    .locals 4

    .line 171
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v0

    const-class v1, Lcom/mimikko/servant/models/ServantActionEntity;

    const/4 v2, 0x0

    new-array v3, v2, [Lio/requery/meta/n;

    .line 172
    invoke-virtual {v0, v1, v3}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->CATEGORY_ID:Lio/requery/meta/n;

    .line 173
    invoke-interface {v1, p2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/f;

    invoke-interface {v0, p2}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p2

    sget-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 174
    invoke-interface {v0, p1}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/f;

    invoke-interface {p2, p1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/ay;

    sget-object p2, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    .line 175
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/f;

    invoke-interface {p1, p2}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/ay;

    sget-object p2, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 176
    invoke-interface {p2, p4}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/f;

    invoke-interface {p1, p2}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/ay;

    sget-object p2, Lcom/mimikko/servant/models/ServantActionEntity;->DOC:Lio/requery/meta/n;

    .line 177
    invoke-interface {p2, p5}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/f;

    invoke-interface {p1, p2}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/requery/query/ay;

    .line 178
    invoke-interface {p1}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/brc;

    invoke-virtual {p1}, Ldef/brc;->ve()Ljava/util/List;

    move-result-object p1

    .line 179
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-nez p2, :cond_0

    const-string p1, "debugAction not find action"

    .line 180
    invoke-direct {p0, p6, p1}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void

    .line 183
    :cond_0
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/models/ServantActionEntity;

    .line 184
    invoke-virtual {p0, p6, p1}, Lcom/mimikko/servant/utils/d;->a(Ljava/io/PrintWriter;Lcom/mimikko/servant/models/ServantAction;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/servant/utils/d;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/mimikko/servant/utils/d;->dkj:Z

    return p0
.end method

.method private a(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)Z
    .locals 4

    const/4 p1, 0x0

    if-eqz p3, :cond_3

    .line 343
    array-length v0, p3

    const/4 v1, 0x3

    if-lt v0, v1, :cond_3

    aget-object v0, p3, p1

    const-string v1, "--debug"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, 0x1

    .line 346
    aget-object v0, p3, p1

    const-string v1, "log"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_1

    .line 347
    aget-object p3, p3, v1

    const-string v0, "open"

    invoke-static {p3, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p3

    .line 348
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "open log = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 349
    invoke-static {p3}, Ldef/bjm;->setDebug(Z)V

    .line 350
    invoke-static {p3}, Ldef/bhr;->setDebug(Z)V

    goto :goto_0

    .line 351
    :cond_1
    aget-object v0, p3, p1

    const-string v2, "dev"

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 352
    aget-object v0, p3, v1

    const-string v2, "open"

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    .line 353
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "open develop = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 354
    aget-object p2, p3, v1

    const-string p3, "open"

    invoke-static {p2, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    sput-boolean p2, Ldef/bgp;->cST:Z

    :cond_2
    :goto_0
    return p1

    :cond_3
    :goto_1
    return p1
.end method

.method private ayL()V
    .locals 3

    const-string v0, "action_debug_mode"

    .line 137
    invoke-direct {p0, v0}, Lcom/mimikko/servant/utils/d;->jR(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "action_debug_mode"

    const/4 v2, 0x1

    .line 138
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 139
    iget-object v1, p0, Lcom/mimikko/servant/utils/d;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/mimikko/servant/utils/g;->k(Landroid/content/Context;Landroid/content/Intent;)Z

    return-void
.end method

.method private ayM()V
    .locals 3

    const-string v0, "action_debug_mode"

    .line 143
    invoke-direct {p0, v0}, Lcom/mimikko/servant/utils/d;->jR(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "action_debug_mode"

    const/4 v2, 0x0

    .line 144
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 145
    iget-object v1, p0, Lcom/mimikko/servant/utils/d;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/mimikko/servant/utils/g;->k(Landroid/content/Context;Landroid/content/Intent;)Z

    return-void
.end method

.method private ayN()V
    .locals 5

    .line 413
    iget-object v0, p0, Lcom/mimikko/servant/utils/d;->dgM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 416
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/utils/d;->dgM:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/models/ServantAction;

    .line 417
    iget-object v2, p0, Lcom/mimikko/servant/utils/d;->dgM:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 418
    iget-object v2, p0, Lcom/mimikko/servant/utils/d;->dki:Ljava/io/PrintWriter;

    invoke-virtual {p0, v2, v0}, Lcom/mimikko/servant/utils/d;->a(Ljava/io/PrintWriter;Lcom/mimikko/servant/models/ServantAction;)V

    .line 419
    iget-object v2, p0, Lcom/mimikko/servant/utils/d;->dgM:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 420
    invoke-virtual {p0}, Lcom/mimikko/servant/utils/d;->ayR()V

    goto :goto_0

    .line 422
    :cond_1
    iget-object v2, p0, Lcom/mimikko/servant/utils/d;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Lcom/mimikko/servant/models/ServantAction;->getDurMsec()I

    move-result v0

    add-int/lit16 v0, v0, 0x3e8

    int-to-long v3, v0

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :goto_0
    return-void
.end method

.method static synthetic b(Lcom/mimikko/servant/utils/d;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/mimikko/servant/utils/d;->ayN()V

    return-void
.end method

.method private b(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)Z
    .locals 5

    const/4 p1, 0x0

    if-eqz p3, :cond_8

    .line 368
    array-length v0, p3

    const/4 v1, 0x4

    if-lt v0, v1, :cond_8

    aget-object v0, p3, p1

    const-string v2, "--sp"

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 371
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/utils/d;->mContext:Landroid/content/Context;

    const/4 v2, 0x1

    aget-object v3, p3, v2

    invoke-virtual {v0, v3, p1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const/4 v0, 0x2

    .line 372
    aget-object v0, p3, v0

    const/4 v3, 0x3

    .line 373
    aget-object v3, p3, v3

    .line 374
    array-length v4, p3

    if-le v4, v1, :cond_1

    aget-object p3, p3, v1

    goto :goto_0

    :cond_1
    const-string p3, "String"

    .line 375
    :goto_0
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v4, "remove"

    .line 376
    invoke-static {v0, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 377
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p3, "toggleSps clear all"

    .line 378
    invoke-direct {p0, p2, p3}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_2
    const-string v4, "remove"

    .line 379
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 380
    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    :cond_3
    const-string v4, "int"

    .line 381
    invoke-static {p3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 382
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-interface {v1, v0, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    :cond_4
    const-string v4, "float"

    .line 383
    invoke-static {p3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 384
    invoke-static {v3}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result p3

    invoke-interface {v1, v0, p3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    :cond_5
    const-string v4, "long"

    .line 385
    invoke-static {p3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 386
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    int-to-long v3, p3

    invoke-interface {v1, v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    :cond_6
    const-string v4, "boolean"

    .line 387
    invoke-static {p3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_7

    .line 388
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    invoke-interface {v1, v0, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 390
    :cond_7
    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 392
    :goto_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "toggleSps key="

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", value="

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    return v2

    :cond_8
    :goto_2
    return p1
.end method

.method private c(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .locals 5

    .line 151
    :try_start_0
    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 157
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object v2

    const-class v3, Lcom/mimikko/servant/models/ServantActionEntity;

    const/4 v4, 0x0

    new-array v4, v4, [Lio/requery/meta/n;

    .line 158
    invoke-virtual {v2, v3, v4}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object v2

    sget-object v3, Lcom/mimikko/servant/models/ServantActionEntity;->ID:Lio/requery/meta/n;

    .line 159
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v3, v0}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/requery/query/f;

    invoke-interface {v2, v0}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object v0

    .line 160
    invoke-interface {v0}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/brc;

    invoke-virtual {v0}, Ldef/brc;->aHI()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/models/ServantActionEntity;

    if-nez v0, :cond_0

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "can not found servant action from actionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void

    .line 165
    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/mimikko/servant/utils/d;->a(Ljava/io/PrintWriter;Lcom/mimikko/servant/models/ServantAction;)V

    return-void

    :catch_0
    const-string p2, "actionId must be Long"

    .line 153
    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void
.end method

.method private d(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .locals 3

    .line 188
    invoke-static {p2}, Lcom/mimikko/servant/utils/a;->jO(Ljava/lang/String;)Lcom/mimikko/servant/models/ActionCategory;

    move-result-object v0

    if-nez v0, :cond_0

    .line 190
    invoke-static {p2}, Lcom/mimikko/servant/utils/a;->jP(Ljava/lang/String;)Lcom/mimikko/servant/models/ActionCategory;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "can not found category ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "]"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void

    .line 196
    :cond_1
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axp()Ldef/bra;

    move-result-object p2

    const-class v1, Lcom/mimikko/servant/models/ServantActionEntity;

    const/4 v2, 0x0

    new-array v2, v2, [Lio/requery/meta/n;

    .line 197
    invoke-virtual {p2, v1, v2}, Ldef/bra;->a(Ljava/lang/Class;[Lio/requery/meta/n;)Lio/requery/query/aq;

    move-result-object p2

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->CATEGORY_ID:Lio/requery/meta/n;

    .line 198
    invoke-virtual {v0}, Lcom/mimikko/servant/models/ActionCategory;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {p2, v1}, Lio/requery/query/aq;->g(Lio/requery/query/f;)Lio/requery/query/ay;

    move-result-object p2

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    iget-object v2, p0, Lcom/mimikko/servant/utils/d;->mContext:Landroid/content/Context;

    .line 199
    invoke-static {v2}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fy(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {p2, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/ay;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    .line 200
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->getServantLevel()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {p2, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/ay;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 201
    invoke-static {}, Lcom/mimikko/servant/utils/g;->axF()Lcom/mimikko/servant/utils/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/servant/utils/f;->azc()Lcom/mimikko/common/config/enums/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mimikko/common/config/enums/Language;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lio/requery/meta/n;->bY(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/requery/query/f;

    invoke-interface {p2, v1}, Lio/requery/query/ay;->a(Lio/requery/query/f;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/requery/query/ay;

    .line 202
    invoke-interface {p2}, Lio/requery/query/ay;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ldef/brc;

    invoke-virtual {p2}, Ldef/brc;->ve()Ljava/util/List;

    move-result-object p2

    .line 203
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 204
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "can not found actions from category name ["

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/mimikko/servant/models/ActionCategory;->getMachineName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void

    .line 207
    :cond_2
    iput-object p1, p0, Lcom/mimikko/servant/utils/d;->dki:Ljava/io/PrintWriter;

    .line 208
    invoke-virtual {p0, p2}, Lcom/mimikko/servant/utils/d;->bx(Ljava/util/List;)V

    return-void
.end method

.method private e(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServantDebugUtils "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->write(Ljava/lang/String;)V

    :cond_0
    const-string p1, "ServantDebugUtils"

    .line 254
    invoke-static {p1, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static hc(Landroid/content/Context;)Lcom/mimikko/servant/utils/d;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param

    .line 59
    sget-object v0, Lcom/mimikko/servant/utils/d;->dkh:Lcom/mimikko/servant/utils/d;

    if-nez v0, :cond_1

    .line 60
    const-class v0, Lcom/mimikko/servant/utils/d;

    monitor-enter v0

    .line 61
    :try_start_0
    sget-object v1, Lcom/mimikko/servant/utils/d;->dkh:Lcom/mimikko/servant/utils/d;

    if-nez v1, :cond_0

    .line 62
    new-instance v1, Lcom/mimikko/servant/utils/d;

    invoke-direct {v1, p0}, Lcom/mimikko/servant/utils/d;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mimikko/servant/utils/d;->dkh:Lcom/mimikko/servant/utils/d;

    .line 64
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 66
    :cond_1
    :goto_0
    sget-object p0, Lcom/mimikko/servant/utils/d;->dkh:Lcom/mimikko/servant/utils/d;

    return-object p0
.end method

.method private jR(Ljava/lang/String;)Landroid/content/Intent;
    .locals 3
    .param p1    # Ljava/lang/String;
        .annotation build Lio/reactivex/annotations/NonNull;
        .end annotation
    .end param

    .line 77
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mimikko/servant/utils/d;->mContext:Landroid/content/Context;

    const-class v2, Lcom/mimikko/servant/service/ServantControllerService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 78
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method


# virtual methods
.method public a(Ljava/io/PrintWriter;Lcom/mimikko/servant/models/ServantAction;)V
    .locals 7
    .param p1    # Ljava/io/PrintWriter;
        .annotation build Lio/reactivex/annotations/Nullable;
        .end annotation
    .end param

    .line 213
    invoke-virtual {p2}, Lcom/mimikko/servant/models/ServantAction;->getCategoryId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/servant/utils/a;->jP(Ljava/lang/String;)Lcom/mimikko/servant/models/ActionCategory;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p2, "debugAction not find actionCategory"

    .line 215
    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v1, 0x2

    .line 218
    sget-object v2, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->STREAM_MUSIC:Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;

    .line 219
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/servant_library/enums/StreamType;->getType()I

    move-result v2

    .line 220
    invoke-virtual {v0}, Lcom/mimikko/servant/models/ActionCategory;->getMachineName()Ljava/lang/String;

    move-result-object v3

    .line 218
    invoke-static {p2, v1, v2, v3}, Lcom/mimikko/servant/utils/g;->a(Lcom/mimikko/servant/models/ServantAction;IILjava/lang/String;)Lcom/mimikko/mimikkoui/servant_service/ServantOrder;

    move-result-object v1

    .line 222
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result v2

    .line 223
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getMotionPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result v3

    .line 224
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldef/aum;->eR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldef/bgw;->ih(Ljava/lang/String;)Z

    move-result v4

    if-nez v2, :cond_1

    .line 226
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "debugAction sound not exist sound="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getSoundPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    :cond_1
    if-nez v4, :cond_2

    const-string v5, "debugAction lipsync not exist"

    .line 229
    invoke-direct {p0, p1, v5}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    :cond_2
    if-nez v3, :cond_3

    .line 232
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "debugAction motion not exist motion="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->getMotionPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 234
    :cond_3
    new-instance v5, Lcom/mimikko/servant/models/DumpAction;

    invoke-direct {v5, p2}, Lcom/mimikko/servant/models/DumpAction;-><init>(Lcom/mimikko/servant/models/ServantAction;)V

    .line 235
    invoke-virtual {v0}, Lcom/mimikko/servant/models/ActionCategory;->getMachineName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v5, Lcom/mimikko/servant/models/DumpAction;->actionName:Ljava/lang/String;

    .line 236
    iput-boolean v2, v5, Lcom/mimikko/servant/models/DumpAction;->soundExist:Z

    .line 237
    iput-boolean v4, v5, Lcom/mimikko/servant/models/DumpAction;->lipsExist:Z

    .line 238
    iput-boolean v4, v5, Lcom/mimikko/servant/models/DumpAction;->motionExist:Z

    .line 239
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "debugAction="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    if-nez v3, :cond_4

    if-nez v2, :cond_4

    return-void

    :cond_4
    const/4 p1, 0x1

    .line 244
    invoke-virtual {v1, p1}, Lcom/mimikko/mimikkoui/servant_service/ServantOrder;->setNeedPlaySound(Z)V

    const-string p1, "action_servant_order"

    .line 245
    invoke-direct {p0, p1}, Lcom/mimikko/servant/utils/d;->jR(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "action_servant_order"

    .line 246
    invoke-virtual {p1, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 247
    iget-object p2, p0, Lcom/mimikko/servant/utils/d;->mContext:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public ayO()V
    .locals 1

    .line 435
    invoke-direct {p0}, Lcom/mimikko/servant/utils/d;->ayL()V

    const/4 v0, 0x1

    .line 436
    iput-boolean v0, p0, Lcom/mimikko/servant/utils/d;->dkj:Z

    .line 437
    invoke-direct {p0}, Lcom/mimikko/servant/utils/d;->ayN()V

    return-void
.end method

.method public ayP()Z
    .locals 1

    .line 445
    iget-object v0, p0, Lcom/mimikko/servant/utils/d;->dgM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public ayQ()V
    .locals 1

    const/4 v0, 0x0

    .line 449
    iput-boolean v0, p0, Lcom/mimikko/servant/utils/d;->dkj:Z

    .line 450
    invoke-direct {p0}, Lcom/mimikko/servant/utils/d;->ayM()V

    return-void
.end method

.method public ayR()V
    .locals 1

    const/4 v0, 0x0

    .line 454
    iput-boolean v0, p0, Lcom/mimikko/servant/utils/d;->dkj:Z

    const/4 v0, 0x0

    .line 455
    iput-object v0, p0, Lcom/mimikko/servant/utils/d;->dki:Ljava/io/PrintWriter;

    .line 456
    invoke-direct {p0}, Lcom/mimikko/servant/utils/d;->ayM()V

    return-void
.end method

.method public bx(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/mimikko/servant/models/ServantAction;",
            ">;)V"
        }
    .end annotation

    .line 427
    iget-object v0, p0, Lcom/mimikko/servant/utils/d;->dgM:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 428
    iget-object v0, p0, Lcom/mimikko/servant/utils/d;->dgM:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 p1, 0x1

    .line 429
    iput-boolean p1, p0, Lcom/mimikko/servant/utils/d;->dkj:Z

    .line 430
    invoke-direct {p0}, Lcom/mimikko/servant/utils/d;->ayL()V

    .line 431
    invoke-direct {p0}, Lcom/mimikko/servant/utils/d;->ayN()V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 11

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dump args="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/mimikko/servant/utils/d;->e(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 104
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/utils/d;->a(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 107
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/servant/utils/d;->b(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    .line 110
    :cond_1
    array-length p1, p3

    if-eqz p1, :cond_a

    invoke-static {}, Ldef/bgp;->afV()Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 113
    aget-object v0, p3, p1

    const-string v1, "--start"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 114
    invoke-direct {p0}, Lcom/mimikko/servant/utils/d;->ayL()V

    goto/16 :goto_0

    .line 115
    :cond_3
    aget-object v0, p3, p1

    const-string v1, "--end"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 116
    invoke-direct {p0}, Lcom/mimikko/servant/utils/d;->ayM()V

    .line 117
    invoke-virtual {p0}, Lcom/mimikko/servant/utils/d;->ayR()V

    goto :goto_0

    .line 118
    :cond_4
    array-length v0, p3

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5

    .line 119
    iget-object p2, p0, Lcom/mimikko/servant/utils/d;->mContext:Landroid/content/Context;

    aget-object p1, p3, p1

    invoke-static {p2, p1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->Q(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 120
    :cond_5
    aget-object v0, p3, p1

    const-string v2, "--dump"

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 121
    invoke-direct {p0, p2, p3}, Lcom/mimikko/servant/utils/d;->a(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_0

    .line 122
    :cond_6
    array-length v0, p3

    const/4 v2, 0x2

    if-ne v0, v2, :cond_7

    aget-object v0, p3, p1

    const-string v3, "actionId"

    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 123
    aget-object p1, p3, v1

    invoke-direct {p0, p2, p1}, Lcom/mimikko/servant/utils/d;->c(Ljava/io/PrintWriter;Ljava/lang/String;)V

    goto :goto_0

    .line 124
    :cond_7
    array-length v0, p3

    if-ne v0, v2, :cond_8

    aget-object v0, p3, p1

    const-string v3, "category"

    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 125
    aget-object p1, p3, v1

    invoke-direct {p0, p2, p1}, Lcom/mimikko/servant/utils/d;->d(Ljava/io/PrintWriter;Ljava/lang/String;)V

    goto :goto_0

    .line 126
    :cond_8
    array-length v0, p3

    const/4 v3, 0x5

    if-ne v0, v3, :cond_9

    .line 127
    aget-object v5, p3, p1

    .line 128
    aget-object v6, p3, v1

    .line 129
    aget-object p1, p3, v2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 p1, 0x3

    .line 130
    aget-object v8, p3, p1

    const/4 p1, 0x4

    .line 131
    aget-object v9, p3, p1

    move-object v4, p0

    move-object v10, p2

    .line 132
    invoke-direct/range {v4 .. v10}, Lcom/mimikko/servant/utils/d;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/io/PrintWriter;)V

    :cond_9
    :goto_0
    return-void

    :cond_a
    :goto_1
    return-void
.end method

.method public isPlaying()Z
    .locals 1

    .line 441
    iget-boolean v0, p0, Lcom/mimikko/servant/utils/d;->dkj:Z

    return v0
.end method
