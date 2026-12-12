.class public Ldef/biw;
.super Ldef/bit;
.source "TwoStatePreferenceItem.java"


# instance fields
.field public checked:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ldef/bit;-><init>()V

    return-void
.end method

.method private k(Landroid/view/View;Z)V
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 33
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 34
    check-cast p1, Landroid/view/ViewGroup;

    .line 35
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 37
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v2, p2}, Ldef/biw;->k(Landroid/view/View;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 39
    instance-of v0, p1, Landroid/widget/Checkable;

    if-eqz v0, :cond_1

    .line 40
    check-cast p1, Landroid/widget/Checkable;

    invoke-interface {p1, p2}, Landroid/widget/Checkable;->setChecked(Z)V

    :cond_1
    return-void
.end method

.method private y(Landroid/view/View;I)V
    .locals 1

    .line 58
    instance-of v0, p1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    if-eqz v0, :cond_0

    .line 59
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 60
    check-cast p1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    invoke-static {p1, p2, v0}, Ldef/bhs;->a(Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;IZ)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Ldef/biu;)V
    .locals 2

    .line 46
    invoke-super {p0, p1}, Ldef/bit;->a(Ldef/biu;)V

    .line 47
    iget v0, p0, Ldef/biw;->cXk:I

    if-eqz v0, :cond_0

    .line 48
    iget v0, p0, Ldef/biw;->cXk:I

    iget-boolean v1, p0, Ldef/biw;->checked:Z

    invoke-virtual {p1, v0, v1}, Ldef/biu;->t(IZ)Ldef/bik;

    .line 49
    iget v0, p0, Ldef/biw;->cXf:I

    if-eqz v0, :cond_0

    .line 50
    iget v0, p0, Ldef/biw;->cXk:I

    invoke-virtual {p1, v0}, Ldef/biu;->getView(I)Landroid/view/View;

    move-result-object p1

    .line 51
    iget v0, p0, Ldef/biw;->cXf:I

    invoke-direct {p0, p1, v0}, Ldef/biw;->y(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method public j(Landroid/view/View;Z)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 23
    iput-boolean p2, p0, Ldef/biw;->checked:Z

    if-eqz p1, :cond_0

    .line 24
    iget v0, p0, Ldef/biw;->cXk:I

    if-eqz v0, :cond_0

    .line 25
    iget v0, p0, Ldef/biw;->cXk:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 26
    instance-of v0, p1, Lcom/mimikko/mimikkoui/toolkit/widget/SwitchButton;

    if-eqz v0, :cond_0

    .line 27
    invoke-direct {p0, p1, p2}, Ldef/biw;->k(Landroid/view/View;Z)V

    :cond_0
    return-void
.end method

.method public setChecked(Z)V
    .locals 0

    .line 19
    iput-boolean p1, p0, Ldef/biw;->checked:Z

    return-void
.end method
