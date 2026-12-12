.class public Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;
.super Landroid/support/v7/widget/Toolbar;
.source "SimpleToolbar.java"


# instance fields
.field private cAh:Landroid/widget/ImageView;

.field private cAi:Landroid/widget/TextView;

.field private cCZ:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 31
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/Toolbar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 33
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;->cB(Landroid/content/Context;)V

    return-void
.end method

.method private cB(Landroid/content/Context;)V
    .locals 2

    .line 38
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Ldef/bbe$l;->note_simple_toolbar:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 40
    sget v0, Ldef/bbe$i;->iv_note_toolbar_back:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;->cAh:Landroid/widget/ImageView;

    .line 41
    sget v0, Ldef/bbe$i;->iv_note_toolbar_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;->cAi:Landroid/widget/TextView;

    .line 44
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getToolbarBackView()Landroid/widget/ImageView;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;->cAh:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getToolbarMenuView()Landroid/widget/TextView;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;->cCZ:Landroid/widget/TextView;

    return-object v0
.end method

.method public getToolbarTitleView()Landroid/widget/TextView;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/SimpleToolbar;->cAi:Landroid/widget/TextView;

    return-object v0
.end method
