.class Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$1;
.super Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;
.source "BaseRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->onAttachedToRecyclerView(Landroid/support/v7/widget/RecyclerView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cVY:Landroid/support/v7/widget/GridLayoutManager;

.field final synthetic cVZ:Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;

.field final synthetic cWa:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;Landroid/support/v7/widget/GridLayoutManager;Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$1;->cWa:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$1;->cVY:Landroid/support/v7/widget/GridLayoutManager;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$1;->cVZ:Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;

    invoke-direct {p0}, Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;-><init>()V

    return-void
.end method


# virtual methods
.method public getSpanSize(I)I
    .locals 2

    .line 249
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$1;->cWa:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->getItemViewType(I)I

    move-result v0

    const/4 v1, -0x4

    if-eq v0, v1, :cond_1

    const/4 v1, -0x2

    if-eq v0, v1, :cond_1

    const/4 v1, -0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 255
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$1;->cVZ:Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;->getSpanSize(I)I

    move-result p1

    return p1

    .line 253
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$1;->cVY:Landroid/support/v7/widget/GridLayoutManager;

    invoke-virtual {p1}, Landroid/support/v7/widget/GridLayoutManager;->getSpanCount()I

    move-result p1

    return p1
.end method
