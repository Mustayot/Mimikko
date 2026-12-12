.class public Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;
.super Landroid/widget/FrameLayout;
.source "EasyFlipView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;,
        Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;,
        Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "EasyFlipView"

.field public static final cjV:I = 0x190

.field private static final cjW:I

.field private static final cjX:I

.field private static final cjY:I

.field private static final cjZ:I


# instance fields
.field private cka:Landroid/animation/AnimatorSet;

.field private ckb:Landroid/animation/AnimatorSet;

.field private ckc:Landroid/animation/AnimatorSet;

.field private ckd:Landroid/animation/AnimatorSet;

.field private cke:Z

.field private ckf:Landroid/view/View;

.field private ckg:Landroid/view/View;

.field private ckh:Z

.field private cki:Z

.field private ckj:F

.field private ckk:F

.field private ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

.field private ckm:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;

.field private context:Landroid/content/Context;

.field private flipDuration:I

.field private flipType:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$b;->animation_horizontal_flip_out:I

    sput v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cjW:I

    .line 38
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$b;->animation_horizontal_flip_in:I

    sput v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cjX:I

    .line 39
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$b;->animation_vertical_flip_out:I

    sput v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cjY:I

    .line 40
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$b;->animation_vertical_flip_in:I

    sput v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cjZ:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 73
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cke:Z

    .line 58
    sget v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->VERTICAL:I

    iput v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I

    .line 68
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->FRONT_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    const/4 v0, 0x0

    .line 70
    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckm:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;

    .line 74
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->context:Landroid/content/Context;

    .line 75
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 79
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cke:Z

    .line 58
    sget v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->VERTICAL:I

    iput v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I

    .line 68
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->FRONT_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    const/4 v0, 0x0

    .line 70
    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckm:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;

    .line 80
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->context:Landroid/content/Context;

    .line 81
    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    return-object p0
.end method

.method private aii()V
    .locals 4

    const/4 v0, 0x0

    .line 158
    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    .line 159
    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    .line 161
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ge v0, v2, :cond_1

    .line 168
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->FRONT_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    .line 170
    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    goto :goto_0

    :cond_1
    if-ne v0, v2, :cond_2

    .line 172
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    .line 173
    invoke-virtual {p0, v3}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    .line 176
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->aim()Z

    move-result v0

    if-nez v0, :cond_3

    .line 177
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 179
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    if-eqz v0, :cond_3

    .line 180
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    return-void
.end method

