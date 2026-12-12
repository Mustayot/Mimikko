.class Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;
.super Landroid/support/v4/view/PagerAdapter;
.source "BrowseMaskLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field private cCI:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic cPT:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;Landroid/content/Context;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroid/graphics/drawable/Drawable;",
            ">;)V"
        }
    .end annotation

    .line 154
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;->cPT:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    .line 152
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;->cCI:Ljava/util/List;

    .line 155
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;->cCI:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    const/4 p1, 0x0

    .line 156
    :goto_0
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 157
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 158
    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 160
    new-instance v1, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$BrowseMaskLayout$b$EGEc-8eFDEzq0x4gb7cBOyARjXA;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/task/ui/-$$Lambda$BrowseMaskLayout$b$EGEc-8eFDEzq0x4gb7cBOyARjXA;-><init>(Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    iget-object v1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;->cCI:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private synthetic e(ILandroid/view/View;)V
    .locals 0

    .line 161
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;->cPT:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    iget-object p2, p2, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPS:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;

    if-eqz p2, :cond_0

    .line 162
    iget-object p2, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;->cPT:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;

    iget-object p2, p2, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout;->cPS:Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;

    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$a;->ny(I)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$EGEc-8eFDEzq0x4gb7cBOyARjXA(Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;->e(ILandroid/view/View;)V

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 185
    iget-object p3, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;->cCI:Ljava/util/List;

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;->cCI:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 2
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 177
    iget-object v0, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;->cCI:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    .line 180
    iget-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/BrowseMaskLayout$b;->cCI:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
