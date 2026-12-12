.class public abstract Ldef/bct;
.super Landroid/support/v4/view/PagerAdapter;
.source "BasicPreviewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/support/v4/view/PagerAdapter;"
    }
.end annotation


# instance fields
.field private cGP:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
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
            "TT;>;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    .line 39
    iput-object p1, p0, Ldef/bct;->mContext:Landroid/content/Context;

    .line 40
    iput-object p2, p0, Ldef/bct;->cGP:Ljava/util/List;

    return-void
.end method


# virtual methods
.method protected abstract a(Landroid/widget/ImageView;Ljava/lang/Object;I)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/ImageView;",
            "TT;I)Z"
        }
    .end annotation
.end method

.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 71
    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 45
    iget-object v0, p0, Ldef/bct;->cGP:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/bct;->cGP:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 3

    .line 57
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/AttacherImageView;

    iget-object v1, p0, Ldef/bct;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/AttacherImageView;-><init>(Landroid/content/Context;)V

    .line 58
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/AttacherImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    new-instance v1, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;

    invoke-direct {v1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;-><init>(Landroid/widget/ImageView;)V

    .line 60
    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/AttacherImageView;->setAttacher(Lcom/mimikko/mimikkoui/photo_process/album/widget/photoview/d;)V

    .line 62
    iget-object v1, p0, Ldef/bct;->cGP:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 63
    invoke-virtual {p0, v0, v1, p2}, Ldef/bct;->a(Landroid/widget/ImageView;Ljava/lang/Object;I)Z

    .line 65
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
