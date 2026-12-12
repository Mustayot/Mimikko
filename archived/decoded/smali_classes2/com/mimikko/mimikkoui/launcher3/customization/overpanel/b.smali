.class public Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;
.super Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;
.source "DefaultBottomPanelAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a<",
        "Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;",
        ">;"
    }
.end annotation


# instance fields
.field private crp:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;

.field private translateY:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;",
            ">;)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;Ljava/util/List;)V

    .line 36
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->alH()V

    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/android/launcher3/ba$g;->bottom_panel_translate_y:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->translateY:I

    return-void
.end method

.method private alH()V
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->crg:Ljava/util/List;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$2;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$2;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method


# virtual methods
.method protected a(Landroid/view/View;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;)Landroid/view/View;
    .locals 2

    .line 74
    check-cast p1, Landroid/widget/TextView;

    const/16 v0, 0x11

    .line 75
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 76
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->alI()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 77
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->context:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->getIconResId()I

    move-result v1

    invoke-static {v0, v1}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    .line 87
    invoke-virtual {p1, v1, v0, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 88
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->translateY:I

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->crp:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->crp:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;->alI()I

    move-result p2

    invoke-interface {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;->v(Landroid/view/View;I)V

    :cond_0
    return-object p1
.end method

.method protected a(Landroid/util/Pair;II)Landroid/view/ViewGroup;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;>;II)",
            "Landroid/view/ViewGroup;"
        }
    .end annotation

    .line 62
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/support/v7/widget/GridLayout;

    .line 63
    invoke-virtual {v0}, Landroid/support/v7/widget/GridLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/support/v7/widget/GridLayout;->removeViews(II)V

    :goto_0
    if-ge p2, p3, :cond_0

    .line 65
    iget-object v1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->crg:Ljava/util/List;

    invoke-interface {v3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;

    invoke-virtual {p0, v1, v3}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->a(Landroid/view/View;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;)Landroid/view/View;

    move-result-object v1

    .line 66
    invoke-virtual {p0, v1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->u(Landroid/view/View;I)Landroid/support/v7/widget/GridLayout$LayoutParams;

    move-result-object v3

    .line 67
    invoke-virtual {v0, v1, v3}, Landroid/support/v7/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 p2, p2, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->crp:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;

    return-void
.end method

.method public ajl()Landroid/view/View;
    .locals 3

    .line 42
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/android/launcher3/ba$m;->bottom_pannel_item_template:I

    const/4 v2, 0x0

    .line 43
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    return-object v0
.end method

.method public ajm()Landroid/view/ViewGroup;
    .locals 4

    .line 49
    new-instance v0, Landroid/support/v7/widget/GridLayout;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/support/v7/widget/GridLayout;-><init>(Landroid/content/Context;)V

    .line 50
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 53
    invoke-virtual {v0, v1}, Landroid/support/v7/widget/GridLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->numColumns:I

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/GridLayout;->setColumnCount(I)V

    return-object v0
.end method

.method protected synthetic b(Landroid/view/View;Ljava/lang/Object;)Landroid/view/View;
    .locals 0

    .line 25
    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->a(Landroid/view/View;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method protected u(Landroid/view/View;I)Landroid/support/v7/widget/GridLayout$LayoutParams;
    .locals 2

    .line 96
    iget p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->numColumns:I

    div-int p1, p2, p1

    sget-object v0, Landroid/support/v7/widget/GridLayout;->CENTER:Landroid/support/v7/widget/GridLayout$Alignment;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Landroid/support/v7/widget/GridLayout;->spec(ILandroid/support/v7/widget/GridLayout$Alignment;F)Landroid/support/v7/widget/GridLayout$Spec;

    move-result-object p1

    .line 97
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->numColumns:I

    rem-int/2addr p2, v0

    sget-object v0, Landroid/support/v7/widget/GridLayout;->CENTER:Landroid/support/v7/widget/GridLayout$Alignment;

    invoke-static {p2, v0, v1}, Landroid/support/v7/widget/GridLayout;->spec(ILandroid/support/v7/widget/GridLayout$Alignment;F)Landroid/support/v7/widget/GridLayout$Spec;

    move-result-object p2

    .line 98
    new-instance v0, Landroid/support/v7/widget/GridLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/support/v7/widget/GridLayout$LayoutParams;-><init>(Landroid/support/v7/widget/GridLayout$Spec;Landroid/support/v7/widget/GridLayout$Spec;)V

    const/4 p1, -0x2

    .line 99
    iput p1, v0, Landroid/support/v7/widget/GridLayout$LayoutParams;->height:I

    .line 100
    iput p1, v0, Landroid/support/v7/widget/GridLayout$LayoutParams;->width:I

    return-object v0
.end method
