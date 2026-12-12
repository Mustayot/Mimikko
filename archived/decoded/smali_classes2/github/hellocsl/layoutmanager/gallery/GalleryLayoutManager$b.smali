.class Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;
.super Landroid/support/v7/widget/RecyclerView$OnScrollListener;
.source "GalleryLayoutManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

.field dCO:Z

.field mState:I


# direct methods
.method private constructor <init>(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)V
    .locals 0

    .line 926
    iput-object p1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$1;)V
    .locals 0

    .line 926
    invoke-direct {p0, p1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;-><init>(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroid/support/v7/widget/RecyclerView;I)V
    .locals 3

    .line 962
    invoke-super {p0, p1, p2}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroid/support/v7/widget/RecyclerView;I)V

    .line 963
    iput p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->mState:I

    .line 967
    iget p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->mState:I

    if-nez p2, :cond_3

    .line 968
    iget-object p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-static {p2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->a(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Landroid/support/v7/widget/LinearSnapHelper;

    move-result-object p2

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/support/v7/widget/LinearSnapHelper;->findSnapView(Landroid/support/v7/widget/RecyclerView$LayoutManager;)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 970
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->getPosition(Landroid/view/View;)I

    move-result v0

    .line 971
    iget-object v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget v1, v1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    .line 972
    iget-object v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget-object v1, v1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCG:Landroid/view/View;

    if-eqz v1, :cond_0

    .line 973
    iget-object v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget-object v1, v1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCG:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setSelected(Z)V

    .line 975
    :cond_0
    iget-object v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iput-object p2, v1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCG:Landroid/view/View;

    .line 976
    iget-object v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget-object v1, v1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCG:Landroid/view/View;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setSelected(Z)V

    .line 977
    iget-object v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iput v0, v1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    .line 978
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-static {v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->c(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 979
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-static {v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->c(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;

    move-result-object v0

    iget-object v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget v1, v1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    invoke-interface {v0, p1, p2, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;->onItemSelected(Landroid/support/v7/widget/RecyclerView;Landroid/view/View;I)V

    goto :goto_0

    .line 981
    :cond_1
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-static {v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->b(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-static {v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->c(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCO:Z

    if-eqz v0, :cond_3

    .line 982
    iput-boolean v2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCO:Z

    .line 983
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-static {v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->c(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;

    move-result-object v0

    iget-object v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget v1, v1, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    invoke-interface {v0, p1, p2, v1}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;->onItemSelected(Landroid/support/v7/widget/RecyclerView;Landroid/view/View;I)V

    goto :goto_0

    :cond_2
    const-string p1, "GalleryLayoutManager"

    const-string p2, "onScrollStateChanged: snap null"

    .line 986
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method public onScrolled(Landroid/support/v7/widget/RecyclerView;II)V
    .locals 2

    .line 932
    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;->onScrolled(Landroid/support/v7/widget/RecyclerView;II)V

    .line 933
    iget-object p2, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-static {p2}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->a(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Landroid/support/v7/widget/LinearSnapHelper;

    move-result-object p2

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/support/v7/widget/LinearSnapHelper;->findSnapView(Landroid/support/v7/widget/RecyclerView$LayoutManager;)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 935
    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/support/v7/widget/RecyclerView$LayoutManager;->getPosition(Landroid/view/View;)I

    move-result p3

    .line 936
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget v0, v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    if-eq p3, v0, :cond_2

    .line 937
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget-object v0, v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCG:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 938
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget-object v0, v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCG:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 940
    :cond_0
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iput-object p2, v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCG:Landroid/view/View;

    .line 941
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget-object v0, v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCG:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 942
    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iput p3, v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    .line 943
    iget-object p3, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-static {p3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->b(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Z

    move-result p3

    if-nez p3, :cond_1

    iget p3, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->mState:I

    if-eqz p3, :cond_1

    .line 947
    iput-boolean v1, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCO:Z

    return-void

    .line 950
    :cond_1
    iget-object p3, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-static {p3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->c(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;

    move-result-object p3

    if-eqz p3, :cond_2

    .line 951
    iget-object p3, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    invoke-static {p3}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->c(Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;)Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;

    move-result-object p3

    iget-object v0, p0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$b;->dCN:Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;

    iget v0, v0, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager;->dCF:I

    invoke-interface {p3, p1, p2, v0}, Lgithub/hellocsl/layoutmanager/gallery/GalleryLayoutManager$d;->onItemSelected(Landroid/support/v7/widget/RecyclerView;Landroid/view/View;I)V

    :cond_2
    return-void
.end method
