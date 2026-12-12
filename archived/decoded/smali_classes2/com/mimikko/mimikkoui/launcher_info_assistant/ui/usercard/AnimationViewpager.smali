.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;
.super Landroid/support/v4/view/ViewPager;
.source "AnimationViewpager.java"


# instance fields
.field private car:Landroid/widget/TextView;

.field private cwU:Landroid/view/View;

.field private cwV:Landroid/view/View;

.field private cwW:Landroid/widget/TextView;

.field private cwX:Landroid/widget/TextView;

.field private cwY:Landroid/widget/TextView;

.field private cwZ:Landroid/view/View$OnClickListener;

.field private cxa:Landroid/view/View$OnClickListener;

.field private cxb:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private cxc:Landroid/support/v4/view/PagerAdapter;

.field private mPageTransformer:Landroid/support/v4/view/ViewPager$PageTransformer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 70
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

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

    .line 74
    invoke-direct {p0, p1, p2}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 42
    new-instance p2, Ljava/util/ArrayList;

    const/4 v0, 0x2

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cxb:Ljava/util/List;

    .line 44
    new-instance p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager$1;

    invoke-direct {p2, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager$1;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cxc:Landroid/support/v4/view/PagerAdapter;

    .line 75
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cB(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;)Ljava/util/List;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cxb:Ljava/util/List;

    return-object p0
.end method

.method private anL()V
    .locals 5

    .line 120
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ldef/bak$o;->hello_label:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 121
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwW:Landroid/widget/TextView;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Ldef/bap;->eM(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic bB(Landroid/view/View;)V
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cxa:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cxa:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private synthetic bk(Landroid/view/View;)V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwZ:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_0

    .line 93
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwZ:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$KkU7yflAtFpBqNHKcYCucNcxzNw(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->bk(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$PTspcFMLKsBYAH7MH3gVUYljWdI(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->bB(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public anM()V
    .locals 1

    const/4 v0, 0x1

    .line 125
    invoke-virtual {p0, v0, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->setCurrentItem(IZ)V

    return-void
.end method

.method public anN()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 129
    invoke-virtual {p0, v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->setCurrentItem(IZ)V

    return-void
.end method

.method public anO()Z
    .locals 1

    .line 133
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->getCurrentItem()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public anP()V
    .locals 4

    .line 137
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->getCurrentItem()I

    move-result v0

    .line 138
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->requestLayout()V

    .line 139
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->mPageTransformer:Landroid/support/v4/view/ViewPager$PageTransformer;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwU:Landroid/view/View;

    rsub-int/lit8 v3, v0, 0x0

    int-to-float v3, v3

    invoke-interface {v1, v2, v3}, Landroid/support/v4/view/ViewPager$PageTransformer;->transformPage(Landroid/view/View;F)V

    .line 140
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->mPageTransformer:Landroid/support/v4/view/ViewPager$PageTransformer;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwV:Landroid/view/View;

    rsub-int/lit8 v0, v0, 0x1

    int-to-float v0, v0

    invoke-interface {v1, v2, v0}, Landroid/support/v4/view/ViewPager$PageTransformer;->transformPage(Landroid/view/View;F)V

    return-void
.end method

.method protected cB(Landroid/content/Context;)V
    .locals 3

    .line 79
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bak$l;->item_top_title_layout:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwU:Landroid/view/View;

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwU:Landroid/view/View;

    sget v1, Ldef/bak$i;->top_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwX:Landroid/widget/TextView;

    .line 82
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwU:Landroid/view/View;

    sget v1, Ldef/bak$i;->sub_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwY:Landroid/widget/TextView;

    .line 83
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cxb:Ljava/util/List;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwU:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Ldef/bak$l;->item_top_title_layout:I

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwV:Landroid/view/View;

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwV:Landroid/view/View;

    sget v1, Ldef/bak$i;->top_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->car:Landroid/widget/TextView;

    .line 88
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwV:Landroid/view/View;

    sget v1, Ldef/bak$i;->sub_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwW:Landroid/widget/TextView;

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cxb:Ljava/util/List;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwV:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 91
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwU:Landroid/view/View;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$AnimationViewpager$KkU7yflAtFpBqNHKcYCucNcxzNw;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$AnimationViewpager$KkU7yflAtFpBqNHKcYCucNcxzNw;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwV:Landroid/view/View;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$AnimationViewpager$PTspcFMLKsBYAH7MH3gVUYljWdI;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$AnimationViewpager$PTspcFMLKsBYAH7MH3gVUYljWdI;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->setTimeContainer()V

    .line 103
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->anL()V

    const/high16 v0, 0x429a0000    # 77.0f

    .line 105
    invoke-static {p1, v0}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result p1

    .line 106
    new-instance v0, Ldef/ban;

    invoke-direct {v0, p1}, Ldef/ban;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->mPageTransformer:Landroid/support/v4/view/ViewPager$PageTransformer;

    .line 107
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->mPageTransformer:Landroid/support/v4/view/ViewPager$PageTransformer;

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->setPageTransformer(ZLandroid/support/v4/view/ViewPager$PageTransformer;)V

    .line 108
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cxc:Landroid/support/v4/view/PagerAdapter;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 109
    invoke-virtual {p0, v2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->setCurrentItem(I)V

    return-void
.end method

.method public setSubTitle(Ljava/lang/String;)V
    .locals 1

    .line 148
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwW:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTimeClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwZ:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setTimeContainer()V
    .locals 2

    .line 113
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bgs;->fX(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 114
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwX:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 115
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/bgs;->fY(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 116
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cwY:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->car:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setWelcomeClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->cxa:Landroid/view/View$OnClickListener;

    return-void
.end method
