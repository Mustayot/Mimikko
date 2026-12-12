.class Lcom/mimikko/user/function/vipdetail/VipDetailActivity$a;
.super Landroid/support/v4/view/PagerAdapter;
.source "VipDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/user/function/vipdetail/VipDetailActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field BN:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/mimikko/user/widget/VipCardContainerView;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic duZ:Lcom/mimikko/user/function/vipdetail/VipDetailActivity;


# direct methods
.method public constructor <init>(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;)V
    .locals 0

    .line 274
    iput-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$a;->duZ:Lcom/mimikko/user/function/vipdetail/VipDetailActivity;

    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    .line 272
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$a;->BN:Landroid/util/SparseArray;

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

    .line 291
    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 2

    .line 296
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$a;->duZ:Lcom/mimikko/user/function/vipdetail/VipDetailActivity;

    invoke-static {v0}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$a;->duZ:Lcom/mimikko/user/function/vipdetail/VipDetailActivity;

    invoke-static {v1}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->b(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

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

    .line 280
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$a;->BN:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/widget/VipCardContainerView;

    if-nez v0, :cond_0

    .line 282
    iget-object v0, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$a;->duZ:Lcom/mimikko/user/function/vipdetail/VipDetailActivity;

    invoke-static {v0, p1, p2}, Lcom/mimikko/user/function/vipdetail/VipDetailActivity;->a(Lcom/mimikko/user/function/vipdetail/VipDetailActivity;Landroid/view/ViewGroup;I)Lcom/mimikko/user/widget/VipCardContainerView;

    move-result-object v0

    .line 283
    iget-object v1, p0, Lcom/mimikko/user/function/vipdetail/VipDetailActivity$a;->BN:Landroid/util/SparseArray;

    invoke-virtual {v1, p2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 285
    :cond_0
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v0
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
