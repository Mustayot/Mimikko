.class Lcom/mimikko/schedule/view/shineview/a;
.super Landroid/animation/ValueAnimator;
.source "ShineAnimator.java"


# instance fields
.field private MAX_VALUE:F

.field private abN:J

.field private clC:Landroid/graphics/Canvas;


# direct methods
.method constructor <init>()V
    .locals 3

    .line 17
    invoke-direct {p0}, Landroid/animation/ValueAnimator;-><init>()V

    const/high16 v0, 0x3fc00000    # 1.5f

    .line 13
    iput v0, p0, Lcom/mimikko/schedule/view/shineview/a;->MAX_VALUE:F

    const-wide/16 v0, 0x5dc

    .line 14
    iput-wide v0, p0, Lcom/mimikko/schedule/view/shineview/a;->abN:J

    const/4 v0, 0x2

    .line 18
    new-array v0, v0, [F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    iget v1, p0, Lcom/mimikko/schedule/view/shineview/a;->MAX_VALUE:F

    const/4 v2, 0x1

    aput v1, v0, v2

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/view/shineview/a;->setFloatValues([F)V

    .line 19
    iget-wide v0, p0, Lcom/mimikko/schedule/view/shineview/a;->abN:J

    invoke-virtual {p0, v0, v1}, Lcom/mimikko/schedule/view/shineview/a;->setDuration(J)Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xc8

    .line 20
    invoke-virtual {p0, v0, v1}, Lcom/mimikko/schedule/view/shineview/a;->setStartDelay(J)V

    .line 21
    new-instance v0, Lcom/daasuu/ei/b;

    sget-object v1, Lcom/daasuu/ei/Ease;->QUART_OUT:Lcom/daasuu/ei/Ease;

    invoke-direct {v0, v1}, Lcom/daasuu/ei/b;-><init>(Lcom/daasuu/ei/Ease;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/view/shineview/a;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method

.method constructor <init>(JFJ)V
    .locals 3

    .line 24
    invoke-direct {p0}, Landroid/animation/ValueAnimator;-><init>()V

    const/high16 v0, 0x3fc00000    # 1.5f

    .line 13
    iput v0, p0, Lcom/mimikko/schedule/view/shineview/a;->MAX_VALUE:F

    const-wide/16 v0, 0x5dc

    .line 14
    iput-wide v0, p0, Lcom/mimikko/schedule/view/shineview/a;->abN:J

    const/4 v0, 0x2

    .line 25
    new-array v0, v0, [F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    const/4 v1, 0x1

    aput p3, v0, v1

    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/view/shineview/a;->setFloatValues([F)V

    .line 26
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/schedule/view/shineview/a;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 27
    invoke-virtual {p0, p4, p5}, Lcom/mimikko/schedule/view/shineview/a;->setStartDelay(J)V

    .line 28
    new-instance p1, Lcom/daasuu/ei/b;

    sget-object p2, Lcom/daasuu/ei/Ease;->QUART_OUT:Lcom/daasuu/ei/Ease;

    invoke-direct {p1, p2}, Lcom/daasuu/ei/b;-><init>(Lcom/daasuu/ei/Ease;)V

    invoke-virtual {p0, p1}, Lcom/mimikko/schedule/view/shineview/a;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/schedule/view/shineview/ShineView;II)V
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/shineview/a;->start()V

    return-void
.end method

.method public t(Landroid/graphics/Canvas;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/mimikko/schedule/view/shineview/a;->clC:Landroid/graphics/Canvas;

    return-void
.end method
