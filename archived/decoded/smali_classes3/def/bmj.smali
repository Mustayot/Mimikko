.class public Ldef/bmj;
.super Ljava/lang/Object;
.source "FlexboxUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static V(Landroid/content/Context;I)I
    .locals 0

    .line 70
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p1, p1

    .line 71
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    :goto_0
    return p1
.end method

.method public static a(Landroid/content/Context;Ljava/util/List;Lcom/google/android/flexbox/FlexboxLayout;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/google/android/flexbox/FlexboxLayout;",
            "I)V"
        }
    .end annotation

    .line 26
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 28
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {p0, v2, p3}, Ldef/bmj;->l(Landroid/content/Context;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/google/android/flexbox/FlexboxLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static synthetic a(Ljava/lang/String;Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 40
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string v0, "/wallpaper/searchresult"

    invoke-virtual {p2, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string v0, "keyword"

    .line 41
    invoke-virtual {p2, v0, p0}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p2

    .line 42
    invoke-virtual {p2, p1}, Ldef/att;->cn(Landroid/content/Context;)V

    .line 43
    invoke-static {p1, p0}, Ldef/bmo;->au(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static l(Landroid/content/Context;Ljava/lang/String;I)Landroid/view/View;
    .locals 2

    .line 33
    sget v0, Ldef/bmh$l;->item_wallpaper_flow:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 35
    sget v1, Ldef/bmh$i;->flowitem:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v1, 0x11

    .line 36
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 37
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 38
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 39
    new-instance v1, Ldef/-$$Lambda$bmj$Ojnnm_FGLADOU6j24j0vUumAXo4;

    invoke-direct {v1, p1, p0}, Ldef/-$$Lambda$bmj$Ojnnm_FGLADOU6j24j0vUumAXo4;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 47
    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 48
    instance-of v1, p1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_0

    .line 49
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p2, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_0
    const/4 p1, 0x4

    .line 51
    invoke-static {p0, p1}, Ldef/bmj;->V(Landroid/content/Context;I)I

    move-result p1

    const/16 p2, 0x8

    .line 52
    invoke-static {p0, p2}, Ldef/bmj;->V(Landroid/content/Context;I)I

    move-result p2

    .line 53
    invoke-static {v0, p2, p1, p2, p1}, Landroid/support/v4/view/ViewCompat;->setPaddingRelative(Landroid/view/View;IIII)V

    .line 54
    new-instance p1, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;-><init>(II)V

    const/4 p2, 0x6

    .line 57
    invoke-static {p0, p2}, Ldef/bmj;->V(Landroid/content/Context;I)I

    move-result p2

    const/16 v1, 0x10

    .line 58
    invoke-static {p0, v1}, Ldef/bmj;->V(Landroid/content/Context;I)I

    move-result p0

    const/4 v1, 0x0

    .line 59
    invoke-virtual {p1, p2, p0, p2, v1}, Lcom/google/android/flexbox/FlexboxLayout$LayoutParams;->setMargins(IIII)V

    .line 60
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static synthetic lambda$Ojnnm_FGLADOU6j24j0vUumAXo4(Ljava/lang/String;Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Ldef/bmj;->a(Ljava/lang/String;Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method