.method private aij()V
    .locals 2

    .line 186
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I

    sget v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->HORIZONTAL:I

    if-ne v0, v1, :cond_1

    .line 187
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->context:Landroid/content/Context;

    sget v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cjW:I

    .line 188
    invoke-static {v0, v1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v0

    check-cast v0, Landroid/animation/AnimatorSet;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    .line 189
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->context:Landroid/content/Context;

    sget v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cjX:I

    .line 190
    invoke-static {v0, v1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v0

    check-cast v0, Landroid/animation/AnimatorSet;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckb:Landroid/animation/AnimatorSet;

    .line 191
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckb:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    .line 196
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->removeAllListeners()V

    .line 197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$1;-><init>(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)V

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 231
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipDuration:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->setFlipDuration(I)V

    goto :goto_0

    .line 192
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "No Animations Found! Please set Flip in and Flip out animation Ids."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 233
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->context:Landroid/content/Context;

    sget v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cjY:I

    invoke-static {v0, v1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v0

    check-cast v0, Landroid/animation/AnimatorSet;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    .line 234
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->context:Landroid/content/Context;

    sget v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cjZ:I

    .line 235
    invoke-static {v0, v1}, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;

    move-result-object v0

    check-cast v0, Landroid/animation/AnimatorSet;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckd:Landroid/animation/AnimatorSet;

    .line 237
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckd:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_2

    .line 242
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->removeAllListeners()V

    .line 243
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$2;-><init>(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)V

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 277
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipDuration:I

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->setFlipDuration(I)V

    :goto_0
    return-void

    .line 238
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "No Animations Found! Please set Flip in and Flip out animation Ids."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private aik()V
    .locals 2

    .line 283
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/16 v1, 0x1f40

    int-to-float v1, v1

    mul-float v0, v0, v1

    .line 285
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    if-eqz v1, :cond_0

    .line 286
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setCameraDistance(F)V

    .line 288
    :cond_0
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 289
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setCameraDistance(F)V

    :cond_1
    return-void
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Landroid/view/View;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Landroid/view/View;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    return-object p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;)Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckm:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;

    return-object p0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    const/4 v0, 0x1

    .line 86
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckh:Z

    const/16 v1, 0x190

    .line 87
    iput v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipDuration:I

    .line 88
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cki:Z

    .line 89
    sget v2, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->VERTICAL:I

    iput v2, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I

    if-eqz p2, :cond_0

    .line 94
    sget-object v2, Lcom/mimikko/mimikkoui/information_feature/c$q;->easy_flip_view:[I

    const/4 v3, 0x0

    .line 95
    invoke-virtual {p1, p2, v2, v3, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 97
    :try_start_0
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$q;->easy_flip_view_flipOnTouch:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckh:Z

    .line 98
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$q;->easy_flip_view_flipDuration:I

    .line 99
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipDuration:I

    .line 100
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$q;->easy_flip_view_flipEnabled:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cki:Z

    .line 102
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$q;->easy_flip_view_flipType:I

    sget v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->HORIZONTAL:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_0

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 109
    throw p2

    .line 112
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->aij()V

    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .locals 2

    .line 129
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 133
    invoke-super {p0, p1, p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 135
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->aii()V

    .line 136
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->aik()V

    return-void

    .line 130
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "EasyFlipView can host only two direct children!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public ail()V
    .locals 4

    .line 297
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cki:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto/16 :goto_3

    .line 299
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I

    sget v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->HORIZONTAL:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_4

    .line 300
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckb:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 302
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 303
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 305
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->FRONT_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    if-ne v0, v1, :cond_2

    .line 307
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 308
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckb:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 309
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 310
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckb:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 311
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cke:Z

    .line 312
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->BACK_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    goto/16 :goto_1

    .line 315
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 316
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckb:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 317
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 318
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckb:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 319
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cke:Z

    .line 320
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->FRONT_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    .line 323
    :cond_4
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckd:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    .line 325
    :cond_5
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 326
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 328
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->FRONT_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    if-ne v0, v1, :cond_6

    .line 330
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 331
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckd:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 332
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 333
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckd:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 334
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cke:Z

    .line 335
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->BACK_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    goto :goto_1

    .line 338
    :cond_6
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckg:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 339
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckd:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckf:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V

    .line 340
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 341
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckd:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 342
    iput-boolean v3, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cke:Z

    .line 343
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->FRONT_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    :goto_1
    return-void

    :cond_7
    :goto_2
    return-void

    :cond_8
    :goto_3
    return-void
.end method

.method public aim()Z
    .locals 1

    .line 422
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckh:Z

    return v0
.end method

.method public ain()Z
    .locals 1

    .line 473
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cki:Z

    return v0
.end method

.method public aio()Z
    .locals 2

    .line 500
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->FRONT_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aip()Z
    .locals 2

    .line 509
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    sget-object v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->BACK_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public aiq()Z
    .locals 2

    .line 533
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I

    sget v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->HORIZONTAL:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public air()Z
    .locals 2

    .line 541
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I

    sget v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->VERTICAL:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public dx(Z)V
    .locals 5

    .line 354
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return-void

    .line 356
    :cond_0
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I

    sget v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->HORIZONTAL:I

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    if-ne v0, v1, :cond_2

    if-nez p1, :cond_1

    .line 358
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckb:Landroid/animation/AnimatorSet;

    invoke-virtual {p1, v3, v4}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 359
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    invoke-virtual {p1, v3, v4}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 360
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cki:Z

    .line 361
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cki:Z

    .line 363
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ail()V

    .line 365
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckb:Landroid/animation/AnimatorSet;

    iget v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 366
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    iget v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 367
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cki:Z

    goto :goto_0

    .line 369
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ail()V

    goto :goto_0

    :cond_2
    if-nez p1, :cond_3

    .line 373
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckd:Landroid/animation/AnimatorSet;

    invoke-virtual {p1, v3, v4}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 374
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    invoke-virtual {p1, v3, v4}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 375
    iget-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cki:Z

    .line 376
    iput-boolean v2, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cki:Z

    .line 378
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ail()V

    .line 380
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckd:Landroid/animation/AnimatorSet;

    iget v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 381
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    iget v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 382
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cki:Z

    goto :goto_0

    .line 384
    :cond_3
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ail()V

    :goto_0
    return-void
.end method

.method public getCurrentFlipState()Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;
    .locals 1

    .line 491
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    return-object v0
.end method

.method public getFlipDuration()I
    .locals 1

    .line 440
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipDuration:I

    return v0
.end method

.method public getOnFlipListener()Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;
    .locals 1

    .line 517
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckm:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;

    return-object v0
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 117
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 119
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_0

    .line 123
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->aii()V

    .line 124
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->aik()V

    return-void

    .line 120
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "EasyFlipView can host only two direct children!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public removeAllViewsInLayout()V
    .locals 1

    .line 148
    invoke-super {p0}, Landroid/widget/FrameLayout;->removeAllViewsInLayout()V

    .line 151
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;->FRONT_SIDE:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckl:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$FlipState;

    .line 153
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->aii()V

    return-void
.end method

.method public removeView(Landroid/view/View;)V
    .locals 0

    .line 141
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 143
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->aii()V

    return-void
.end method

.method public setFlipDuration(I)V
    .locals 7

    .line 449
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipDuration:I

    .line 450
    iget v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I

    sget v1, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->HORIZONTAL:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v0, v1, :cond_0

    .line 452
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/Animator;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 453
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cka:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/Animator;

    div-int/2addr p1, v3

    int-to-long v5, p1

    invoke-virtual {v0, v5, v6}, Landroid/animation/Animator;->setStartDelay(J)V

    .line 456
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckb:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/animation/Animator;

    invoke-virtual {p1, v1, v2}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 457
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckb:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/animation/Animator;

    invoke-virtual {p1, v5, v6}, Landroid/animation/Animator;->setStartDelay(J)V

    goto :goto_0

    .line 459
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/Animator;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 460
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckc:Landroid/animation/AnimatorSet;

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/animation/Animator;

    div-int/2addr p1, v3

    int-to-long v5, p1

    invoke-virtual {v0, v5, v6}, Landroid/animation/Animator;->setStartDelay(J)V

    .line 462
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckd:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/animation/Animator;

    invoke-virtual {p1, v1, v2}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 463
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckd:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->getChildAnimations()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/animation/Animator;

    invoke-virtual {p1, v5, v6}, Landroid/animation/Animator;->setStartDelay(J)V

    :goto_0
    return-void
.end method

.method public setFlipEnabled(Z)V
    .locals 0

    .line 482
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->cki:Z

    return-void
.end method

.method public setFlipOnTouch(Z)V
    .locals 0

    .line 431
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckh:Z

    return-void
.end method

.method public setOnFlipListener(Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;)V
    .locals 0

    .line 525
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->ckm:Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$b;

    return-void
.end method

.method public setToHorizontalType()V
    .locals 1

    .line 549
    sget v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->HORIZONTAL:I

    iput v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I

    return-void
.end method

.method public setToVerticalType()V
    .locals 1

    .line 557
    sget v0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView$a;->VERTICAL:I

    iput v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/EasyFlipView;->flipType:I

    return-void
.end method
