.class public Lcom/mimikko/servant/utils/ResumeUtils;
.super Ljava/lang/Object;
.source "ResumeUtils.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/servant_service/IAppResumeService;


# static fields
.field private static final TAG:Ljava/lang/String; = "ResumeUtils"

.field public static final djV:I = 0x1

.field public static final djW:I = 0x2

.field public static final djX:I = 0x1869f

.field private static final djY:I = 0x3e8

.field public static final djZ:F = 0.25f

.field public static final dka:J = 0x2710L

.field public static final dkb:J = 0x96L


# instance fields
.field private ckU:J

.field private dkc:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private dkd:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private dke:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private dkf:Ldef/yt;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private dkg:J

.field private mContext:Landroid/content/Context;

.field private mRandom:Ljava/util/Random;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mRandom:Ljava/util/Random;

    return-void
.end method

.method private a(Ljava/lang/Long;Ljava/lang/Long;I)F
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_1

    .line 158
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    sub-long/2addr v1, p1

    const/4 p1, 0x1

    const/high16 p2, 0x447a0000    # 1000.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, 0x42700000    # 60.0f

    if-ne p3, p1, :cond_1

    long-to-float p1, v1

    mul-float p1, p1, v3

    div-float/2addr p1, v4

    div-float/2addr p1, v4

    div-float v0, p1, p2

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    if-ne p3, p1, :cond_2

    long-to-float p1, v1

    mul-float p1, p1, v3

    div-float/2addr p1, v4

    div-float v0, p1, p2

    :cond_2
    :goto_0
    return v0

    :cond_3
    :goto_1
    return v0
.end method

