.class public Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;
.super Landroid/widget/LinearLayout;
.source "DotsContainer.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DotsContainer"

.field private static final cnM:I = 0x4


# instance fields
.field private cnN:I

.field private cnO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field private cnP:I

.field private cnQ:Landroid/graphics/drawable/Drawable;

.field private cnR:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 46
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x4

    .line 28
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnN:I

    .line 30
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnO:Ljava/util/List;

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnP:I

    .line 47
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->a(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private a(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    const/4 p2, 0x0

    .line 51
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->setOrientation(I)V

    .line 54
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/android/launcher3/ba$h;->app_hider_number_dot_none:I

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    .line 53
    invoke-static {p3, v0, v1}, Landroid/support/v4/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnQ:Landroid/graphics/drawable/Drawable;

    .line 59
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/android/launcher3/ba$h;->app_hider_number_dot_input:I

    .line 61
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    .line 58
    invoke-static {p3, v0, v1}, Landroid/support/v4/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    iput-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnR:Landroid/graphics/drawable/Drawable;

    .line 63
    :goto_0
    iget p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnN:I

    if-ge p2, p3, :cond_0

    .line 64
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->eh(Landroid/content/Context;)Landroid/widget/ImageView;

    move-result-object p3

    .line 65
    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setId(I)V

    .line 66
    invoke-virtual {p0, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->addView(Landroid/view/View;)V

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnQ:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnO:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private eh(Landroid/content/Context;)Landroid/widget/ImageView;
    .locals 2

    .line 149
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$m;->app_hider_dot:I

    const/4 v1, 0x0

    .line 150
    invoke-virtual {p1, v0, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    return-object p1
.end method


# virtual methods
.method public akd()V
    .locals 1

    .line 103
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnP:I

    add-int/lit8 v0, v0, 0x1

    .line 104
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->setDotsToInputState(I)V

    return-void
.end method

.method public ake()V
    .locals 1

    .line 109
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnP:I

    add-int/lit8 v0, v0, -0x1

    .line 110
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->setDotsToInputState(I)V

    return-void
.end method

.method public setDotsToInputState(I)V
    .locals 3

    const/4 v0, 0x0

    if-ltz p1, :cond_3

    .line 76
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->getChildCount()I

    move-result v1

    if-le p1, v1, :cond_0

    goto :goto_2

    .line 90
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 91
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    if-ge v0, p1, :cond_1

    .line 93
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnR:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 95
    :cond_1
    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnQ:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 99
    :cond_2
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnP:I

    return-void

    :cond_3
    :goto_2
    if-gez p1, :cond_4

    .line 79
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnP:I

    .line 82
    :cond_4
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->getChildCount()I

    move-result v0

    if-le p1, v0, :cond_5

    .line 83
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->getChildCount()I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->cnP:I

    :cond_5
    const-string p1, "DotsContainer"

    const-string v0, "count is out of index"

    .line 86
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public y(Ljava/lang/Runnable;)V
    .locals 6

    .line 115
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 118
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 119
    new-instance v3, Landroid/support/animation/SpringAnimation;

    sget-object v4, Landroid/support/animation/SpringAnimation;->TRANSLATION_X:Landroid/support/animation/DynamicAnimation$ViewProperty;

    const/4 v5, 0x0

    invoke-direct {v3, v2, v4, v5}, Landroid/support/animation/SpringAnimation;-><init>(Ljava/lang/Object;Landroid/support/animation/FloatPropertyCompat;F)V

    .line 123
    invoke-virtual {v3}, Landroid/support/animation/SpringAnimation;->getSpring()Landroid/support/animation/SpringForce;

    move-result-object v2

    const v4, 0x44bb8000    # 1500.0f

    invoke-virtual {v2, v4}, Landroid/support/animation/SpringForce;->setStiffness(F)Landroid/support/animation/SpringForce;

    .line 124
    invoke-virtual {v3}, Landroid/support/animation/SpringAnimation;->getSpring()Landroid/support/animation/SpringForce;

    move-result-object v2

    const v4, 0x3e99999a    # 0.3f

    invoke-virtual {v2, v4}, Landroid/support/animation/SpringForce;->setDampingRatio(F)Landroid/support/animation/SpringForce;

    const v2, 0x461c4000    # 10000.0f

    .line 125
    invoke-virtual {v3, v2}, Landroid/support/animation/SpringAnimation;->setStartVelocity(F)Landroid/support/animation/DynamicAnimation;

    const/high16 v2, -0x41000000    # -0.5f

    .line 126
    invoke-virtual {v3, v2}, Landroid/support/animation/SpringAnimation;->setStartValue(F)Landroid/support/animation/DynamicAnimation;

    add-int/lit8 v2, v0, -0x1

    if-ne v1, v2, :cond_0

    .line 129
    new-instance v2, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer$1;

    invoke-direct {v2, p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;Ljava/lang/Runnable;)V

    invoke-virtual {v3, v2}, Landroid/support/animation/SpringAnimation;->addEndListener(Landroid/support/animation/DynamicAnimation$OnAnimationEndListener;)Landroid/support/animation/DynamicAnimation;

    .line 140
    :cond_0
    invoke-virtual {v3}, Landroid/support/animation/SpringAnimation;->start()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
