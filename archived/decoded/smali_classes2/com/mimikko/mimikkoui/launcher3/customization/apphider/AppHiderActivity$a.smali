.class Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "AppHiderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Ldef/bik;",
        ">;"
    }
.end annotation


# instance fields
.field clB:I

.field final synthetic cnq:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;

.field mData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->cnq:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 186
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->mData:Ljava/util/List;

    .line 190
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->mData:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 191
    invoke-static {p2}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->clB:I

    return-void
.end method


# virtual methods
.method public a(Ldef/bik;I)V
    .locals 2

    .line 214
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->mData:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;

    .line 215
    sget v0, Lcom/android/launcher3/ba$j;->app_image:I

    invoke-interface {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getIconBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ldef/bik;->a(ILandroid/graphics/Bitmap;)Ldef/bik;

    move-result-object p1

    sget v0, Lcom/android/launcher3/ba$j;->app_name:I

    .line 216
    invoke-interface {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Ldef/bik;->c(ILjava/lang/CharSequence;)Ldef/bik;

    return-void
.end method

.method public getItemCount()I
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public h(Landroid/view/ViewGroup;I)Ldef/bik;
    .locals 2

    .line 203
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    .line 204
    sget v0, Lcom/android/launcher3/ba$m;->item_app_hider:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 205
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 206
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->clB:I

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 207
    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    new-instance p2, Ldef/bik;

    invoke-direct {p2, p1}, Ldef/bik;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 184
    check-cast p1, Ldef/bik;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->a(Ldef/bik;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 184
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->h(Landroid/view/ViewGroup;I)Ldef/bik;

    move-result-object p1

    return-object p1
.end method

.method public remove(I)V
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 226
    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->notifyItemRemoved(I)V

    .line 227
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 228
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->notifyDataSetChanged()V

    .line 230
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->notifyItemRangeChanged(II)V

    return-void
.end method

.method public setNewData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    .line 195
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 196
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 197
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/AppHiderActivity$a;->notifyDataSetChanged()V

    return-void
.end method