.method private a(Ldef/yt;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/yt<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    .line 77
    invoke-interface {p1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    .line 78
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    :goto_0
    return p1
.end method


# virtual methods
.method public init(Landroid/content/Context;)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mContext:Landroid/content/Context;

    .line 57
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/servant/utils/f;->azl()Ldef/yw;

    move-result-object p1

    const-string v0, "key_pause_time"

    const-wide/16 v1, 0x0

    .line 58
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Ldef/yw;->b(Ljava/lang/String;Ljava/lang/Long;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dkc:Ldef/yt;

    const-string v0, "key_resume_time"

    .line 59
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/yw;->b(Ljava/lang/String;Ljava/lang/Long;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dkd:Ldef/yt;

    const-string v0, "key_servant_mute"

    const/4 v1, 0x0

    .line 61
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dke:Ldef/yt;

    const-string v0, "key_servant_random_notice"

    const/4 v1, 0x1

    .line 62
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/yw;->a(Ljava/lang/String;Ljava/lang/Boolean;)Ldef/yt;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dkf:Ldef/yt;

    return-void
.end method

.method public onPause()V
    .locals 0

    .line 73
    invoke-virtual {p0}, Lcom/mimikko/servant/utils/ResumeUtils;->pause()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 68
    invoke-virtual {p0}, Lcom/mimikko/servant/utils/ResumeUtils;->resume()V

    return-void
.end method

.method public pause()V
    .locals 4

    const-string v0, "ResumeUtils"

    const-string v1, "pause..."

    .line 82
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 85
    :try_start_0
    iget-object v1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dkc:Ldef/yt;

    invoke-interface {v1}, Ldef/yt;->GK()Lio/reactivex/functions/Consumer;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v1, v0}, Lio/reactivex/functions/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 87
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 89
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/servant/utils/ResumeUtils;->ckU:J

    return-void
.end method

.method public resume()V
    .locals 11

    const-string v0, "ResumeUtils"

    const-string v1, "resume..."

    .line 93
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/mimikko/servant/utils/ResumeUtils;->ckU:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0x96

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const-string v0, "ResumeUtils"

    const-string v1, "resume...pause time is too short, return"

    .line 96
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dke:Ldef/yt;

    invoke-direct {p0, v0}, Lcom/mimikko/servant/utils/ResumeUtils;->a(Ldef/yt;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 102
    :cond_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 103
    iget-object v1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dkc:Ldef/yt;

    invoke-interface {v1}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3}, Lcom/mimikko/servant/utils/ResumeUtils;->a(Ljava/lang/Long;Ljava/lang/Long;I)F

    move-result v1

    .line 105
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 106
    iget-object v3, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dkd:Ldef/yt;

    invoke-interface {v3}, Ldef/yt;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    if-eqz v3, :cond_2

    .line 108
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 111
    :cond_2
    invoke-static {}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->asF()Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v1, "SERVANT"

    const-string v2, "sleeping"

    .line 112
    invoke-static {v1, v2}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_3
    const/4 v3, 0x6

    .line 113
    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v5

    if-ne v4, v5, :cond_8

    const/16 v4, 0xb

    .line 114
    invoke-virtual {v2, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ge v2, v3, :cond_4

    goto/16 :goto_0

    :cond_4
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_5

    const/high16 v2, 0x40400000    # 3.0f

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_5

    .line 121
    iget-object v1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mContext:Landroid/content/Context;

    const-string v2, "resume_short"

    invoke-static {v1, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->Q(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_5
    const/high16 v2, 0x40a00000    # 5.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_6

    .line 123
    iget-object v1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mContext:Landroid/content/Context;

    const-string v2, "resume_long"

    invoke-static {v1, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->Q(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 124
    :cond_6
    iget-object v1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dkf:Ldef/yt;

    invoke-direct {p0, v1}, Lcom/mimikko/servant/utils/ResumeUtils;->a(Ldef/yt;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 125
    iget-object v1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->fG(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 126
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_a

    .line 127
    iget-object v2, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mRandom:Ljava/util/Random;

    const/16 v3, 0x3e8

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    .line 130
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dkg:J

    sub-long/2addr v4, v6

    long-to-float v4, v4

    .line 131
    sget-boolean v5, Ldef/bgp;->cST:Z

    const-wide/16 v6, 0x2710

    const/high16 v8, 0x3e800000    # 0.25f

    if-eqz v5, :cond_7

    .line 132
    iget-object v5, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mContext:Landroid/content/Context;

    const-string v9, "settings_key_random_probability"

    invoke-static {v5, v9, v8}, Lcom/mimikko/common/utils/h;->a(Landroid/content/Context;Ljava/lang/String;F)F

    move-result v8

    .line 134
    iget-object v5, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mContext:Landroid/content/Context;

    const-string v9, "settings_key_min_trigger_millis"

    invoke-static {v5, v9, v6, v7}, Lcom/mimikko/common/utils/h;->b(Landroid/content/Context;Ljava/lang/String;J)J

    move-result-wide v6

    :cond_7
    const-string v5, "ResumeUtils"

    .line 137
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "resume...randomInt="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", MAX_RANGE="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", randomProbability="

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, ", minTriggerMillis="

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    long-to-float v3, v6

    cmpl-float v3, v4, v3

    if-lez v3, :cond_a

    if-ltz v2, :cond_a

    int-to-float v3, v2

    const/high16 v4, 0x447a0000    # 1000.0f

    mul-float v8, v8, v4

    cmpg-float v3, v3, v8

    if-gez v3, :cond_a

    .line 141
    iget-object v3, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mContext:Landroid/content/Context;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    rem-int/2addr v2, v4

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v3, v1}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->Q(Landroid/content/Context;Ljava/lang/String;)V

    .line 142
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dkg:J

    goto :goto_1

    .line 115
    :cond_8
    :goto_0
    iget-object v1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/servant_library/utils/d;->fI(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 116
    iget-object v1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mContext:Landroid/content/Context;

    const-string v2, "birthday"

    invoke-static {v1, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->Q(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 118
    :cond_9
    iget-object v1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->mContext:Landroid/content/Context;

    const-string v2, "morning_resume"

    invoke-static {v1, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->Q(Landroid/content/Context;Ljava/lang/String;)V

    .line 148
    :cond_a
    :goto_1
    :try_start_0
    iget-object v1, p0, Lcom/mimikko/servant/utils/ResumeUtils;->dkd:Ldef/yt;

    invoke-interface {v1}, Ldef/yt;->GK()Lio/reactivex/functions/Consumer;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v1, v0}, Lio/reactivex/functions/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 150
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method
