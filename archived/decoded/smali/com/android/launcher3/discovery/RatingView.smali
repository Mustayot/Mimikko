.class public Lcom/android/launcher3/discovery/RatingView;
.super Landroid/view/View;
.source "RatingView.java"


# static fields
.field private static final Ui:F = 0.9f

.field private static final Uj:I = 0x2710

.field private static final Uk:I = 0x5


# instance fields
.field private TR:F

.field private final Ul:Landroid/graphics/drawable/Drawable;

.field private final Um:I

.field private final Un:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 45
    invoke-direct {p0, p1, v0}, Lcom/android/launcher3/discovery/RatingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-direct {p0, p1, p2, v0}, Lcom/android/launcher3/discovery/RatingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 54
    invoke-virtual {p0}, Lcom/android/launcher3/discovery/RatingView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$h;->ic_star_rating:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/discovery/RatingView;->Ul:Landroid/graphics/drawable/Drawable;

    const/high16 p1, 0x1e000000

    .line 55
    iput p1, p0, Lcom/android/launcher3/discovery/RatingView;->Um:I

    const/high16 p1, -0x76000000

    .line 56
    iput p1, p0, Lcom/android/launcher3/discovery/RatingView;->Un:I

    return-void
.end method

.method private a(Landroid/graphics/Canvas;FI)V
    .locals 9

    .line 70
    invoke-virtual {p0}, Lcom/android/launcher3/discovery/RatingView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 71
    div-int/lit8 v0, v0, 0x5

    int-to-float v1, v0

    const v2, 0x3f666666    # 0.9f

    mul-float v1, v1, v2

    float-to-int v1, v1

    sub-int v2, v0, v1

    float-to-int v3, p2

    int-to-float v4, v3

    sub-float/2addr p2, v4

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    mul-int v5, v4, v0

    add-int/2addr v5, v2

    .line 79
    iget-object v6, p0, Lcom/android/launcher3/discovery/RatingView;->Ul:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 80
    invoke-virtual {v6, p3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    add-int v7, v5, v1

    add-int v8, v2, v1

    .line 81
    invoke-virtual {v6, v5, v2, v7, v8}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 82
    invoke-virtual {v6, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    cmpl-float v4, p2, v4

    if-lez v4, :cond_1

    mul-int v3, v3, v0

    add-int/2addr v3, v2

    .line 86
    new-instance v0, Landroid/graphics/drawable/ClipDrawable;

    iget-object v4, p0, Lcom/android/launcher3/discovery/RatingView;->Ul:Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x3

    const/4 v6, 0x1

    invoke-direct {v0, v4, v5, v6}, Landroid/graphics/drawable/ClipDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V

    .line 88
    invoke-virtual {v0, p3}, Landroid/graphics/drawable/ClipDrawable;->setTint(I)V

    const p3, 0x461c4000    # 10000.0f

    mul-float p2, p2, p3

    float-to-int p2, p2

    .line 89
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/ClipDrawable;->setLevel(I)Z

    add-int p2, v3, v1

    add-int/2addr v1, v2

    .line 90
    invoke-virtual {v0, v3, v2, p2, v1}, Landroid/graphics/drawable/ClipDrawable;->setBounds(IIII)V

    .line 91
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/ClipDrawable;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 65
    iget v0, p0, Lcom/android/launcher3/discovery/RatingView;->Um:I

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-direct {p0, p1, v1, v0}, Lcom/android/launcher3/discovery/RatingView;->a(Landroid/graphics/Canvas;FI)V

    .line 66
    iget v0, p0, Lcom/android/launcher3/discovery/RatingView;->TR:F

    iget v1, p0, Lcom/android/launcher3/discovery/RatingView;->Un:I

    invoke-direct {p0, p1, v0, v1}, Lcom/android/launcher3/discovery/RatingView;->a(Landroid/graphics/Canvas;FI)V

    return-void
.end method

.method public setRating(F)V
    .locals 1

    const/4 v0, 0x0

    .line 60
    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/android/launcher3/discovery/RatingView;->TR:F

    return-void
.end method
