.class public Ldef/bae;
.super Ldef/azt;
.source "TransitionEffectSwitcher.java"


# static fields
.field private static final cuj:I = 0x0

.field private static final cuk:I = 0x1

.field private static final cul:I = 0x2

.field private static final cum:I = 0x3

.field private static final cun:I = 0x4

.field private static final cuo:I = 0x5

.field private static final cup:I = 0x6

.field private static final cuq:I = 0x7

.field private static final cus:I = 0x8

.field private static final cut:I = 0x9

.field private static final cuu:I = 0xa

.field private static final cuv:I

.field public static final cuw:F

.field public static cux:F


# instance fields
.field private cuA:Z

.field private cuy:I

.field private cuz:Ldef/azt;

.field private mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 38
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 39
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x44a00000    # 1280.0f

    mul-float v1, v1, v2

    sput v1, Ldef/bae;->cuw:F

    .line 40
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    float-to-double v1, v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    iget v3, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v3

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    const-wide/high16 v3, 0x4074000000000000L    # 320.0

    div-double/2addr v1, v3

    const-wide/high16 v3, 0x4094000000000000L    # 1280.0

    mul-double v1, v1, v3

    double-to-float v0, v1

    sput v0, Ldef/bae;->cux:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 43
    invoke-direct {p0}, Ldef/azt;-><init>()V

    const/4 v0, 0x1

    .line 35
    iput-boolean v0, p0, Ldef/bae;->cuA:Z

    .line 44
    iput-object p1, p0, Ldef/bae;->mContext:Landroid/content/Context;

    .line 45
    invoke-virtual {p0}, Ldef/bae;->amJ()Z

    return-void
.end method

