.class public Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;
.source "SignRecordActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    eV = 0x1
    path = "/checkin/record"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SignRecordActivity"

.field private static final bWb:I = 0x1e

.field public static final bWc:Z = false

.field private static final bWd:Z = true

.field private static final bWe:J = 0x1b7740L


# instance fields
.field private bVZ:Ljava/text/SimpleDateFormat;

.field private bWa:Ljava/text/SimpleDateFormat;

.field private bWf:Landroid/support/v7/widget/RecyclerView;

.field private bWg:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

.field private bWh:Ldef/awc;

.field private bWi:Z

.field private bWj:J

.field private mStartTime:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 48
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity;-><init>()V

    .line 51
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy\u5e74MM\u6708dd\u65e5"

    sget-object v2, Ljava/util/Locale;->CHINESE:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bVZ:Ljava/text/SimpleDateFormat;

    .line 52
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->CHINESE:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWa:Ljava/text/SimpleDateFormat;

    const-wide/16 v0, 0x0

    .line 62
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->mStartTime:J

    const/4 v2, 0x0

    .line 64
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWi:Z

    .line 65
    iput-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWj:J

    return-void
.end method

.method private a(Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;",
            ">;"
        }
    .end annotation

    const-string v0, "processData"

    .line 200
    invoke-static {v0}, Ldef/bhr;->ix(Ljava/lang/String;)V

    .line 201
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getStartTime()J

    move-result-wide v0

    .line 202
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getEndTime()J

    move-result-wide v2

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getReigstTime()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 204
    invoke-direct {p0, v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->ce(J)Ljava/util/Calendar;

    move-result-object v0

    .line 205
    invoke-direct {p0, v2, v3}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->ce(J)Ljava/util/Calendar;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x6

    .line 206
    invoke-virtual {v0, v3, v2}, Ljava/util/Calendar;->add(II)V

    .line 207
    invoke-static {v1, v0}, Ldef/bgs;->e(Ljava/util/Calendar;Ljava/util/Calendar;)I

    move-result v4

    const-string v5, "SignRecordActivity"

    .line 208
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " processData diffDay = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " startDay = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " endDay = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 208
    invoke-static {v5, v6}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getSignRecords()Ljava/util/List;

    move-result-object p1

    .line 213
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x1

    sub-long/2addr v5, v7

    .line 214
    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v7

    .line 213
    invoke-direct {p0, v5, v6, v7, v8}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->v(JJ)Ljava/util/List;

    move-result-object v1

    const-string v5, "SignRecordActivity"

    .line 216
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " processData serverSignRecords = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " localSignRecords = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 216
    invoke-static {v5, v6}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 220
    new-instance v6, Landroid/util/SparseArray;

    invoke-direct {v6}, Landroid/util/SparseArray;-><init>()V

    .line 221
    new-instance v7, Landroid/util/SparseArray;

    invoke-direct {v7}, Landroid/util/SparseArray;-><init>()V

    .line 222
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;

    .line 223
    invoke-virtual {v8}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;->getSignTime()J

    move-result-wide v9

    invoke-static {v9, v10}, Ldef/awb;->cc(J)I

    move-result v9

    invoke-virtual {v6, v9, v8}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_0

    .line 225
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    .line 226
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->avy()J

    move-result-wide v8

    invoke-static {v8, v9}, Ldef/awb;->cc(J)I

    move-result v8

    invoke-virtual {v7, v8, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1

    .line 229
    :cond_1
    invoke-static {}, Ldef/awb;->getCalendar()Ljava/util/Calendar;

    move-result-object p1

    .line 230
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v0, 0x1

    :goto_2
    if-gt v0, v4, :cond_4

    const/4 v1, -0x1

    .line 232
    invoke-virtual {p1, v3, v1}, Ljava/util/Calendar;->add(II)V

    .line 233
    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v8

    .line 234
    invoke-static {v8, v9}, Ldef/awb;->cc(J)I

    move-result v1

    .line 237
    invoke-virtual {v6, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;

    if-eqz v10, :cond_2

    .line 238
    invoke-virtual {v10}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordBean;->getSignTime()J

    move-result-wide v8

    const/4 v1, 0x2

    invoke-direct {p0, v8, v9, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->j(JI)Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 239
    :cond_2
    invoke-virtual {v7, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    if-eqz v1, :cond_3

    .line 240
    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->avy()J

    move-result-wide v8

    const/4 v1, 0x3

    invoke-direct {p0, v8, v9, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->j(JI)Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 242
    :cond_3
    invoke-direct {p0, v8, v9, v2}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->j(JI)Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    const-string p1, "SignRecordActivity"

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " processData complete data size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "processData"

    .line 246
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-object v5
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;Z)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->cP(Z)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;ZLcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->a(ZLcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;)V

    return-void
.end method

.method private a(ZLcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;)V
    .locals 5

    const-string v0, "SignRecordActivity"

    .line 161
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " onLoadSuccess startTime = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getStartTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ldef/bgs;->cA(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " , endTime = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getEndTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ldef/bgs;->cA(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " , reigstTime = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getReigstTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ldef/bgs;->cA(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 161
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWj:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 165
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getStartTime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWj:J

    .line 168
    :cond_0
    invoke-direct {p0, p2}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;)Ljava/util/List;

    move-result-object v0

    .line 170
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-gtz v1, :cond_1

    .line 171
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWg:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->auv()V

    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 176
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWg:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->addData(Ljava/util/Collection;)V

    goto :goto_0

    .line 178
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWg:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->setNewData(Ljava/util/List;)V

    .line 184
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWg:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->loadMoreEnd()V

    .line 187
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getEndTime()J

    move-result-wide p1

    const-wide/16 v0, 0x1

    sub-long/2addr p1, v0

    iput-wide p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->mStartTime:J

    return-void
.end method

.method private abZ()V
    .locals 5

    .line 106
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 109
    :cond_0
    sget v0, Ldef/auu$i;->rlv_signin_record_header:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 110
    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 111
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41c80000    # 25.0f

    invoke-static {v1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    .line 112
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    .line 113
    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    .line 112
    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 114
    sget v0, Ldef/auu$i;->main_content:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 115
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 116
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 117
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private synthetic acb()V
    .locals 1

    const/4 v0, 0x0

    .line 101
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->cO(Z)V

    return-void
.end method

.method private synthetic acc()V
    .locals 1

    const/4 v0, 0x1

    .line 99
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->cO(Z)V

    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;Z)Z
    .locals 0

    .line 48
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWi:Z

    return p1
.end method

.method private cO(Z)V
    .locals 4

    .line 131
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWi:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 134
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWi:Z

    const-string v0, "SignRecordActivity"

    const-string v1, " request"

    .line 135
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWh:Ldef/awc;

    iget-wide v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->mStartTime:J

    const/16 v3, 0x1e

    invoke-interface {v0, v1, v2, v3}, Ldef/awc;->k(JI)Lio/reactivex/Observable;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;Z)V

    .line 155
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->agL()Ldef/bnu;

    move-result-object p1

    .line 136
    invoke-static {v0, v1, p1}, Lcom/mimikko/common/network/a;->a(Lio/reactivex/Observable;Lio/reactivex/Observer;Ldef/bnu;)V

    return-void
.end method

.method private cP(Z)V
    .locals 1

    const-string v0, "\u6570\u636e\u8bf7\u6c42\u5931\u8d25~"

    .line 191
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->fB(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 193
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWg:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->loadMoreFail()V

    goto :goto_0

    .line 195
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWg:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->auu()V

    :goto_0
    return-void
.end method

.method private ce(J)Ljava/util/Calendar;
    .locals 1

    .line 273
    invoke-static {}, Ldef/awb;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    .line 274
    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 p1, 0x0

    const/16 p2, 0xb

    .line 275
    invoke-virtual {v0, p2, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p2, 0xd

    .line 276
    invoke-virtual {v0, p2, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p2, 0xc

    .line 277
    invoke-virtual {v0, p2, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p2, 0xe

    .line 278
    invoke-virtual {v0, p2, p1}, Ljava/util/Calendar;->set(II)V

    return-object v0
.end method

.method private j(JI)Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;
    .locals 2

    .line 283
    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;

    invoke-direct {v0, p1, p2, p3}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;-><init>(JI)V

    .line 284
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bVZ:Ljava/text/SimpleDateFormat;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->setSignDate(Ljava/lang/String;)V

    .line 285
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWa:Ljava/text/SimpleDateFormat;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecord;->setSignTime(Ljava/lang/String;)V

    return-object v0
.end method

.method public static synthetic lambda$Zvxq1aPrz4vkgAuuQYOnSLO4Nmc(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->acb()V

    return-void
.end method

.method private v(JJ)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;",
            ">;"
        }
    .end annotation

    .line 256
    invoke-static {p1, p2, p3, p4}, Ldef/bjw;->x(JJ)Ljava/util/List;

    move-result-object p1

    .line 257
    iget-wide p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->mStartTime:J

    const-wide/16 v0, 0x0

    cmp-long p4, p2, v0

    if-nez p4, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 261
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 262
    :cond_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    .line 263
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;

    .line 264
    iget-wide v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWj:J

    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/user_library/models/SignRecordInfo;->avy()J

    move-result-wide p3

    sub-long/2addr v0, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide p3

    const-wide/32 v0, 0x1b7740

    cmp-long v2, p3, v0

    if-gtz v2, :cond_1

    .line 265
    invoke-interface {p2}, Ljava/util/Iterator;->remove()V

    :cond_2
    return-object p1

    :cond_3
    :goto_0
    const-string p2, "SignRecordActivity"

    const-string p3, " filterLocalRecord entry !ENABLE_FILTER || mStartTime != 0"

    .line 258
    invoke-static {p2, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public abT()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected abX()I
    .locals 1

    .line 75
    sget v0, Ldef/auu$l;->common_new_toolbar:I

    return v0
.end method

.method public abY()V
    .locals 5

    const/4 v0, 0x1

    .line 85
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->eP(Z)V

    .line 86
    sget v1, Ldef/auu$i;->rlv_signin_record_list:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v7/widget/RecyclerView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWf:Landroid/support/v7/widget/RecyclerView;

    .line 87
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWf:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 88
    sget v1, Ldef/auu$i;->signin_record_subtitle:I

    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 89
    sget v2, Ldef/auu$m;->signin_record_subtitle:I

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {}, Ldef/bjw;->getUserName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v0, v4

    invoke-virtual {p0, v2, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 92
    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;I)V

    .line 93
    sget v1, Ldef/auu$h;->preference_divider:I

    invoke-static {p0, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$a;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 94
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWf:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroid/support/v7/widget/RecyclerView;->addItemDecoration(Landroid/support/v7/widget/RecyclerView$ItemDecoration;)V

    .line 95
    new-instance v0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWg:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWf:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWg:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    .line 101
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWg:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_checkin/function/record/-$$Lambda$SignRecordActivity$Zvxq1aPrz4vkgAuuQYOnSLO4Nmc;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/-$$Lambda$SignRecordActivity$Zvxq1aPrz4vkgAuuQYOnSLO4Nmc;-><init>(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/j;)V

    .line 102
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->abZ()V

    return-void
.end method

.method public aca()V
    .locals 2

    .line 122
    invoke-static {p0}, Lcom/mimikko/common/network/a;->cl(Landroid/content/Context;)Lretrofit2/Retrofit;

    move-result-object v0

    const-class v1, Ldef/awc;

    invoke-virtual {v0, v1}, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/awc;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWh:Ldef/awc;

    .line 123
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWg:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SigninRecordAdapter;->showLoading()V

    .line 125
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bVZ:Ljava/text/SimpleDateFormat;

    invoke-static {}, Ldef/awb;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->bWa:Ljava/text/SimpleDateFormat;

    invoke-static {}, Ldef/awb;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    const/4 v0, 0x0

    .line 127
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->cO(Z)V

    return-void
.end method

.method protected getLayoutId()I
    .locals 1

    .line 70
    sget v0, Ldef/auu$l;->activity_sign_record:I

    return v0
.end method
