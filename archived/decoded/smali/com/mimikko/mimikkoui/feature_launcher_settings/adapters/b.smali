.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "DockAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$b;,
        Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;",
        ">;"
    }
.end annotation


# instance fields
.field cav:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;",
            ">;"
        }
    .end annotation
.end field

.field caw:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$b;

.field mContext:Landroid/content/Context;

.field private mLayoutInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;",
            ">;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->mContext:Landroid/content/Context;

    .line 35
    iput-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->cav:Ljava/util/List;

    .line 36
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->mLayoutInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method private a(Landroid/widget/CheckBox;)V
    .locals 4

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_title_not_choice:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v0

    .line 87
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_title_choice:I

    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v1

    .line 88
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->setTint(I)V

    .line 89
    invoke-static {v0, v1}, Ldef/bgu;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    .line 90
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;ILandroid/view/View;)V
    .locals 1

    .line 54
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->caw:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$b;

    if-eqz p3, :cond_0

    .line 55
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->caw:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$b;

    invoke-interface {p3, p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$b;->onItemClick(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;I)V

    .line 57
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->isSeleted()Z

    move-result p3

    if-eqz p3, :cond_1

    return-void

    .line 60
    :cond_1
    iget-object p3, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->cav:Ljava/util/List;

    invoke-static {p3}, Ldef/ib;->c(Ljava/lang/Iterable;)Ldef/ib;

    move-result-object p3

    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/-$$Lambda$b$Go7mBwlwfF-c9L4-S0UXd4wbzAc;

    invoke-direct {v0, p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/-$$Lambda$b$Go7mBwlwfF-c9L4-S0UXd4wbzAc;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;I)V

    invoke-virtual {p3, v0}, Ldef/ib;->f(Ldef/ij;)V

    return-void
.end method

.method private synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;ILcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;)V
    .locals 1

    .line 61
    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->isSeleted()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 62
    invoke-virtual {p3, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->setSeleted(Z)V

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->cav:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->notifyItemChanged(I)V

    .line 65
    :cond_0
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->getType()I

    move-result p1

    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->getType()I

    move-result v0

    if-ne p1, v0, :cond_1

    invoke-virtual {p3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->isSeleted()Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 66
    invoke-virtual {p3, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->setSeleted(Z)V

    .line 67
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->notifyItemChanged(I)V

    :cond_1
    return-void
.end method

.method public static synthetic lambda$Go7mBwlwfF-c9L4-S0UXd4wbzAc(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;ILcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;ILcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;)V

    return-void
.end method

.method public static synthetic lambda$HIFS8gGoQku_evGANAH-yvhvAfc(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;ILandroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;I)V
    .locals 3

    .line 48
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->cav:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;

    if-eqz v0, :cond_0

    .line 50
    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->getResId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 51
    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;)Landroid/widget/CheckBox;

    move-result-object v1

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;->isSeleted()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 52
    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;)Landroid/widget/CheckBox;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->a(Landroid/widget/CheckBox;)V

    .line 53
    iget-object p1, p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;->itemView:Landroid/view/View;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/-$$Lambda$b$HIFS8gGoQku_evGANAH-yvhvAfc;

    invoke-direct {v1, p0, v0, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/-$$Lambda$b$HIFS8gGoQku_evGANAH-yvhvAfc;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/Dock;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$b;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->caw:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$b;

    return-void
.end method

.method public e(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;
    .locals 2

    .line 42
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->mLayoutInflater:Landroid/view/LayoutInflater;

    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->item_dock:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 43
    new-instance p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;

    invoke-direct {p2, p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;Landroid/view/View;)V

    return-object p2
.end method

.method public getItemCount()I
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->cav:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->cav:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 25
    check-cast p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 25
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;->e(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;

    move-result-object p1

    return-object p1
.end method
