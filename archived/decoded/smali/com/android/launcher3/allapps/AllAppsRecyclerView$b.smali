.class Lcom/android/launcher3/allapps/AllAppsRecyclerView$b;
.super Landroid/support/v7/widget/RecyclerView$OnScrollListener;
.source "AllAppsRecyclerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/allapps/AllAppsRecyclerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field final synthetic Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;


# direct methods
.method private constructor <init>(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)V
    .locals 0

    .line 523
    iput-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$b;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/launcher3/allapps/AllAppsRecyclerView;Lcom/android/launcher3/allapps/AllAppsRecyclerView$1;)V
    .locals 0

    .line 523
    invoke-direct {p0, p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$b;-><init>(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroid/support/v7/widget/RecyclerView;II)V
    .locals 2

    .line 527
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$b;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-static {p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->b(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView$a;->lQ()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    const/4 p1, 0x1

    const/4 p2, 0x0

    const/4 v0, -0x1

    if-gez p3, :cond_1

    .line 534
    iget-object v1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$b;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {v1, v0}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->canScrollVertically(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 535
    iget-object p3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$b;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-static {p3}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->c(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)Ldef/gr;

    move-result-object p3

    invoke-virtual {p3, p2, p1}, Ldef/gr;->h(FI)V

    goto :goto_0

    :cond_1
    if-lez p3, :cond_2

    .line 536
    iget-object p3, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$b;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-virtual {p3, p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->canScrollVertically(I)Z

    move-result p1

    if-nez p1, :cond_2

    .line 537
    iget-object p1, p0, Lcom/android/launcher3/allapps/AllAppsRecyclerView$b;->Pl:Lcom/android/launcher3/allapps/AllAppsRecyclerView;

    invoke-static {p1}, Lcom/android/launcher3/allapps/AllAppsRecyclerView;->c(Lcom/android/launcher3/allapps/AllAppsRecyclerView;)Ldef/gr;

    move-result-object p1

    invoke-virtual {p1, p2, v0}, Ldef/gr;->h(FI)V

    :cond_2
    :goto_0
    return-void
.end method
