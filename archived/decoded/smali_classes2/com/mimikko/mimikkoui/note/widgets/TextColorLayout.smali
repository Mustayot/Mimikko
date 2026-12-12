.class public Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;
.super Landroid/widget/FrameLayout;
.source "TextColorLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout$a;
    }
.end annotation


# instance fields
.field private cDa:Landroid/widget/LinearLayout;

.field private cDb:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 33
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 34
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->cB(Landroid/content/Context;)V

    return-void
.end method

.method private cB(Landroid/content/Context;)V
    .locals 5

    .line 39
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bbe$l;->layout_note_text_colors:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 41
    sget v1, Ldef/bbe$i;->layout_selector_color_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->cDa:Landroid/widget/LinearLayout;

    .line 42
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Ldef/bbe$c;->TextColors:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v3, Ldef/bbe$g;->note_circle_color_padding:I

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 44
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 45
    new-instance v3, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;-><init>(Landroid/content/Context;)V

    .line 46
    invoke-virtual {v3, p0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 47
    invoke-virtual {v3, p1, p1, p1, p1}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->setPadding(IIII)V

    .line 48
    aget-object v4, v1, v2

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->setPaintColor(I)V

    .line 49
    iget-object v4, p0, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->cDa:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 52
    :cond_0
    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->cDa:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 60
    :cond_0
    instance-of v0, p1, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;

    if-eqz v0, :cond_1

    .line 61
    check-cast p1, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->getPaintColor()I

    move-result p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->setSelectedColors(IZ)V

    :cond_1
    return-void
.end method

.method public setOnTextColorChangedListener(Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout$a;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->cDb:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout$a;

    return-void
.end method

.method public setSelectedColors(IZ)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 66
    :goto_0
    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->cDa:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 67
    iget-object v2, p0, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->cDa:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 68
    instance-of v3, v2, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;

    if-eqz v3, :cond_1

    .line 69
    check-cast v2, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;

    .line 70
    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->getPaintColor()I

    move-result v3

    if-ne p1, v3, :cond_0

    const/4 v3, 0x1

    .line 71
    invoke-virtual {v2, v3}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->setSelector(Z)V

    goto :goto_1

    .line 73
    :cond_0
    invoke-virtual {v2, v0}, Lcom/mimikko/mimikkoui/note/widgets/CircleColorView;->setSelector(Z)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 78
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->cDb:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout$a;

    if-eqz v0, :cond_3

    if-eqz p2, :cond_3

    .line 79
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->cDb:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout$a;

    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout$a;->md(I)V

    :cond_3
    return-void
.end method
