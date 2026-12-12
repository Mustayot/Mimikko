.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "QuickMenuPoolAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e$a;",
        ">;"
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->mData:Ljava/util/List;

    .line 27
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;)I
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e$a;I)V
    .locals 2

    .line 46
    invoke-virtual {p0, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->lz(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 48
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e$a;->Ua:Landroid/widget/ImageView;

    iget v1, p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->iconResId:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 49
    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e$a;->coD:Landroid/widget/TextView;

    iget-object p2, p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;->label:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public akH()I
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemCount()I
    .locals 1

    const v0, 0x7fffffff

    return v0
.end method

.method public getItemId(I)J
    .locals 2

    .line 60
    invoke-super {p0, p1}, Landroid/support/v7/widget/RecyclerView$Adapter;->getItemId(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public k(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e$a;
    .locals 2

    .line 39
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/android/launcher3/ba$m;->item_quick_menu_icon_pool:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 41
    new-instance p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e$a;

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e$a;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public lz(I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;
    .locals 2

    .line 72
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->mData:Ljava/util/List;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->mData:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr p1, v1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;

    return-object p1
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 21
    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e$a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->a(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e$a;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 21
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->k(Landroid/view/ViewGroup;I)Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e$a;

    move-result-object p1

    return-object p1
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/c;",
            ">;)V"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 32
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 33
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e;->notifyDataSetChanged()V

    return-void
.end method