.method public static getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 0

    .line 49
    invoke-static {p0}, Ldef/bjo;->gI(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private lT(I)Ldef/azt;
    .locals 3

    packed-switch p1, :pswitch_data_0

    .line 105
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "wrong Transition Effect Type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 103
    :pswitch_0
    new-instance p1, Ldef/azz;

    invoke-direct {p1}, Ldef/azz;-><init>()V

    return-object p1

    .line 101
    :pswitch_1
    new-instance p1, Ldef/azx;

    invoke-direct {p1}, Ldef/azx;-><init>()V

    return-object p1

    .line 99
    :pswitch_2
    new-instance p1, Ldef/bac;

    invoke-direct {p1}, Ldef/bac;-><init>()V

    return-object p1

    .line 97
    :pswitch_3
    new-instance p1, Ldef/bad;

    invoke-direct {p1}, Ldef/bad;-><init>()V

    return-object p1

    .line 95
    :pswitch_4
    new-instance p1, Ldef/bab;

    invoke-direct {p1}, Ldef/bab;-><init>()V

    return-object p1

    .line 93
    :pswitch_5
    new-instance p1, Ldef/azy;

    invoke-direct {p1}, Ldef/azy;-><init>()V

    return-object p1

    .line 91
    :pswitch_6
    new-instance p1, Ldef/azw;

    invoke-direct {p1}, Ldef/azw;-><init>()V

    return-object p1

    .line 89
    :pswitch_7
    new-instance p1, Ldef/baf;

    invoke-direct {p1}, Ldef/baf;-><init>()V

    return-object p1

    .line 87
    :pswitch_8
    new-instance p1, Ldef/azv;

    invoke-direct {p1}, Ldef/azv;-><init>()V

    return-object p1

    .line 85
    :pswitch_9
    new-instance p1, Ldef/baa;

    invoke-direct {p1}, Ldef/baa;-><init>()V

    return-object p1

    .line 83
    :pswitch_a
    new-instance p1, Ldef/azu;

    invoke-direct {p1}, Ldef/azu;-><init>()V

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public a(FLandroid/view/View;)V
    .locals 1

    .line 110
    iget-object v0, p0, Ldef/bae;->cuz:Ldef/azt;

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p0, Ldef/bae;->cuz:Ldef/azt;

    invoke-virtual {v0, p1, p2}, Ldef/azt;->a(FLandroid/view/View;)V

    :cond_0
    return-void
.end method

.method public a(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 1

    .line 130
    iget-object v0, p0, Ldef/bae;->cuz:Ldef/azt;

    if-eqz v0, :cond_0

    .line 131
    iget-object v0, p0, Ldef/bae;->cuz:Ldef/azt;

    invoke-virtual {v0, p1, p2}, Ldef/azt;->a(Landroid/view/View;Landroid/view/ViewGroup;)V

    :cond_0
    return-void
.end method

.method public amG()F
    .locals 1

    .line 116
    iget-object v0, p0, Ldef/bae;->cuz:Ldef/azt;

    if-eqz v0, :cond_0

    .line 117
    iget-object v0, p0, Ldef/bae;->cuz:Ldef/azt;

    invoke-virtual {v0}, Ldef/azt;->amG()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public amH()I
    .locals 1

    .line 123
    iget-object v0, p0, Ldef/bae;->cuz:Ldef/azt;

    if-eqz v0, :cond_0

    .line 124
    iget-object v0, p0, Ldef/bae;->cuz:Ldef/azt;

    invoke-virtual {v0}, Ldef/azt;->amH()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public amI()Z
    .locals 1

    .line 142
    iget-object v0, p0, Ldef/bae;->cuz:Ldef/azt;

    if-eqz v0, :cond_0

    .line 143
    iget-boolean v0, p0, Ldef/bae;->cuA:Z

    return v0

    .line 145
    :cond_0
    iget-boolean v0, p0, Ldef/bae;->cuA:Z

    return v0
.end method

.method public amJ()Z
    .locals 4

    .line 53
    iget v0, p0, Ldef/bae;->cuy:I

    .line 54
    iget-object v1, p0, Ldef/bae;->mContext:Landroid/content/Context;

    invoke-static {v1}, Ldef/bae;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "settings_key_servant_effect_enable"

    const/4 v3, 0x0

    .line 55
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Ldef/bae;->cuA:Z

    const-string v2, "settings_key_effect_type"

    .line 57
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ldef/bae;->cuy:I

    .line 58
    invoke-virtual {p0}, Ldef/bae;->amK()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Ldef/bae;->cuy:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput v1, p0, Ldef/bae;->cuy:I

    .line 59
    iget v1, p0, Ldef/bae;->cuy:I

    if-eq v0, v1, :cond_1

    const/4 v3, 0x1

    :cond_1
    if-nez v3, :cond_2

    .line 60
    iget-object v0, p0, Ldef/bae;->cuz:Ldef/azt;

    if-nez v0, :cond_3

    .line 61
    :cond_2
    iget v0, p0, Ldef/bae;->cuy:I

    invoke-direct {p0, v0}, Ldef/bae;->lT(I)Ldef/azt;

    move-result-object v0

    iput-object v0, p0, Ldef/bae;->cuz:Ldef/azt;

    :cond_3
    return v3
.end method

.method public final amK()Z
    .locals 2

    .line 67
    iget v0, p0, Ldef/bae;->cuy:I

    if-ltz v0, :cond_0

    iget v0, p0, Ldef/bae;->cuy:I

    const/16 v1, 0xb

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public amL()I
    .locals 1

    .line 77
    iget v0, p0, Ldef/bae;->cuy:I

    return v0
.end method

.method public eG(Landroid/content/Context;)V
    .locals 4

    .line 136
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 137
    iget v0, p1, Landroid/util/DisplayMetrics;->density:F

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iget v2, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    float-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4074000000000000L    # 320.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4094000000000000L    # 1280.0

    mul-double v0, v0, v2

    double-to-float p1, v0

    sput p1, Ldef/bae;->cux:F

    return-void
.end method

.method public lS(I)I
    .locals 0

    .line 71
    iput p1, p0, Ldef/bae;->cuy:I

    .line 72
    invoke-direct {p0, p1}, Ldef/bae;->lT(I)Ldef/azt;

    move-result-object p1

    iput-object p1, p0, Ldef/bae;->cuz:Ldef/azt;

    .line 73
    invoke-virtual {p0}, Ldef/bae;->amL()I

    move-result p1

    return p1
.end method
