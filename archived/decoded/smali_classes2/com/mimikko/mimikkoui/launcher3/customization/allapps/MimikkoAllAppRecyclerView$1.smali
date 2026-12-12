.class Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$1;
.super Landroid/support/v7/widget/RecyclerView$OnScrollListener;
.source "MimikkoAllAppRecyclerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$1;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroid/support/v7/widget/RecyclerView;I)V
    .locals 1

    .line 59
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroid/support/v7/widget/RecyclerView;I)V

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$1;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->b(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 61
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$1;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->b(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$a;->a(Landroid/support/v7/widget/RecyclerView;I)V

    :cond_0
    return-void
.end method

.method public onScrolled(Landroid/support/v7/widget/RecyclerView;II)V
    .locals 0

    .line 47
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;->onScrolled(Landroid/support/v7/widget/RecyclerView;II)V

    .line 48
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$1;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getAdapter()Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/d;->ajp()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 50
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$1;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    move-result-object p1

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->setVisibility(I)V

    goto :goto_0

    .line 52
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$1;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->setVisibility(I)V

    .line 54
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$1;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->a(Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;)Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView$1;->clm:Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView;->getVisibleSectionNames()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->setHighlightLetters(Ljava/util/List;)V

    return-void
.end method
