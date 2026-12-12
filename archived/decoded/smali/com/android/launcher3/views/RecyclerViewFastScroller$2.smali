.class Lcom/android/launcher3/views/RecyclerViewFastScroller$2;
.super Landroid/support/v7/widget/RecyclerView$OnScrollListener;
.source "RecyclerViewFastScroller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/views/RecyclerViewFastScroller;->setRecyclerView(Lcom/android/launcher3/BaseRecyclerView;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic aoB:Lcom/android/launcher3/views/RecyclerViewFastScroller;


# direct methods
.method constructor <init>(Lcom/android/launcher3/views/RecyclerViewFastScroller;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller$2;->aoB:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroid/support/v7/widget/RecyclerView;II)V
    .locals 0

    .line 154
    iget-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller$2;->aoB:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    invoke-static {p1, p3}, Lcom/android/launcher3/views/RecyclerViewFastScroller;->b(Lcom/android/launcher3/views/RecyclerViewFastScroller;I)I

    .line 160
    iget-object p1, p0, Lcom/android/launcher3/views/RecyclerViewFastScroller$2;->aoB:Lcom/android/launcher3/views/RecyclerViewFastScroller;

    iget-object p1, p1, Lcom/android/launcher3/views/RecyclerViewFastScroller;->aoA:Lcom/android/launcher3/BaseRecyclerView;

    invoke-virtual {p1, p3}, Lcom/android/launcher3/BaseRecyclerView;->M(I)V

    return-void
.end method
