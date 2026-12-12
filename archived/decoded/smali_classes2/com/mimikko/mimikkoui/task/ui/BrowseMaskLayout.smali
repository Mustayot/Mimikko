.class public Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;
.super Landroid/widget/FrameLayout;
.source "BrowseMaskLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;,
        Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BrowseMaskLayout"


# instance fields
.field private bYc:Landroid/support/v4/view/ViewPager;

.field private cPM:Lcom/mimikko/mimikkoui/task/c;

.field private cPN:Landroid/widget/TextView;

.field private cPO:Landroid/widget/TextView;

.field private cPP:Landroid/widget/TextView;

.field private cPQ:Lme/relex/circleindicator/CircleIndicator;

.field cPR:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;

.field protected cPS:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 53
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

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

    .line 57
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 59
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cB(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic bk(Landroid/view/View;)V
    .locals 0

    .line 94
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPS:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;

    if-eqz p1, :cond_0

    .line 95
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPS:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;->asP()V

    :cond_0
    return-void
.end method

.method private cB(Landroid/content/Context;)V
    .locals 5

    .line 63
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/task/d$k;->layout_task_browse:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 67
    sget v1, Lcom/mimikko/mimikkoui/task/d$i;->viewpager_task_browse:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/support/v4/view/ViewPager;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->bYc:Landroid/support/v4/view/ViewPager;

    .line 68
    sget v1, Lcom/mimikko/mimikkoui/task/d$i;->tv_back:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPN:Landroid/widget/TextView;

    .line 69
    sget v1, Lcom/mimikko/mimikkoui/task/d$i;->tv_step:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPO:Landroid/widget/TextView;

    .line 70
    sget v1, Lcom/mimikko/mimikkoui/task/d$i;->tv_max:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPP:Landroid/widget/TextView;

    .line 71
    sget v1, Lcom/mimikko/mimikkoui/task/d$i;->viewpager_indicator:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lme/relex/circleindicator/CircleIndicator;

    iput-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPQ:Lme/relex/circleindicator/CircleIndicator;

    .line 73
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->bYc:Landroid/support/v4/view/ViewPager;

    new-instance v2, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$1;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$1;-><init>(Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;)V

    invoke-virtual {v1, v2}, Landroid/support/v4/view/ViewPager;->addOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 93
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPN:Landroid/widget/TextView;

    new-instance v2, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$BrowseMaskLayout$_rdA92THcE7z11Dygi8fZo36Azg;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$BrowseMaskLayout$_rdA92THcE7z11Dygi8fZo36Azg;-><init>(Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 99
    sget v2, Lcom/mimikko/mimikkoui/task/d$f;->guide_task_status_bar_color:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 100
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 101
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 102
    invoke-static {p1}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 103
    invoke-virtual {p0, v1, v2}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 105
    invoke-static {p1}, Ldef/bhm;->fn(Landroid/content/Context;)I

    move-result p1

    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 106
    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static synthetic lambda$_rdA92THcE7z11Dygi8fZo36Azg(Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->bk(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 2

    .line 141
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 142
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPM:Lcom/mimikko/mimikkoui/task/c;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->a(Lcom/mimikko/mimikkoui/task/c;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 147
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 148
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPM:Lcom/mimikko/mimikkoui/task/c;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->b(Lcom/mimikko/mimikkoui/task/c;)V

    return-void
.end method

.method public setDrawable(Ljava/util/List;)V
    .locals 2
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/drawable/Drawable;",
            ">;)V"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPR:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;

    if-nez v0, :cond_0

    .line 116
    new-instance v0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;-><init>(Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPR:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;

    .line 117
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->bYc:Landroid/support/v4/view/ViewPager;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPR:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    const/4 p1, 0x0

    .line 118
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->setViewPagetPosition(I)V

    .line 119
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPQ:Lme/relex/circleindicator/CircleIndicator;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->bYc:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p1, v0}, Lme/relex/circleindicator/CircleIndicator;->setViewPager(Landroid/support/v4/view/ViewPager;)V

    :cond_0
    return-void
.end method

.method public setMask(Lcom/mimikko/mimikkoui/task/c;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPM:Lcom/mimikko/mimikkoui/task/c;

    return-void
.end method

.method public setMaxStep(Ljava/lang/String;)V
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPP:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setOnTaskBrowseEventListener(Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPS:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;

    return-void
.end method

.method public setStep(Ljava/lang/String;)V
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPO:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setViewPagetPosition(I)V
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->bYc:Landroid/support/v4/view/ViewPager;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    return-void
.end method
