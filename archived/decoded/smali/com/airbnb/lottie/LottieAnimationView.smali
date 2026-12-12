.class public Lcom/airbnb/lottie/LottieAnimationView;
.super Landroid/support/v7/widget/AppCompatImageView;
.source "LottieAnimationView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/airbnb/lottie/LottieAnimationView$SavedState;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "LottieAnimationView"


# instance fields
.field private eA:Lcom/airbnb/lottie/f;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation
.end field

.field private final eq:Lcom/airbnb/lottie/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/airbnb/lottie/j<",
            "Lcom/airbnb/lottie/f;",
            ">;"
        }
    .end annotation
.end field

.field private final er:Lcom/airbnb/lottie/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/airbnb/lottie/j<",
            "Ljava/lang/Throwable;",
            ">;"
        }
    .end annotation
.end field

.field private final es:Lcom/airbnb/lottie/h;

.field private et:Ljava/lang/String;

.field private eu:I
    .annotation build Landroid/support/annotation/RawRes;
    .end annotation
.end field

.field private ev:Z

.field private ew:Z

.field private ex:Z

.field private ey:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/airbnb/lottie/k;",
            ">;"
        }
    .end annotation
.end field

.field private ez:Lcom/airbnb/lottie/n;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/airbnb/lottie/n<",
            "Lcom/airbnb/lottie/f;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    .line 60
    new-instance p1, Lcom/airbnb/lottie/LottieAnimationView$1;

    invoke-direct {p1, p0}, Lcom/airbnb/lottie/LottieAnimationView$1;-><init>(Lcom/airbnb/lottie/LottieAnimationView;)V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->eq:Lcom/airbnb/lottie/j;

    .line 66
    new-instance p1, Lcom/airbnb/lottie/LottieAnimationView$2;

    invoke-direct {p1, p0}, Lcom/airbnb/lottie/LottieAnimationView$2;-><init>(Lcom/airbnb/lottie/LottieAnimationView;)V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->er:Lcom/airbnb/lottie/j;

    .line 72
    new-instance p1, Lcom/airbnb/lottie/h;

    invoke-direct {p1}, Lcom/airbnb/lottie/h;-><init>()V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    const/4 p1, 0x0

    .line 75
    iput-boolean p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ev:Z

    .line 76
    iput-boolean p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ew:Z

    .line 77
    iput-boolean p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ex:Z

    .line 78
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ey:Ljava/util/Set;

    const/4 p1, 0x0

    .line 86
    invoke-direct {p0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 60
    new-instance p1, Lcom/airbnb/lottie/LottieAnimationView$1;

    invoke-direct {p1, p0}, Lcom/airbnb/lottie/LottieAnimationView$1;-><init>(Lcom/airbnb/lottie/LottieAnimationView;)V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->eq:Lcom/airbnb/lottie/j;

    .line 66
    new-instance p1, Lcom/airbnb/lottie/LottieAnimationView$2;

    invoke-direct {p1, p0}, Lcom/airbnb/lottie/LottieAnimationView$2;-><init>(Lcom/airbnb/lottie/LottieAnimationView;)V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->er:Lcom/airbnb/lottie/j;

    .line 72
    new-instance p1, Lcom/airbnb/lottie/h;

    invoke-direct {p1}, Lcom/airbnb/lottie/h;-><init>()V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    const/4 p1, 0x0

    .line 75
    iput-boolean p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ev:Z

    .line 76
    iput-boolean p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ew:Z

    .line 77
    iput-boolean p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ex:Z

    .line 78
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ey:Ljava/util/Set;

    .line 91
    invoke-direct {p0, p2}, Lcom/airbnb/lottie/LottieAnimationView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 95
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 60
    new-instance p1, Lcom/airbnb/lottie/LottieAnimationView$1;

    invoke-direct {p1, p0}, Lcom/airbnb/lottie/LottieAnimationView$1;-><init>(Lcom/airbnb/lottie/LottieAnimationView;)V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->eq:Lcom/airbnb/lottie/j;

    .line 66
    new-instance p1, Lcom/airbnb/lottie/LottieAnimationView$2;

    invoke-direct {p1, p0}, Lcom/airbnb/lottie/LottieAnimationView$2;-><init>(Lcom/airbnb/lottie/LottieAnimationView;)V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->er:Lcom/airbnb/lottie/j;

    .line 72
    new-instance p1, Lcom/airbnb/lottie/h;

    invoke-direct {p1}, Lcom/airbnb/lottie/h;-><init>()V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    const/4 p1, 0x0

    .line 75
    iput-boolean p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ev:Z

    .line 76
    iput-boolean p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ew:Z

    .line 77
    iput-boolean p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ex:Z

    .line 78
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ey:Ljava/util/Set;

    .line 96
    invoke-direct {p0, p2}, Lcom/airbnb/lottie/LottieAnimationView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private a(Landroid/graphics/drawable/Drawable;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 175
    iget-object p2, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    if-eq p1, p2, :cond_0

    .line 176
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->aW()V

    .line 178
    :cond_0
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->ba()V

    .line 179
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private ba()V
    .locals 2

    .line 390
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ez:Lcom/airbnb/lottie/n;

    if-eqz v0, :cond_0

    .line 391
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ez:Lcom/airbnb/lottie/n;

    iget-object v1, p0, Lcom/airbnb/lottie/LottieAnimationView;->eq:Lcom/airbnb/lottie/j;

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/n;->b(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    .line 392
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ez:Lcom/airbnb/lottie/n;

    iget-object v1, p0, Lcom/airbnb/lottie/LottieAnimationView;->er:Lcom/airbnb/lottie/j;

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/n;->d(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    :cond_0
    return-void
.end method

.method private bj()V
    .locals 1

    const/4 v0, 0x0

    .line 805
    iput-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->eA:Lcom/airbnb/lottie/f;

    .line 806
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->bj()V

    return-void
.end method

.method private bk()V
    .locals 2

    .line 810
    iget-boolean v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ex:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->isAnimating()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x2

    :cond_1
    const/4 v0, 0x0

    .line 811
    invoke-virtual {p0, v1, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 4
    .param p1    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 100
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/airbnb/lottie/q$l;->LottieAnimationView:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 101
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->isInEditMode()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    .line 102
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_rawRes:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    .line 103
    sget v2, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_fileName:I

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    .line 104
    sget v3, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_url:I

    invoke-virtual {p1, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v0, :cond_1

    if-nez v2, :cond_0

    goto :goto_0

    .line 106
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "lottie_rawRes and lottie_fileName cannot be used at the same time. Please use only one at once."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    .line 109
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_rawRes:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-eqz v0, :cond_4

    .line 111
    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimation(I)V

    goto :goto_1

    :cond_2
    if-eqz v2, :cond_3

    .line 114
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_fileName:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 116
    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimation(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    if-eqz v3, :cond_4

    .line 119
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_url:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 121
    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimationFromUrl(Ljava/lang/String;)V

    .line 125
    :cond_4
    :goto_1
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_autoPlay:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    .line 126
    iput-boolean v2, p0, Lcom/airbnb/lottie/LottieAnimationView;->ev:Z

    .line 127
    iput-boolean v2, p0, Lcom/airbnb/lottie/LottieAnimationView;->ew:Z

    .line 130
    :cond_5
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_loop:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    const/4 v3, -0x1

    if-eqz v0, :cond_6

    .line 131
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, v3}, Lcom/airbnb/lottie/h;->setRepeatCount(I)V

    .line 134
    :cond_6
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_repeatMode:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 135
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_repeatMode:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setRepeatMode(I)V

    .line 139
    :cond_7
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_repeatCount:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 140
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_repeatCount:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setRepeatCount(I)V

    .line 144
    :cond_8
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_imageAssetsFolder:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setImageAssetsFolder(Ljava/lang/String;)V

    .line 145
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_progress:I

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setProgress(F)V

    .line 146
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_enableMergePathsForKitKatAndAbove:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->m(Z)V

    .line 148
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_colorFilter:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 149
    new-instance v0, Lcom/airbnb/lottie/r;

    sget v2, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_colorFilter:I

    .line 150
    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    invoke-direct {v0, v1}, Lcom/airbnb/lottie/r;-><init>(I)V

    .line 151
    new-instance v1, Ldef/be;

    const-string v2, "**"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ldef/be;-><init>([Ljava/lang/String;)V

    .line 152
    new-instance v2, Ldef/dy;

    invoke-direct {v2, v0}, Ldef/dy;-><init>(Ljava/lang/Object;)V

    .line 153
    sget-object v0, Lcom/airbnb/lottie/l;->ga:Landroid/graphics/ColorFilter;

    invoke-virtual {p0, v1, v0, v2}, Lcom/airbnb/lottie/LottieAnimationView;->a(Ldef/be;Ljava/lang/Object;Ldef/dy;)V

    .line 155
    :cond_9
    sget v0, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_scale:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 156
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    sget v1, Lcom/airbnb/lottie/q$l;->LottieAnimationView_lottie_scale:I

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/h;->setScale(F)V

    .line 159
    :cond_a
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 161
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->bk()V

    return-void
.end method

.method private setCompositionTask(Lcom/airbnb/lottie/n;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/airbnb/lottie/n<",
            "Lcom/airbnb/lottie/f;",
            ">;)V"
        }
    .end annotation

    .line 382
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->bj()V

    .line 383
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->ba()V

    .line 384
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->eq:Lcom/airbnb/lottie/j;

    .line 385
    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/n;->a(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    move-result-object p1

    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->er:Lcom/airbnb/lottie/j;

    .line 386
    invoke-virtual {p1, v0}, Lcom/airbnb/lottie/n;->c(Lcom/airbnb/lottie/j;)Lcom/airbnb/lottie/n;

    move-result-object p1

    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ez:Lcom/airbnb/lottie/n;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 1
    .param p2    # Landroid/graphics/Bitmap;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 661
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1, p2}, Lcom/airbnb/lottie/h;->a(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public a(Ldef/be;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/be;",
            ")",
            "Ljava/util/List<",
            "Ldef/be;",
            ">;"
        }
    .end annotation

    .line 703
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->a(Ldef/be;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    .line 564
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->a(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public a(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    .locals 1

    .line 552
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->a(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public a(Ldef/be;Ljava/lang/Object;Ldef/dy;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/be;",
            "TT;",
            "Ldef/dy<",
            "TT;>;)V"
        }
    .end annotation

    .line 714
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1, p2, p3}, Lcom/airbnb/lottie/h;->a(Ldef/be;Ljava/lang/Object;Ldef/dy;)V

    return-void
.end method

.method public a(Ldef/be;Ljava/lang/Object;Ldef/ea;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ldef/be;",
            "TT;",
            "Ldef/ea<",
            "TT;>;)V"
        }
    .end annotation

    .line 724
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    new-instance v1, Lcom/airbnb/lottie/LottieAnimationView$3;

    invoke-direct {v1, p0, p3}, Lcom/airbnb/lottie/LottieAnimationView$3;-><init>(Lcom/airbnb/lottie/LottieAnimationView;Ldef/ea;)V

    invoke-virtual {v0, p1, p2, v1}, Lcom/airbnb/lottie/h;->a(Ldef/be;Ljava/lang/Object;Ldef/dy;)V

    return-void
.end method

.method public a(Lcom/airbnb/lottie/k;)Z
    .locals 1
    .param p1    # Lcom/airbnb/lottie/k;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 815
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ey:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method aW()V
    .locals 1
    .annotation build Landroid/support/annotation/VisibleForTesting;
    .end annotation

    .line 256
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->aW()V

    return-void
.end method

.method public aX()Z
    .locals 1

    .line 274
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->aX()Z

    move-result v0

    return v0
.end method

.method public aY()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    .line 282
    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->o(Z)V

    return-void
.end method

.method public aZ()V
    .locals 1

    const/4 v0, 0x1

    .line 298
    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->o(Z)V

    return-void
.end method

.method public b(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    .line 568
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->b(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public b(Lcom/airbnb/lottie/k;)Z
    .locals 1
    .param p1    # Lcom/airbnb/lottie/k;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 819
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ey:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bb()Z
    .locals 1

    .line 437
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->bb()Z

    move-result v0

    return v0
.end method

.method public bc()Z
    .locals 1

    .line 444
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->bc()Z

    move-result v0

    return v0
.end method

.method public bd()V
    .locals 1
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 453
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->bd()V

    .line 454
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->bk()V

    return-void
.end method

.method public be()V
    .locals 1
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 463
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->be()V

    .line 464
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->bk()V

    return-void
.end method

.method public bf()V
    .locals 1

    .line 534
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->bf()V

    return-void
.end method

.method public bg()V
    .locals 1

    .line 572
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->bg()V

    return-void
.end method

.method public bh()V
    .locals 1
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 757
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->bh()V

    .line 758
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->bk()V

    return-void
.end method

.method public bi()V
    .locals 1
    .annotation build Landroid/support/annotation/MainThread;
    .end annotation

    .line 763
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->bi()V

    .line 764
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->bk()V

    return-void
.end method

.method public bl()V
    .locals 1

    .line 823
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ey:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public getComposition()Lcom/airbnb/lottie/f;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 430
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->eA:Lcom/airbnb/lottie/f;

    return-object v0
.end method

.method public getDuration()J
    .locals 2

    .line 792
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->eA:Lcom/airbnb/lottie/f;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->eA:Lcom/airbnb/lottie/f;

    invoke-virtual {v0}, Lcom/airbnb/lottie/f;->bn()F

    move-result v0

    float-to-long v0, v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method public getFrame()I
    .locals 1

    .line 780
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getFrame()I

    move-result v0

    return v0
.end method

.method public getImageAssetsFolder()Ljava/lang/String;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 650
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getImageAssetsFolder()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMaxFrame()F
    .locals 1

    .line 499
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getMaxFrame()F

    move-result v0

    return v0
.end method

.method public getMinFrame()F
    .locals 1

    .line 478
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getMinFrame()F

    move-result v0

    return v0
.end method

.method public getPerformanceTracker()Lcom/airbnb/lottie/p;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 801
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getPerformanceTracker()Lcom/airbnb/lottie/p;

    move-result-object v0

    return-object v0
.end method

.method public getProgress()F
    .locals 1
    .annotation build Landroid/support/annotation/FloatRange;
        from = 0.0
        to = 1.0
    .end annotation

    .line 788
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getProgress()F

    move-result v0

    return v0
.end method

.method public getRepeatCount()I
    .locals 1

    .line 623
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getRepeatCount()I

    move-result v0

    return v0
.end method

.method public getRepeatMode()I
    .locals 1

    .line 601
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getRepeatMode()I

    move-result v0

    return v0
.end method

.method public getScale()F
    .locals 1

    .line 752
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getScale()F

    move-result v0

    return v0
.end method

.method public getSpeed()F
    .locals 1

    .line 548
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getSpeed()F

    move-result v0

    return v0
.end method

.method public getUseHardwareAcceleration()Z
    .locals 1

    .line 322
    iget-boolean v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ex:Z

    return v0
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 2
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 189
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    if-ne v0, v1, :cond_0

    .line 192
    iget-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 195
    :cond_0
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void
.end method

.method public isAnimating()Z
    .locals 1

    .line 627
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->isAnimating()Z

    move-result v0

    return v0
.end method

.method public m(Z)V
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->m(Z)V

    return-void
.end method

.method public n(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 291
    invoke-virtual {p0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->o(Z)V

    return-void
.end method

.method public o(Z)V
    .locals 1

    .line 314
    iget-boolean v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ex:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 317
    :cond_0
    iput-boolean p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->ex:Z

    .line 318
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->bk()V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 238
    invoke-super {p0}, Landroid/support/v7/widget/AppCompatImageView;->onAttachedToWindow()V

    .line 239
    iget-boolean v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ew:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ev:Z

    if-eqz v0, :cond_0

    .line 240
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->bd()V

    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 245
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->isAnimating()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->bh()V

    const/4 v0, 0x1

    .line 247
    iput-boolean v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ev:Z

    .line 249
    :cond_0
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->aW()V

    .line 250
    invoke-super {p0}, Landroid/support/v7/widget/AppCompatImageView;->onDetachedFromWindow()V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 2

    .line 213
    instance-of v0, p1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;

    if-nez v0, :cond_0

    .line 214
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 218
    :cond_0
    check-cast p1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;

    .line 219
    invoke-virtual {p1}, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/support/v7/widget/AppCompatImageView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 220
    iget-object v0, p1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->et:Ljava/lang/String;

    iput-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->et:Ljava/lang/String;

    .line 221
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->et:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 222
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->et:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimation(Ljava/lang/String;)V

    .line 224
    :cond_1
    iget v0, p1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->eu:I

    iput v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->eu:I

    .line 225
    iget v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->eu:I

    if-eqz v0, :cond_2

    .line 226
    iget v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->eu:I

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimation(I)V

    .line 228
    :cond_2
    iget v0, p1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->eD:F

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setProgress(F)V

    .line 229
    iget-boolean v0, p1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->eE:Z

    if-eqz v0, :cond_3

    .line 230
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->bd()V

    .line 232
    :cond_3
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    iget-object v1, p1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->eF:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/airbnb/lottie/h;->r(Ljava/lang/String;)V

    .line 233
    iget v0, p1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->repeatMode:I

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setRepeatMode(I)V

    .line 234
    iget p1, p1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->repeatCount:I

    invoke-virtual {p0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->setRepeatCount(I)V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 200
    invoke-super {p0}, Landroid/support/v7/widget/AppCompatImageView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 201
    new-instance v1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;

    invoke-direct {v1, v0}, Lcom/airbnb/lottie/LottieAnimationView$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 202
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->et:Ljava/lang/String;

    iput-object v0, v1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->et:Ljava/lang/String;

    .line 203
    iget v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->eu:I

    iput v0, v1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->eu:I

    .line 204
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getProgress()F

    move-result v0

    iput v0, v1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->eD:F

    .line 205
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->isAnimating()Z

    move-result v0

    iput-boolean v0, v1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->eE:Z

    .line 206
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getImageAssetsFolder()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->eF:Ljava/lang/String;

    .line 207
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getRepeatMode()I

    move-result v0

    iput v0, v1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->repeatMode:I

    .line 208
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->getRepeatCount()I

    move-result v0

    iput v0, v1, Lcom/airbnb/lottie/LottieAnimationView$SavedState;->repeatCount:I

    return-object v1
.end method

.method public p(Z)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 580
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setRepeatCount(I)V

    return-void
.end method

.method public removeAllUpdateListeners()V
    .locals 1

    .line 560
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0}, Lcom/airbnb/lottie/h;->removeAllUpdateListeners()V

    return-void
.end method

.method public removeUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    .locals 1

    .line 556
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->b(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method public setAnimation(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/RawRes;
        .end annotation
    .end param

    .line 330
    iput p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->eu:I

    const/4 v0, 0x0

    .line 331
    iput-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->et:Ljava/lang/String;

    .line 332
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/airbnb/lottie/g;->b(Landroid/content/Context;I)Lcom/airbnb/lottie/n;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->setCompositionTask(Lcom/airbnb/lottie/n;)V

    return-void
.end method

.method public setAnimation(Landroid/util/JsonReader;Ljava/lang/String;)V
    .locals 0
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 366
    invoke-static {p1, p2}, Lcom/airbnb/lottie/g;->a(Landroid/util/JsonReader;Ljava/lang/String;)Lcom/airbnb/lottie/n;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->setCompositionTask(Lcom/airbnb/lottie/n;)V

    return-void
.end method

.method public setAnimation(Ljava/lang/String;)V
    .locals 1

    .line 336
    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->et:Ljava/lang/String;

    const/4 v0, 0x0

    .line 337
    iput v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->eu:I

    .line 338
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/airbnb/lottie/g;->l(Landroid/content/Context;Ljava/lang/String;)Lcom/airbnb/lottie/n;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->setCompositionTask(Lcom/airbnb/lottie/n;)V

    return-void
.end method

.method public setAnimationFromJson(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 346
    invoke-virtual {p0, p1, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimationFromJson(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setAnimationFromJson(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 355
    new-instance v0, Landroid/util/JsonReader;

    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p1}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {p0, v0, p2}, Lcom/airbnb/lottie/LottieAnimationView;->setAnimation(Landroid/util/JsonReader;Ljava/lang/String;)V

    return-void
.end method

.method public setAnimationFromUrl(Ljava/lang/String;)V
    .locals 1

    .line 378
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/airbnb/lottie/g;->j(Landroid/content/Context;Ljava/lang/String;)Lcom/airbnb/lottie/n;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/airbnb/lottie/LottieAnimationView;->setCompositionTask(Lcom/airbnb/lottie/n;)V

    return-void
.end method

.method public setComposition(Lcom/airbnb/lottie/f;)V
    .locals 3
    .param p1    # Lcom/airbnb/lottie/f;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 402
    sget-boolean v0, Lcom/airbnb/lottie/e;->DBG:Z

    if-eqz v0, :cond_0

    .line 403
    sget-object v0, Lcom/airbnb/lottie/LottieAnimationView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Set Composition \n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    :cond_0
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p0}, Lcom/airbnb/lottie/h;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 407
    iput-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->eA:Lcom/airbnb/lottie/f;

    .line 408
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->b(Lcom/airbnb/lottie/f;)Z

    move-result v0

    .line 409
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->bk()V

    .line 410
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v2, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    if-ne v1, v2, :cond_1

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 418
    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 419
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {p0, v0}, Lcom/airbnb/lottie/LottieAnimationView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 421
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->requestLayout()V

    .line 423
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->ey:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/airbnb/lottie/k;

    .line 424
    invoke-interface {v1, p1}, Lcom/airbnb/lottie/k;->d(Lcom/airbnb/lottie/f;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public setFontAssetDelegate(Lcom/airbnb/lottie/c;)V
    .locals 1

    .line 684
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setFontAssetDelegate(Lcom/airbnb/lottie/c;)V

    return-void
.end method

.method public setFrame(I)V
    .locals 1

    .line 773
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setFrame(I)V

    return-void
.end method

.method public setImageAssetDelegate(Lcom/airbnb/lottie/d;)V
    .locals 1

    .line 676
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setImageAssetDelegate(Lcom/airbnb/lottie/d;)V

    return-void
.end method

.method public setImageAssetsFolder(Ljava/lang/String;)V
    .locals 1

    .line 645
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->r(Ljava/lang/String;)V

    return-void
.end method

.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 183
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->aW()V

    .line 184
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->ba()V

    .line 185
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    const/4 v0, 0x1

    .line 171
    invoke-direct {p0, p1, v0}, Lcom/airbnb/lottie/LottieAnimationView;->a(Landroid/graphics/drawable/Drawable;Z)V

    return-void
.end method

.method public setImageResource(I)V
    .locals 0

    .line 165
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->aW()V

    .line 166
    invoke-direct {p0}, Lcom/airbnb/lottie/LottieAnimationView;->ba()V

    .line 167
    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatImageView;->setImageResource(I)V

    return-void
.end method

.method public setMaxFrame(I)V
    .locals 1

    .line 492
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setMaxFrame(I)V

    return-void
.end method

.method public setMaxProgress(F)V
    .locals 1
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param

    .line 506
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setMaxProgress(F)V

    return-void
.end method

.method public setMinAndMaxFrame(II)V
    .locals 1

    .line 514
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1, p2}, Lcom/airbnb/lottie/h;->setMinAndMaxFrame(II)V

    return-void
.end method

.method public setMinAndMaxProgress(FF)V
    .locals 1
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param
    .param p2    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param

    .line 524
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1, p2}, Lcom/airbnb/lottie/h;->setMinAndMaxProgress(FF)V

    return-void
.end method

.method public setMinFrame(I)V
    .locals 1

    .line 471
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setMinFrame(I)V

    return-void
.end method

.method public setMinProgress(F)V
    .locals 1

    .line 485
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setMinProgress(F)V

    return-void
.end method

.method public setPerformanceTrackingEnabled(Z)V
    .locals 1

    .line 796
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setPerformanceTrackingEnabled(Z)V

    return-void
.end method

.method public setProgress(F)V
    .locals 1
    .param p1    # F
        .annotation build Landroid/support/annotation/FloatRange;
            from = 0.0
            to = 1.0
        .end annotation
    .end param

    .line 784
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setProgress(F)V

    return-void
.end method

.method public setRepeatCount(I)V
    .locals 1

    .line 613
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setRepeatCount(I)V

    return-void
.end method

.method public setRepeatMode(I)V
    .locals 1

    .line 591
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setRepeatMode(I)V

    return-void
.end method

.method public setScale(F)V
    .locals 1

    .line 744
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setScale(F)V

    .line 745
    invoke-virtual {p0}, Lcom/airbnb/lottie/LottieAnimationView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 746
    invoke-direct {p0, p1, v0}, Lcom/airbnb/lottie/LottieAnimationView;->a(Landroid/graphics/drawable/Drawable;Z)V

    .line 747
    iget-object p1, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-direct {p0, p1, v0}, Lcom/airbnb/lottie/LottieAnimationView;->a(Landroid/graphics/drawable/Drawable;Z)V

    :cond_0
    return-void
.end method

.method public setSpeed(F)V
    .locals 1

    .line 541
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setSpeed(F)V

    return-void
.end method

.method public setTextDelegate(Lcom/airbnb/lottie/s;)V
    .locals 1

    .line 691
    iget-object v0, p0, Lcom/airbnb/lottie/LottieAnimationView;->es:Lcom/airbnb/lottie/h;

    invoke-virtual {v0, p1}, Lcom/airbnb/lottie/h;->setTextDelegate(Lcom/airbnb/lottie/s;)V

    return-void
.end method
