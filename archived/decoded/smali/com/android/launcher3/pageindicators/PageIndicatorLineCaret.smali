.class public Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;
.super Lcom/android/launcher3/pageindicators/PageIndicator;
.source "PageIndicatorLineCaret.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "PageIndicatorLine"

.field private static final agW:[I

.field private static final agX:I

.field private static final agY:I

.field public static final agZ:I = 0xb2

.field public static final aha:I = 0xa5

.field private static final ahb:I = 0x0

.field private static final ahc:I = 0x1

.field private static final ahd:I = 0x2

.field private static final ahp:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final ahq:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private static final ahr:Landroid/util/Property;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Property<",
            "Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private ahe:[Landroid/animation/ValueAnimator;

.field private final ahf:Landroid/os/Handler;

.field private ahg:Z

.field private ahh:I

.field private ahi:I

.field private ahj:F

.field private ahk:I

.field private ahl:I

.field private ahm:Landroid/graphics/Paint;

.field private final ahn:I

.field private aho:Landroid/widget/ImageView;

.field private ahs:Ljava/lang/Runnable;

.field private pD:Lcom/android/launcher3/Launcher;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    .line 36
    new-array v0, v0, [I

    sput-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->agW:[I

    .line 38
    invoke-static {}, Landroid/view/ViewConfiguration;->getScrollBarFadeDuration()I

    move-result v0

    sput v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->agX:I

    .line 39
    invoke-static {}, Landroid/view/ViewConfiguration;->getScrollDefaultDelay()I

    move-result v0

    sput v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->agY:I

    .line 66
    new-instance v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$1;

    const-class v1, Ljava/lang/Integer;

    const-string v2, "paint_alpha"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahp:Landroid/util/Property;

    .line 80
    new-instance v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$2;

    const-class v1, Ljava/lang/Float;

    const-string v2, "num_pages"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$2;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahq:Landroid/util/Property;

    .line 94
    new-instance v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$3;

    const-class v1, Ljava/lang/Integer;

    const-string v2, "total_scroll"

    invoke-direct {v0, v1, v2}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$3;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sput-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahr:Landroid/util/Property;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 116
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 120
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 124
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/pageindicators/PageIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x3

    .line 47
    new-array p2, p2, [Landroid/animation/ValueAnimator;

    iput-object p2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahe:[Landroid/animation/ValueAnimator;

    .line 49
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahf:Landroid/os/Handler;

    const/4 p2, 0x1

    .line 51
    iput-boolean p2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahg:Z

    const/4 p2, 0x0

    .line 54
    iput p2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahh:I

    .line 108
    new-instance p3, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$4;

    invoke-direct {p3, p0}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$4;-><init>(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;)V

    iput-object p3, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahs:Ljava/lang/Runnable;

    .line 126
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    .line 127
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahm:Landroid/graphics/Paint;

    .line 128
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahm:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 130
    invoke-static {p1}, Lcom/android/launcher3/Launcher;->S(Landroid/content/Context;)Lcom/android/launcher3/Launcher;

    move-result-object p2

    iput-object p2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->pD:Lcom/android/launcher3/Launcher;

    .line 131
    sget p2, Lcom/android/launcher3/ba$g;->dynamic_grid_page_indicator_line_height:I

    invoke-virtual {p3, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahn:I

    .line 132
    new-instance p2, Lcom/android/launcher3/pageindicators/a;

    invoke-direct {p2, p1}, Lcom/android/launcher3/pageindicators/a;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, p2}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->setCaretDrawable(Lcom/android/launcher3/pageindicators/a;)V

    .line 134
    sget-boolean p2, Lcom/android/launcher3/bf;->Jv:Z

    const/4 p3, -0x1

    const/16 v0, 0xb2

    if-eqz p2, :cond_2

    .line 135
    invoke-static {p1}, Lcom/android/launcher3/dynamicui/d;->az(Landroid/content/Context;)Lcom/android/launcher3/dynamicui/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/dynamicui/d;->pQ()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 v0, 0xa5

    .line 136
    :cond_0
    iput v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahh:I

    .line 137
    iget-object p2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahm:Landroid/graphics/Paint;

    if-eqz p1, :cond_1

    const/high16 p3, -0x1000000

    :cond_1
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 139
    :cond_2
    iput v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahh:I

    .line 140
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahm:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;F)F
    .locals 0

    .line 33
    iput p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahj:F

    return p1
.end method

.method static synthetic a(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;I)I
    .locals 0

    .line 33
    iput p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahl:I

    return p1
.end method

.method static synthetic a(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;)Landroid/graphics/Paint;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahm:Landroid/graphics/Paint;

    return-object p0
.end method

.method private a(Landroid/animation/ValueAnimator;I)V
    .locals 2

    .line 288
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahe:[Landroid/animation/ValueAnimator;

    aget-object v0, v0, p2

    if-eqz v0, :cond_0

    .line 289
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahe:[Landroid/animation/ValueAnimator;

    aget-object v0, v0, p2

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 291
    :cond_0
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahe:[Landroid/animation/ValueAnimator;

    aput-object p1, v0, p2

    .line 292
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahe:[Landroid/animation/ValueAnimator;

    aget-object p1, p1, p2

    new-instance v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$5;

    invoke-direct {v0, p0, p2}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret$5;-><init>(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;I)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 298
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahe:[Landroid/animation/ValueAnimator;

    aget-object p1, p1, p2

    sget v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->agX:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 299
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahe:[Landroid/animation/ValueAnimator;

    aget-object p1, p1, p2

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method static synthetic b(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;)F
    .locals 0

    .line 33
    iget p0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahj:F

    return p0
.end method

.method static synthetic b(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->bt(I)V

    return-void
.end method

.method private bt(I)V
    .locals 3

    .line 261
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahi:I

    if-ne p1, v0, :cond_0

    return-void

    .line 265
    :cond_0
    iput p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahi:I

    .line 266
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahp:Landroid/util/Property;

    const/4 v1, 0x1

    new-array v1, v1, [I

    const/4 v2, 0x0

    aput p1, v1, v2

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->a(Landroid/animation/ValueAnimator;I)V

    return-void
.end method

.method private bu(I)V
    .locals 4

    .line 271
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahq:Landroid/util/Property;

    const/4 v1, 0x1

    new-array v2, v1, [F

    int-to-float p1, p1

    const/4 v3, 0x0

    aput p1, v2, v3

    invoke-static {p0, v0, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->a(Landroid/animation/ValueAnimator;I)V

    return-void
.end method

.method private bv(I)V
    .locals 3

    .line 276
    sget-object v0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahr:Landroid/util/Property;

    const/4 v1, 0x1

    new-array v1, v1, [I

    const/4 v2, 0x0

    aput p1, v1, v2

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->a(Landroid/animation/ValueAnimator;I)V

    return-void
.end method

.method static synthetic c(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahl:I

    return p0
.end method

.method static synthetic d(Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;)[Landroid/animation/ValueAnimator;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahe:[Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method private sf()V
    .locals 4

    .line 208
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahf:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 209
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahf:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahs:Ljava/lang/Runnable;

    sget v2, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->agY:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/dynamicui/b;)V
    .locals 0

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 167
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahl:I

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahj:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    goto :goto_0

    .line 172
    :cond_0
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahk:I

    int-to-float v0, v0

    iget v2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahl:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, Lcom/android/launcher3/bf;->b(FFF)F

    move-result v0

    .line 173
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    int-to-float v2, v1

    .line 174
    iget v3, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahj:F

    div-float/2addr v2, v3

    float-to-int v2, v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    add-int/2addr v2, v0

    int-to-float v4, v0

    .line 177
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v0

    iget v1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahn:I

    sub-int/2addr v0, v1

    int-to-float v5, v0

    int-to-float v6, v2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v0

    int-to-float v7, v0

    iget-object v8, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahm:Landroid/graphics/Paint;

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 146
    invoke-super {p0}, Lcom/android/launcher3/pageindicators/PageIndicator;->onFinishInflate()V

    .line 147
    sget v0, Lcom/android/launcher3/ba$j;->all_apps_handle:I

    invoke-virtual {p0, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->aho:Landroid/widget/ImageView;

    .line 155
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->aho:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->pD:Lcom/android/launcher3/Launcher;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->aho:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->pD:Lcom/android/launcher3/Launcher;

    iget-object v1, v1, Lcom/android/launcher3/Launcher;->AF:Ldef/ha;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 157
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->pD:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->aho:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/Launcher;->setAllAppsButton(Landroid/view/View;)V

    return-void
.end method

.method protected sb()V
    .locals 2

    .line 218
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->agE:I

    int-to-float v0, v0

    iget v1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahj:F

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_0

    .line 219
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->agE:I

    invoke-direct {p0, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->bu(I)V

    :cond_0
    return-void
.end method

.method public setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->aho:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    return-void
.end method

.method public setActiveMarker(I)V
    .locals 0

    return-void
.end method

.method public setContentDescription(Ljava/lang/CharSequence;)V
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->aho:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setScroll(II)V
    .locals 2

    .line 188
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->getAlpha()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    return-void

    .line 191
    :cond_0
    iget v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahh:I

    invoke-direct {p0, v0}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->bt(I)V

    .line 193
    iput p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahk:I

    .line 194
    iget p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahl:I

    if-nez p1, :cond_1

    .line 195
    iput p2, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahl:I

    goto :goto_0

    .line 196
    :cond_1
    iget p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahl:I

    if-eq p1, p2, :cond_2

    .line 197
    invoke-direct {p0, p2}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->bv(I)V

    goto :goto_0

    .line 199
    :cond_2
    invoke-virtual {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->invalidate()V

    .line 202
    :goto_0
    iget-boolean p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahg:Z

    if-eqz p1, :cond_3

    .line 203
    invoke-direct {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->sf()V

    :cond_3
    return-void
.end method

.method public setShouldAutoHide(Z)V
    .locals 1

    .line 225
    iput-boolean p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahg:Z

    if-eqz p1, :cond_0

    .line 226
    iget-object v0, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahm:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getAlpha()I

    move-result v0

    if-lez v0, :cond_0

    .line 227
    invoke-direct {p0}, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->sf()V

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    .line 229
    iget-object p1, p0, Lcom/android/launcher3/pageindicators/PageIndicatorLineCaret;->ahf:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method
