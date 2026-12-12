.class public Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;
.super Ljava/lang/Object;
.source "MimikkoAppListCustomizeManager.java"


# static fields
.field private static final DEFAULT_BACKGROUND_COLOR:I = 0x0

.field private static final cme:I = -0x1

.field private static final cmf:I = 0x4

.field public static final cmg:I = -0x7e2

.field private static final cmh:I = 0xa

.field private static final cmi:I = -0x1

.field private static final cmj:F = 13.0f

.field private static volatile cmk:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;


# instance fields
.field private cml:Ldef/ayd;

.field private cmm:I

.field private cmn:I

.field private cmo:I

.field private cmp:I

.field private cmq:I

.field private cmr:I

.field private mContext:Landroid/content/Context;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 32
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmm:I

    .line 33
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmn:I

    .line 34
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmo:I

    .line 35
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmp:I

    .line 36
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmq:I

    .line 37
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmr:I

    .line 40
    invoke-static {}, Lcom/mimikko/common/App;->WY()Lcom/mimikko/common/App;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static ajr()Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;
    .locals 2

    .line 44
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmk:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    if-nez v0, :cond_1

    .line 45
    const-class v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    monitor-enter v0

    .line 46
    :try_start_0
    sget-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmk:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    if-nez v1, :cond_0

    .line 47
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    invoke-direct {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;-><init>()V

    sput-object v1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmk:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    .line 49
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 51
    :cond_1
    :goto_0
    sget-object v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmk:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;

    return-object v0
.end method

.method private synthetic ajv()V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmp:I

    invoke-interface {v0, v1}, Ldef/ayd;->setAppListBlurRadius(I)V

    return-void
.end method

.method private synthetic bq(II)V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    invoke-interface {v0, p1, p2}, Ldef/ayd;->setIconsCountPerPage(II)V

    return-void
.end method

.method public static synthetic lambda$6Xmi_RghJ9HbvSi3YAPPGYoKkB8(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajv()V

    return-void
.end method

.method public static synthetic lambda$ISLW6sBR4S6BwIAlBjXwYOIYQPw(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->lm(I)V

    return-void
.end method

.method public static synthetic lambda$LfmjSqsnM7n6UF26zAsQMiuMQO4(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ll(I)V

    return-void
.end method

.method public static synthetic lambda$PrNpQ9egzh6Qvsmr0vmmsq_EfBo(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->lj(I)V

    return-void
.end method

.method public static synthetic lambda$ZfUO7KQ_7IR1mWUaYsfedPbTom8(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->lk(I)V

    return-void
.end method

.method public static synthetic lambda$yzRTFTJpg_6CJDY_P1SGU6GuX4I(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->bq(II)V

    return-void
.end method

.method private synthetic lj(I)V
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    invoke-interface {v0, p1}, Ldef/ayd;->setAppListTextSize(I)V

    return-void
.end method

.method private synthetic lk(I)V
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    invoke-interface {v0, p1}, Ldef/ayd;->setAppListIconTextColor(I)V

    return-void
.end method

.method private synthetic ll(I)V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    invoke-interface {v0, p1}, Ldef/ayd;->setAppListBackgroundColor(I)V

    return-void
.end method

.method private synthetic lm(I)V
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    invoke-interface {v0, p1}, Ldef/ayd;->setColumnsPerRow(I)V

    return-void
.end method


# virtual methods
.method public a(Ldef/ayd;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    return-void
.end method

.method public ajs()V
    .locals 1

    const/4 v0, 0x0

    .line 59
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    return-void
.end method

.method public ajt()I
    .locals 3

    .line 81
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmm:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_applist_per_col"

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmm:I

    .line 86
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmm:I

    return v0
.end method

.method public aju()I
    .locals 3

    .line 164
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmp:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 165
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_applist_blur_radius"

    const/16 v2, 0xa

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmp:I

    .line 168
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmp:I

    return v0
.end method

.method public getAppListBackgroundColor()I
    .locals 3

    .line 138
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmo:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 139
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_applist_background_color"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmo:I

    .line 142
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmo:I

    return v0
.end method

.method public getAppListIconTextColor()I
    .locals 3

    .line 191
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmq:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 192
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    const-string v2, "settings_key_applist_icon_text_color"

    invoke-static {v0, v2, v1}, Lcom/mimikko/common/utils/h;->d(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmq:I

    .line 195
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmq:I

    return v0
.end method

.method public setAppIconsPerPage(II)V
    .locals 3

    .line 94
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    if-nez v0, :cond_0

    return-void

    .line 98
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmm:I

    if-ne p1, v0, :cond_1

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmn:I

    if-ne p2, v0, :cond_1

    return-void

    .line 102
    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmm:I

    if-eq v0, p1, :cond_2

    .line 103
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmm:I

    .line 104
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_applist_per_col"

    invoke-static {v0, v1, p1}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    .line 108
    :cond_2
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmn:I

    if-eq v0, p2, :cond_3

    .line 109
    iput p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmn:I

    .line 110
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_applist_row_per_page"

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmn:I

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    .line 114
    :cond_3
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$yzRTFTJpg_6CJDY_P1SGU6GuX4I;

    invoke-direct {v0, p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$yzRTFTJpg_6CJDY_P1SGU6GuX4I;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;II)V

    invoke-static {v0}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setAppIconsPerRow(I)V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    if-nez v0, :cond_0

    return-void

    .line 67
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmm:I

    if-ne v0, p1, :cond_1

    return-void

    .line 70
    :cond_1
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmm:I

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_applist_per_col"

    invoke-static {v0, v1, p1}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    .line 73
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$ISLW6sBR4S6BwIAlBjXwYOIYQPw;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$ISLW6sBR4S6BwIAlBjXwYOIYQPw;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;I)V

    invoke-static {v0}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setAppListBackgroundColor(I)V
    .locals 3

    .line 120
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    if-nez v0, :cond_0

    return-void

    .line 124
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmo:I

    if-ne v0, p1, :cond_1

    return-void

    .line 128
    :cond_1
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmo:I

    .line 129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_applist_background_color"

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmo:I

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    .line 132
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$LfmjSqsnM7n6UF26zAsQMiuMQO4;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$LfmjSqsnM7n6UF26zAsQMiuMQO4;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;I)V

    invoke-static {v0}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setAppListBlurRadius(I)V
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    if-nez v0, :cond_0

    return-void

    .line 150
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmp:I

    if-ne v0, p1, :cond_1

    return-void

    .line 154
    :cond_1
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmp:I

    .line 155
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    const-string v0, "settings_key_applist_blur_radius"

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmp:I

    invoke-static {p1, v0, v1}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    .line 158
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$6Xmi_RghJ9HbvSi3YAPPGYoKkB8;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$6Xmi_RghJ9HbvSi3YAPPGYoKkB8;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;)V

    invoke-static {p1}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setAppListIconTextColor(I)V
    .locals 3

    .line 172
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    if-nez v0, :cond_0

    return-void

    .line 176
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmq:I

    if-ne v0, p1, :cond_1

    return-void

    .line 180
    :cond_1
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmq:I

    .line 181
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_applist_icon_text_color"

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmq:I

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    .line 184
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$ZfUO7KQ_7IR1mWUaYsfedPbTom8;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$ZfUO7KQ_7IR1mWUaYsfedPbTom8;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;I)V

    invoke-static {v0}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setRowsPerPage(I)V
    .locals 0

    return-void
.end method

.method public setTextSize(I)V
    .locals 3

    .line 199
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cml:Ldef/ayd;

    if-nez v0, :cond_0

    return-void

    .line 203
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmr:I

    if-ne v0, p1, :cond_1

    return-void

    .line 207
    :cond_1
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmr:I

    .line 208
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->mContext:Landroid/content/Context;

    const-string v1, "settings_key_applist_icon_text_size"

    iget v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->cmr:I

    invoke-static {v0, v1, v2}, Lcom/mimikko/common/utils/h;->e(Landroid/content/Context;Ljava/lang/String;I)V

    .line 211
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$PrNpQ9egzh6Qvsmr0vmmsq_EfBo;

    invoke-direct {v0, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/-$$Lambda$e$PrNpQ9egzh6Qvsmr0vmmsq_EfBo;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;I)V

    invoke-static {v0}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method
