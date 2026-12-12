.class public Ldef/boj;
.super Landroid/widget/BaseAdapter;
.source "ResultListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/boj$a;
    }
.end annotation


# instance fields
.field private dCi:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldef/bol;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ldef/bol;",
            ">;)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 23
    iput-object p2, p0, Ldef/boj;->dCi:Ljava/util/List;

    .line 24
    iput-object p1, p0, Ldef/boj;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public bN(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ldef/bol;",
            ">;)V"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Ldef/boj;->dCi:Ljava/util/List;

    if-nez v0, :cond_0

    .line 29
    iput-object p1, p0, Ldef/boj;->dCi:Ljava/util/List;

    goto :goto_0

    .line 31
    :cond_0
    iget-object v0, p0, Ldef/boj;->dCi:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 32
    iget-object v0, p0, Ldef/boj;->dCi:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 34
    :goto_0
    invoke-virtual {p0}, Ldef/boj;->notifyDataSetChanged()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 39
    iget-object v0, p0, Ldef/boj;->dCi:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/boj;->dCi:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 18
    invoke-virtual {p0, p1}, Ldef/boj;->qD(I)Ldef/bol;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 56
    iget-object p2, p0, Ldef/boj;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/zaaach/citypicker/b$i;->cp_item_search_result_listview:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 57
    new-instance p3, Ldef/boj$a;

    invoke-direct {p3}, Ldef/boj$a;-><init>()V

    .line 58
    sget v0, Lcom/zaaach/citypicker/b$g;->tv_item_result_listview_name:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ldef/boj$a;->dCr:Landroid/widget/TextView;

    .line 59
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 61
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ldef/boj$a;

    .line 63
    :goto_0
    iget-object p3, p3, Ldef/boj$a;->dCr:Landroid/widget/TextView;

    iget-object v0, p0, Ldef/boj;->dCi:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bol;

    invoke-virtual {p1}, Ldef/bol;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public qD(I)Ldef/bol;
    .locals 1

    .line 44
    iget-object v0, p0, Ldef/boj;->dCi:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/boj;->dCi:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bol;

    :goto_0
    return-object p1
.end method
