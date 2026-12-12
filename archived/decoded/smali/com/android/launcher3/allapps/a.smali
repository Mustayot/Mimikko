.class public Lcom/android/launcher3/allapps/a;
.super Landroid/graphics/drawable/Drawable;
.source "AllAppsBackgroundDrawable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/allapps/a$a;
    }
.end annotation


# instance fields
.field protected final NH:Lcom/android/launcher3/allapps/a$a;

.field protected final NI:[Lcom/android/launcher3/allapps/a$a;

.field private NJ:Landroid/animation/ObjectAnimator;

.field private final mHeight:I

.field private final mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 9

    .line 102
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 103
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 104
    sget v1, Lcom/android/launcher3/ba$g;->all_apps_background_canvas_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lcom/android/launcher3/allapps/a;->mWidth:I

    .line 105
    sget v1, Lcom/android/launcher3/ba$g;->all_apps_background_canvas_height:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/android/launcher3/allapps/a;->mHeight:I

    .line 107
    new-instance v0, Landroid/view/ContextThemeWrapper;

    sget v1, Lcom/android/launcher3/ba$d;->isMainColorDark:I

    .line 108
    invoke-static {p1, v1}, Lcom/android/launcher3/util/ac;->i(Landroid/content/Context;I)Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Lcom/android/launcher3/ba$r;->AllAppsEmptySearchBackground_Dark:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/android/launcher3/ba$r;->AllAppsEmptySearchBackground:I

    :goto_0
    invoke-direct {v0, p1, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 111
    new-instance p1, Lcom/android/launcher3/allapps/a$a;

    sget v3, Lcom/android/launcher3/ba$h;->ic_all_apps_bg_hand:I

    const v4, 0x3f133333    # 0.575f

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v1, p1

    move-object v2, v0

    invoke-direct/range {v1 .. v6}, Lcom/android/launcher3/allapps/a$a;-><init>(Landroid/content/Context;IFFI)V

    iput-object p1, p0, Lcom/android/launcher3/allapps/a;->NH:Lcom/android/launcher3/allapps/a$a;

    const/4 p1, 0x4

    .line 113
    new-array p1, p1, [Lcom/android/launcher3/allapps/a$a;

    iput-object p1, p0, Lcom/android/launcher3/allapps/a;->NI:[Lcom/android/launcher3/allapps/a$a;

    .line 114
    iget-object p1, p0, Lcom/android/launcher3/allapps/a;->NI:[Lcom/android/launcher3/allapps/a$a;

    const/4 v7, 0x0

    new-instance v8, Lcom/android/launcher3/allapps/a$a;

    sget v3, Lcom/android/launcher3/ba$h;->ic_all_apps_bg_icon_1:I

    const/high16 v4, 0x3ec00000    # 0.375f

    move-object v1, v8

    invoke-direct/range {v1 .. v6}, Lcom/android/launcher3/allapps/a$a;-><init>(Landroid/content/Context;IFFI)V

    aput-object v8, p1, v7

    .line 116
    iget-object p1, p0, Lcom/android/launcher3/allapps/a;->NI:[Lcom/android/launcher3/allapps/a$a;

    const/4 v7, 0x1

    new-instance v8, Lcom/android/launcher3/allapps/a$a;

    sget v3, Lcom/android/launcher3/ba$h;->ic_all_apps_bg_icon_2:I

    const/high16 v4, 0x3ea00000    # 0.3125f

    const v5, 0x3e4ccccd    # 0.2f

    move-object v1, v8

    invoke-direct/range {v1 .. v6}, Lcom/android/launcher3/allapps/a$a;-><init>(Landroid/content/Context;IFFI)V

    aput-object v8, p1, v7

    .line 118
    iget-object p1, p0, Lcom/android/launcher3/allapps/a;->NI:[Lcom/android/launcher3/allapps/a$a;

    const/4 v7, 0x2

    new-instance v8, Lcom/android/launcher3/allapps/a$a;

    sget v3, Lcom/android/launcher3/ba$h;->ic_all_apps_bg_icon_3:I

    const v4, 0x3ef33333    # 0.475f

    const v5, 0x3e851eb8    # 0.26f

    move-object v1, v8

    invoke-direct/range {v1 .. v6}, Lcom/android/launcher3/allapps/a$a;-><init>(Landroid/content/Context;IFFI)V

    aput-object v8, p1, v7

    .line 120
    iget-object p1, p0, Lcom/android/launcher3/allapps/a;->NI:[Lcom/android/launcher3/allapps/a$a;

    const/4 v7, 0x3

    new-instance v8, Lcom/android/launcher3/allapps/a$a;

    sget v3, Lcom/android/launcher3/ba$h;->ic_all_apps_bg_icon_4:I

    const v4, 0x3f333333    # 0.7f

    const/high16 v5, 0x3e000000    # 0.125f

    move-object v1, v8

    invoke-direct/range {v1 .. v6}, Lcom/android/launcher3/allapps/a$a;-><init>(Landroid/content/Context;IFFI)V

    aput-object v8, p1, v7

    return-void
.end method

.method private a(Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;
    .locals 0

    if-eqz p1, :cond_0

    .line 203
    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->cancel()V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public G(F)V
    .locals 1

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 143
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/a;->getAlpha()I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 144
    iget-object v0, p0, Lcom/android/launcher3/allapps/a;->NJ:Landroid/animation/ObjectAnimator;

    invoke-direct {p0, v0}, Lcom/android/launcher3/allapps/a;->a(Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/allapps/a;->NJ:Landroid/animation/ObjectAnimator;

    .line 145
    invoke-virtual {p0, p1}, Lcom/android/launcher3/allapps/a;->setAlpha(I)V

    :cond_0
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 161
    iget-object v0, p0, Lcom/android/launcher3/allapps/a;->NH:Lcom/android/launcher3/allapps/a$a;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/allapps/a$a;->draw(Landroid/graphics/Canvas;)V

    const/4 v0, 0x0

    .line 162
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/allapps/a;->NI:[Lcom/android/launcher3/allapps/a$a;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 163
    iget-object v1, p0, Lcom/android/launcher3/allapps/a;->NI:[Lcom/android/launcher3/allapps/a$a;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/android/launcher3/allapps/a$a;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public g(FI)V
    .locals 3

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 129
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/a;->getAlpha()I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 130
    iget-object v0, p0, Lcom/android/launcher3/allapps/a;->NJ:Landroid/animation/ObjectAnimator;

    invoke-direct {p0, v0}, Lcom/android/launcher3/allapps/a;->a(Landroid/animation/ObjectAnimator;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/allapps/a;->NJ:Landroid/animation/ObjectAnimator;

    .line 131
    sget-object v0, Lcom/android/launcher3/ac;->Bz:Landroid/util/Property;

    const/4 v1, 0x1

    new-array v1, v1, [I

    const/4 v2, 0x0

    aput p1, v1, v2

    invoke-static {p0, v0, v1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/allapps/a;->NJ:Landroid/animation/ObjectAnimator;

    .line 133
    iget-object p1, p0, Lcom/android/launcher3/allapps/a;->NJ:Landroid/animation/ObjectAnimator;

    int-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 134
    iget-object p1, p0, Lcom/android/launcher3/allapps/a;->NJ:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    :cond_0
    return-void
.end method

.method public getAlpha()I
    .locals 1

    .line 188
    iget-object v0, p0, Lcom/android/launcher3/allapps/a;->NH:Lcom/android/launcher3/allapps/a$a;

    invoke-virtual {v0}, Lcom/android/launcher3/allapps/a$a;->getAlpha()I

    move-result v0

    return v0
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 156
    iget v0, p0, Lcom/android/launcher3/allapps/a;->mHeight:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 151
    iget v0, p0, Lcom/android/launcher3/allapps/a;->mWidth:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 2

    .line 169
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    .line 170
    iget-object v0, p0, Lcom/android/launcher3/allapps/a;->NH:Lcom/android/launcher3/allapps/a$a;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/allapps/a$a;->updateBounds(Landroid/graphics/Rect;)V

    const/4 v0, 0x0

    .line 171
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/allapps/a;->NI:[Lcom/android/launcher3/allapps/a$a;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 172
    iget-object v1, p0, Lcom/android/launcher3/allapps/a;->NI:[Lcom/android/launcher3/allapps/a$a;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/android/launcher3/allapps/a$a;->updateBounds(Landroid/graphics/Rect;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 174
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/a;->invalidateSelf()V

    return-void
.end method

.method public setAlpha(I)V
    .locals 2

    .line 179
    iget-object v0, p0, Lcom/android/launcher3/allapps/a;->NH:Lcom/android/launcher3/allapps/a$a;

    invoke-virtual {v0, p1}, Lcom/android/launcher3/allapps/a$a;->setAlpha(I)V

    const/4 v0, 0x0

    .line 180
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/allapps/a;->NI:[Lcom/android/launcher3/allapps/a$a;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 181
    iget-object v1, p0, Lcom/android/launcher3/allapps/a;->NI:[Lcom/android/launcher3/allapps/a$a;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/android/launcher3/allapps/a$a;->setAlpha(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 183
    :cond_0
    invoke-virtual {p0}, Lcom/android/launcher3/allapps/a;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
