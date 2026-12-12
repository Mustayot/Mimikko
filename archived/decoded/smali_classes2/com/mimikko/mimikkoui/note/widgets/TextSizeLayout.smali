.class public Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;
.super Landroid/widget/FrameLayout;
.source "TextSizeLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout$a;
    }
.end annotation


# instance fields
.field private cDc:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout$a;

.field private cDd:Landroid/widget/TextView;

.field private cDe:Landroid/widget/TextView;

.field private cDf:Landroid/widget/TextView;

.field private size:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 31
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 37
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cB(Landroid/content/Context;)V

    return-void
.end method

.method private bN(Landroid/view/View;)I
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDe:Landroid/widget/TextView;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x5

    return p1

    .line 77
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDf:Landroid/widget/TextView;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x6

    return p1

    :cond_1
    const/4 p1, 0x4

    return p1
.end method

.method private cB(Landroid/content/Context;)V
    .locals 2

    .line 42
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Ldef/bbe$l;->layout_note_text_size:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 43
    sget v0, Ldef/bbe$i;->tv_note_textsize_small:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDd:Landroid/widget/TextView;

    .line 44
    sget v0, Ldef/bbe$i;->tv_note_textsize_medium:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDe:Landroid/widget/TextView;

    .line 45
    sget v0, Ldef/bbe$i;->tv_note_textsize_large:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDf:Landroid/widget/TextView;

    .line 47
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDd:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDe:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDf:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 51
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private ms(I)Landroid/view/View;
    .locals 1

    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    .line 86
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDe:Landroid/widget/TextView;

    return-object p1

    :cond_0
    const/4 v0, 0x6

    if-ne p1, v0, :cond_1

    .line 88
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDf:Landroid/widget/TextView;

    return-object p1

    .line 90
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDd:Landroid/widget/TextView;

    return-object p1
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 57
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->bN(Landroid/view/View;)I

    move-result p1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->setSelectedTextSize(IZ)V

    return-void
.end method

.method public setOnTextSizeChangedListener(Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout$a;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDc:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout$a;

    return-void
.end method

.method public setSelectedTextSize(IZ)V
    .locals 2

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDd:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDe:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 65
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDf:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 67
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->ms(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDc:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout$a;

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    .line 70
    iget-object p2, p0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->cDc:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout$a;

    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout$a;->me(I)V

    :cond_0
    return-void
.end method
