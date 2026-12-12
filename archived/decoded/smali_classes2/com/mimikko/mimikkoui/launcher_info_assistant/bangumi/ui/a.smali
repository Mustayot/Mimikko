.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;
.super Ldef/bfw;
.source "AllBangumPageFragment.java"

# interfaces
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;
.implements Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;
.implements Lskin/support/widget/g;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;,
        Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BangumListFragment"

.field public static final cvh:Ljava/lang/String; = "tab_model"


# instance fields
.field cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

.field private cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

.field private cvk:Landroid/support/v7/widget/RecyclerView$ItemDecoration;

.field private cvl:Landroid/support/v7/widget/RecyclerView$ItemDecoration;

.field private cvm:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;

.field private cvn:Landroid/graphics/Point;

.field private mDialog:Landroid/app/Dialog;

.field private mRecyclerView:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 55
    invoke-direct {p0}, Ldef/bfw;-><init>()V

    .line 68
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvn:Landroid/graphics/Point;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)Landroid/graphics/Point;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvn:Landroid/graphics/Point;

    return-object p0
.end method

.method public static a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;)Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;
    .locals 3
    .param p0    # Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 73
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;-><init>()V

    .line 74
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "tab_model"

    .line 75
    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 76
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private a(Lcom/mimikko/common/bean/a;)V
    .locals 2
    .param p1    # Lcom/mimikko/common/bean/a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 213
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 214
    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 215
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$a$oi4lWoUNgIvLqFXYMg5hBug9-Ow;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$a$oi4lWoUNgIvLqFXYMg5hBug9-Ow;

    invoke-static {p1, v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->a(Landroid/content/Context;Ljava/util/List;Lio/reactivex/functions/Consumer;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/common/bean/a;Landroid/content/DialogInterface;I)V
    .locals 0

    if-nez p3, :cond_0

    .line 229
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->c(Lcom/mimikko/common/bean/a;)V

    goto :goto_0

    .line 231
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->gF(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private aR(Ljava/util/List;)V
    .locals 4
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    .line 152
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 153
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/common/bean/a;

    .line 154
    invoke-virtual {v1}, Lcom/mimikko/common/bean/a;->Xs()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    iget v3, v3, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    if-ne v2, v3, :cond_0

    .line 155
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const-string p1, "BangumListFragment"

    .line 158
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "refreshData .."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    iget-object v2, v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "weekList.size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->clearAll()V

    .line 160
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->addAll(Ljava/util/Collection;)V

    return-void
.end method

.method private static synthetic aT(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 216
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p0

    const/4 v0, 0x2

    .line 217
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const v1, 0x30061

    .line 216
    invoke-virtual {p0, v1, v0}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method private synthetic agD()V
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvm:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;->refresh()V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    return-object p0
.end method

.method private b(Lcom/mimikko/common/bean/a;)V
    .locals 3
    .param p1    # Lcom/mimikko/common/bean/a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 223
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->dismissDialog()V

    .line 225
    new-instance v0, Ldef/bfz$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Ldef/bfz$a;-><init>(Landroid/content/Context;)V

    sget v1, Ldef/bak$o;->bangumi_follow_tip:I

    .line 226
    invoke-virtual {v0, v1}, Ldef/bfz$a;->nM(I)Ldef/bfz$a;

    move-result-object v0

    sget v1, Ldef/bak$c;->bangumi_follow_tip_items:I

    new-instance v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$a$jIG1MK88zPVRzuZdAOn1Wwf9M3U;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$a$jIG1MK88zPVRzuZdAOn1Wwf9M3U;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/common/bean/a;)V

    .line 227
    invoke-virtual {v0, v1, v2}, Ldef/bfz$a;->d(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 233
    invoke-virtual {p1, v0, v1}, Ldef/bfz$a;->b(ILandroid/content/DialogInterface$OnClickListener;)Ldef/bfz$a;

    move-result-object p1

    .line 234
    invoke-virtual {p1}, Ldef/bfz$a;->atN()Ldef/bfz;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private c(Lcom/mimikko/common/bean/a;)V
    .locals 4

    .line 245
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    .line 246
    invoke-static {v0}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleDataStore(Landroid/content/Context;)Ldef/bra;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object v1

    .line 245
    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getScheduleByBanId(Ldef/bra;Ljava/lang/String;)Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    move-result-object v0

    if-nez v0, :cond_1

    .line 248
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    sget-object v1, Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;->BAN:Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->produceSchedule(Landroid/content/Context;Lcom/mimikko/mimikkoui/schedule_library/enums/ScheduleType;)Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;

    move-result-object v0

    .line 249
    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->Xs()I

    move-result v1

    invoke-static {v1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils;->getWeekDay(I)Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils$WeekDay;->getMask()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setRepeatWeek(I)V

    .line 250
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->Xt()Ljava/lang/String;

    move-result-object v2

    sget v3, Ldef/bak$o;->dateformat_hour_minute:I

    invoke-static {v1, v2, v3}, Ldef/bgs;->g(Landroid/content/Context;Ljava/lang/String;I)Ljava/util/Calendar;

    move-result-object v1

    if-nez v1, :cond_0

    const-string v0, "BangumListFragment"

    .line 253
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "turnToServantBgmTip can not formate date ban="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bjm;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 256
    :cond_0
    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setTimeLong(J)V

    .line 257
    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setDoc(Ljava/lang/String;)V

    .line 258
    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/schedule_library/beans/models/ScheduleEntity;->setTypeExtra(Ljava/lang/String;)V

    .line 259
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string v1, "/schedule/edit"

    invoke-virtual {p1, v1}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    const v1, 0x8000

    .line 260
    invoke-virtual {p1, v1}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p1

    const-string v1, "schedule"

    .line 261
    invoke-virtual {p1, v1, v0}, Ldef/att;->c(Ljava/lang/String;Landroid/os/Parcelable;)Ldef/att;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    const/16 v1, 0x6f

    .line 262
    invoke-virtual {p1, v0, v1}, Ldef/att;->o(Landroid/content/Context;I)V

    return-void

    :cond_1
    return-void
.end method

.method private dismissDialog()V
    .locals 1

    .line 238
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 239
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 241
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private gF(Ljava/lang/String;)V
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 268
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->G(Landroid/content/Context;Ljava/lang/String;)Z

    .line 269
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const v1, 0x30061

    invoke-virtual {p1, v1, v0}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$jIG1MK88zPVRzuZdAOn1Wwf9M3U(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Lcom/mimikko/common/bean/a;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->a(Lcom/mimikko/common/bean/a;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic lambda$oi4lWoUNgIvLqFXYMg5hBug9-Ow(Ljava/util/List;)V
    .locals 0

    invoke-static {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->aT(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic lambda$tLP98_PdA5RBNw9aWikqkEVkHVo(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->agD()V

    return-void
.end method

.method public static p(IIII)Landroid/content/res/ColorStateList;
    .locals 7
    .param p0    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    const/4 v0, 0x4

    .line 281
    new-array v1, v0, [[I

    const/4 v2, 0x2

    .line 282
    new-array v3, v2, [I

    fill-array-data v3, :array_0

    const/4 v4, 0x0

    aput-object v3, v1, v4

    .line 283
    new-array v3, v2, [I

    fill-array-data v3, :array_1

    const/4 v5, 0x1

    aput-object v3, v1, v5

    .line 284
    new-array v3, v2, [I

    fill-array-data v3, :array_2

    aput-object v3, v1, v2

    .line 285
    new-array v3, v2, [I

    fill-array-data v3, :array_3

    const/4 v6, 0x3

    aput-object v3, v1, v6

    .line 286
    new-array v0, v0, [I

    aput p0, v0, v4

    aput p1, v0, v5

    aput p2, v0, v2

    aput p3, v0, v6

    .line 287
    new-instance p0, Landroid/content/res/ColorStateList;

    invoke-direct {p0, v1, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object p0

    nop

    :array_0
    .array-data 4
        -0x10100a7
        -0x10100a1
    .end array-data

    :array_1
    .array-data 4
        0x10100a7
        -0x10100a1
    .end array-data

    :array_2
    .array-data 4
        -0x10100a7
        0x10100a1
    .end array-data

    :array_3
    .array-data 4
        0x10100a7
        0x10100a1
    .end array-data
.end method


# virtual methods
.method public aS(Ljava/util/List;)V
    .locals 0
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    .line 175
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->aR(Ljava/util/List;)V

    return-void
.end method

.method public aeq()V
    .locals 2

    .line 274
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    if-eqz v0, :cond_0

    .line 275
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->co(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public ahz()V
    .locals 3

    const-string v0, "BangumListFragment"

    .line 165
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fetchData..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    iget-object v2, v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public amN()Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;
    .locals 2

    .line 81
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "tab_model"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public amO()V
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->auw()V

    return-void
.end method

.method public amP()V
    .locals 2

    const-string v0, "BangumListFragment"

    const-string v1, "onLoadError"

    .line 180
    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->aut()I

    move-result v0

    if-nez v0, :cond_0

    .line 182
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->auu()V

    :cond_0
    return-void
.end method

.method public amQ()Ljava/util/List;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/common/bean/a;",
            ">;"
        }
    .end annotation

    .line 189
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->getData()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    .line 190
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->getData()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_0
    return-object v0
.end method

.method protected getLayoutId()I
    .locals 1

    .line 121
    sget v0, Ldef/bak$l;->layout_common_list:I

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 86
    invoke-super {p0, p1}, Ldef/bfw;->onCreate(Landroid/os/Bundle;)V

    .line 87
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->amN()Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    const-string p1, "BangumListFragment"

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCrate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    iget-object v1, v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    if-eqz p1, :cond_1

    .line 92
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->getParentFragment()Landroid/support/v4/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvm:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;

    .line 93
    new-instance p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    invoke-direct {p1, p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    .line 94
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/a;)V

    .line 95
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$a$tLP98_PdA5RBNw9aWikqkEVkHVo;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$a$tLP98_PdA5RBNw9aWikqkEVkHVo;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;)V

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 96
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    invoke-virtual {p1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;)V

    .line 97
    new-instance p1, Ldef/bgm;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bak$g;->all_bangumi_list_padding_item:I

    .line 98
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    invoke-direct {p1, v0}, Ldef/bgm;-><init>(I)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvk:Landroid/support/v7/widget/RecyclerView$ItemDecoration;

    .line 99
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvm:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;->ana()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 100
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->amP()V

    goto :goto_0

    .line 102
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvm:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;->amQ()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->aR(Ljava/util/List;)V

    .line 104
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvm:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    iget v0, v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->weekDay:I

    invoke-interface {p1, v0, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$b;->a(ILcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/c$a;)V

    .line 105
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 106
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    invoke-static {v0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v0

    sget v1, Ldef/bak$g;->all_bangumi_list_padding_start:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    sub-int/2addr v0, v1

    sget v1, Ldef/bak$g;->all_bangumi_list_padding_end:I

    .line 107
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    sub-int/2addr v0, p1

    .line 108
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvn:Landroid/graphics/Point;

    int-to-float v1, v0

    const v2, 0x3ee66666    # 0.45f

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Point;->set(II)V

    .line 110
    new-instance p1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    invoke-direct {p1, p0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$b;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvl:Landroid/support/v7/widget/RecyclerView$ItemDecoration;

    return-void

    .line 90
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "null args BanTabModel"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3
    .param p1    # Landroid/view/LayoutInflater;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    const-string v0, "BangumListFragment"

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreateView..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    iget-object v2, v2, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    invoke-super {p0, p1, p2, p3}, Ldef/bfw;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .locals 0

    .line 115
    invoke-super {p0}, Ldef/bfw;->onDestroy()V

    .line 116
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->dismissDialog()V

    return-void
.end method

.method public onItemChildClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 0

    .line 195
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    invoke-virtual {p1, p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/common/bean/a;

    if-nez p1, :cond_0

    return-void

    .line 199
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    .line 200
    sget p3, Ldef/bak$i;->cover:I

    if-ne p2, p3, :cond_1

    .line 201
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getSource()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p3, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/a;->h(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 202
    :cond_1
    sget p3, Ldef/bak$i;->favorite:I

    if-ne p2, p3, :cond_3

    .line 203
    invoke-virtual {p1}, Lcom/mimikko/common/bean/a;->Xw()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 204
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->a(Lcom/mimikko/common/bean/a;)V

    goto :goto_0

    .line 206
    :cond_2
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->b(Lcom/mimikko/common/bean/a;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 133
    invoke-super {p0, p1, p2}, Ldef/bfw;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const-string p2, "BangumListFragment"

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onViewCreated..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvi:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;

    iget-object v1, v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/model/BanTabModel;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    sget p2, Ldef/bak$i;->recycler_view:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/RecyclerView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    .line 137
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    new-instance p2, Landroid/support/v7/widget/LinearLayoutManager;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    .line 138
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvk:Landroid/support/v7/widget/RecyclerView$ItemDecoration;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 139
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvl:Landroid/support/v7/widget/RecyclerView$ItemDecoration;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 140
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->cvj:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a$a;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 143
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 144
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    sget v0, Ldef/bak$g;->all_bangumi_list_padding_top:I

    .line 145
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    sget v1, Ldef/bak$g;->all_bangumi_list_padding_bottom:I

    .line 147
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    const/4 v1, 0x0

    .line 144
    invoke-virtual {p2, v1, v0, v1, p1}, Landroid/support/v7/widget/RecyclerView;->setPadding(IIII)V

    .line 148
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/a;->mRecyclerView:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {p1, v1}, Landroid/support/v7/widget/RecyclerView;->setClipToPadding(Z)V

    return-void
.end method
