.class public Lcom/mimikko/live2d/framework/L2DEyeBlink;
.super Ljava/lang/Object;
.source "L2DEyeBlink.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;
    }
.end annotation


# instance fields
.field bNc:J

.field bNd:J

.field bNe:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

.field bNf:Z

.field bNg:Ljava/lang/String;

.field bNh:Ljava/lang/String;

.field bNi:I

.field bNj:I

.field bNk:I

.field bNl:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    sget-object v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_FIRST:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    iput-object v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNe:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    const/16 v0, 0xfa0

    .line 43
    iput v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNi:I

    const/16 v0, 0x64

    .line 45
    iput v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNj:I

    const/16 v0, 0x32

    .line 46
    iput v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNk:I

    const/16 v0, 0x96

    .line 47
    iput v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNl:I

    const/4 v0, 0x1

    .line 49
    iput-boolean v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNf:Z

    const-string v0, "PARAM_EYE_L_OPEN"

    .line 51
    iput-object v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNg:Ljava/lang/String;

    const-string v0, "PARAM_EYE_R_OPEN"

    .line 52
    iput-object v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNh:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public Yd()J
    .locals 6

    .line 57
    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v0

    .line 58
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v2

    long-to-double v0, v0

    .line 59
    iget v4, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNi:I

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, -0x1

    int-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v2

    double-to-long v0, v0

    return-wide v0
.end method

.method public a(Ljp/live2d/ALive2DModel;)V
    .locals 6

    .line 76
    invoke-static {}, Ldef/bvl;->aMp()J

    move-result-wide v0

    .line 80
    sget-object v2, Lcom/mimikko/live2d/framework/L2DEyeBlink$1;->bNm:[I

    iget-object v3, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNe:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    invoke-virtual {v3}, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    packed-switch v2, :pswitch_data_0

    .line 118
    sget-object v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_INTERVAL:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    iput-object v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNe:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    .line 119
    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/L2DEyeBlink;->Yd()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNc:J

    goto :goto_0

    .line 110
    :pswitch_0
    iget-wide v4, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNc:J

    cmp-long v2, v4, v0

    if-gez v2, :cond_3

    .line 111
    sget-object v2, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_CLOSING:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    iput-object v2, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNe:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    .line 112
    iput-wide v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNd:J

    goto :goto_0

    .line 100
    :pswitch_1
    iget-wide v4, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNd:J

    sub-long/2addr v0, v4

    long-to-float v0, v0

    iget v1, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNl:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    cmpl-float v1, v0, v3

    if-ltz v1, :cond_0

    .line 103
    sget-object v0, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_INTERVAL:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    iput-object v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNe:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    .line 104
    invoke-virtual {p0}, Lcom/mimikko/live2d/framework/L2DEyeBlink;->Yd()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNc:J

    goto :goto_0

    :cond_0
    move v3, v0

    goto :goto_0

    .line 92
    :pswitch_2
    iget-wide v4, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNd:J

    sub-long v4, v0, v4

    long-to-float v2, v4

    iget v4, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNk:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_1

    .line 94
    sget-object v2, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_OPENING:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    iput-object v2, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNe:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    .line 95
    iput-wide v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNd:J

    :cond_1
    const/4 v3, 0x0

    goto :goto_0

    .line 83
    :pswitch_3
    iget-wide v4, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNd:J

    sub-long v4, v0, v4

    long-to-float v2, v4

    iget v4, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNj:I

    int-to-float v4, v4

    div-float/2addr v2, v4

    cmpl-float v4, v2, v3

    if-ltz v4, :cond_2

    .line 86
    sget-object v2, Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;->STATE_CLOSED:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    iput-object v2, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNe:Lcom/mimikko/live2d/framework/L2DEyeBlink$EYE_STATE;

    .line 87
    iput-wide v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNd:J

    const/high16 v2, 0x3f800000    # 1.0f

    :cond_2
    sub-float/2addr v3, v2

    .line 124
    :cond_3
    :goto_0
    iget-boolean v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNf:Z

    if-nez v0, :cond_4

    neg-float v3, v3

    .line 127
    :cond_4
    iget-object v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNg:Ljava/lang/String;

    invoke-virtual {p1, v0, v3}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;F)V

    .line 128
    iget-object v0, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNh:Ljava/lang/String;

    invoke-virtual {p1, v0, v3}, Ljp/live2d/ALive2DModel;->d(Ljava/lang/String;F)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public jr(I)V
    .locals 0

    .line 64
    iput p1, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNi:I

    return-void
.end method

.method public o(III)V
    .locals 0

    .line 69
    iput p1, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNj:I

    .line 70
    iput p2, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNk:I

    .line 71
    iput p3, p0, Lcom/mimikko/live2d/framework/L2DEyeBlink;->bNl:I

    return-void
.end method
