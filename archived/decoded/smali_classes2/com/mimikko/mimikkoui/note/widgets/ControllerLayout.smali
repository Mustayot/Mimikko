.class public Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;
.super Landroid/widget/FrameLayout;
.source "ControllerLayout.java"


# instance fields
.field private final TAG:Ljava/lang/String;

.field cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

.field cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 27
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 31
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->TAG:Ljava/lang/String;

    .line 33
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->Qz()V

    return-void
.end method

.method private Qz()V
    .locals 2

    .line 39
    new-instance v0, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    .line 40
    new-instance v0, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    .line 44
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->addView(Landroid/view/View;)V

    .line 45
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->addView(Landroid/view/View;)V

    .line 46
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->setVisibility(I)V

    .line 47
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->setVisibility(I)V

    .line 49
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->apI()V

    return-void
.end method

.method private synthetic apL()V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    invoke-static {v0}, Ldef/baw;->bK(Landroid/view/View;)V

    return-void
.end method

.method private synthetic apM()V
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    invoke-static {v0}, Ldef/baw;->bK(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$92IAXHRlHHCz6rA9BvJoIcghoNE(Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->apL()V

    return-void
.end method

.method public static synthetic lambda$OGvmtShhvgzb2kdiYAyVGbQ9-6I(Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->apM()V

    return-void
.end method


# virtual methods
.method public apG()V
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getSelectorTextColorsStatus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    invoke-static {v0}, Ldef/baw;->bL(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public apH()V
    .locals 1

    .line 97
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getSelectorTextSizeStatus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    invoke-static {v0}, Ldef/baw;->bL(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public apI()V
    .locals 0

    .line 104
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->apG()V

    .line 105
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->apH()V

    return-void
.end method

.method public apJ()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    if-nez v0, :cond_0

    return-void

    .line 114
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getSelectorTextColorsStatus()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    invoke-static {v0}, Ldef/baw;->bL(Landroid/view/View;)V

    return-void

    .line 125
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getSelectorTextSizeStatus()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 126
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    new-instance v1, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$ControllerLayout$OGvmtShhvgzb2kdiYAyVGbQ9-6I;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$ControllerLayout$OGvmtShhvgzb2kdiYAyVGbQ9-6I;-><init>(Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;)V

    invoke-static {v0, v1}, Ldef/baw;->b(Landroid/view/View;Ldef/baw$a;)V

    return-void

    .line 131
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    invoke-static {v0}, Ldef/baw;->bK(Landroid/view/View;)V

    return-void
.end method

.method public apK()V
    .locals 2

    .line 163
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 169
    :cond_0
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getSelectorTextSizeStatus()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 170
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    invoke-static {v0}, Ldef/baw;->bL(Landroid/view/View;)V

    return-void

    .line 174
    :cond_1
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getSelectorTextColorsStatus()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 175
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    new-instance v1, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$ControllerLayout$92IAXHRlHHCz6rA9BvJoIcghoNE;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/note/widgets/-$$Lambda$ControllerLayout$92IAXHRlHHCz6rA9BvJoIcghoNE;-><init>(Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;)V

    invoke-static {v0, v1}, Ldef/baw;->b(Landroid/view/View;Ldef/baw$a;)V

    return-void

    .line 186
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    invoke-static {v0}, Ldef/baw;->bK(Landroid/view/View;)V

    return-void

    .line 164
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->TAG:Ljava/lang/String;

    const-string v1, " mTextColorLayout , mNotePaperLayout Or mTextSizeLayout is null "

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getSelectorTextColorsStatus()Z
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public getSelectorTextSizeStatus()Z
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 54
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 55
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 57
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v2, p1, p2}, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->measureChild(Landroid/view/View;II)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setOnTextColorChangedListener(Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout$a;)V
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    if-nez v0, :cond_0

    return-void

    .line 208
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->setOnTextColorChangedListener(Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout$a;)V

    return-void
.end method

.method public setOnTextSizeChangedListener(Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout$a;)V
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    if-nez v0, :cond_0

    return-void

    .line 223
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->setOnTextSizeChangedListener(Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout$a;)V

    return-void
.end method

.method public setSelectedTextColor(IZ)V
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    if-nez v0, :cond_0

    return-void

    .line 193
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCn:Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/note/widgets/TextColorLayout;->setSelectedColors(IZ)V

    return-void
.end method

.method public setSelectedTextSize(IZ)V
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    if-nez v0, :cond_0

    return-void

    .line 200
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/note/widgets/ControllerLayout;->cCo:Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;

    invoke-virtual {v0, p1, p2}, Lcom/mimikko/mimikkoui/note/widgets/TextSizeLayout;->setSelectedTextSize(IZ)V

    return-void
.end method
