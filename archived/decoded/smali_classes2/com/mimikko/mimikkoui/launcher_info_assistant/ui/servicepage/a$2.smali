.class Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "ServiceCardAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->anB()Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cwD:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

.field final synthetic cwE:I

.field final synthetic cwF:I


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;II)V
    .locals 0

    .line 199
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwD:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    iput p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwE:I

    iput p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwF:I

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 2

    .line 203
    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;->getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V

    .line 204
    invoke-virtual {p3, p2}, Landroid/support/v7/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I

    move-result p3

    .line 205
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 206
    instance-of p4, p2, Landroid/support/v7/widget/GridLayoutManager$LayoutParams;

    if-eqz p4, :cond_4

    .line 207
    check-cast p2, Landroid/support/v7/widget/GridLayoutManager$LayoutParams;

    if-eqz p3, :cond_0

    .line 208
    iget-object p4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwD:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-static {p4}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->b(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;)I

    move-result p4

    goto :goto_0

    :cond_0
    const/4 p4, 0x0

    :goto_0
    iput p4, p1, Landroid/graphics/Rect;->top:I

    .line 209
    invoke-virtual {p2}, Landroid/support/v7/widget/GridLayoutManager$LayoutParams;->getSpanSize()I

    move-result p4

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwE:I

    const/4 v1, 0x1

    if-ge p4, v0, :cond_3

    iget p4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwE:I

    if-le p4, v1, :cond_3

    .line 210
    invoke-virtual {p2}, Landroid/support/v7/widget/GridLayoutManager$LayoutParams;->getSpanIndex()I

    move-result p2

    iget p4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwE:I

    rem-int/2addr p2, p4

    .line 211
    iget-object p4, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwD:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-static {p4}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->c(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;)I

    move-result p4

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwE:I

    sub-int/2addr v0, v1

    mul-int p4, p4, v0

    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwE:I

    div-int/2addr p4, v0

    if-nez p2, :cond_1

    .line 213
    iput p4, p1, Landroid/graphics/Rect;->right:I

    goto :goto_1

    .line 214
    :cond_1
    iget v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwE:I

    sub-int/2addr v0, v1

    if-ne p2, v0, :cond_2

    .line 215
    iput p4, p1, Landroid/graphics/Rect;->left:I

    goto :goto_1

    .line 217
    :cond_2
    iput p4, p1, Landroid/graphics/Rect;->left:I

    .line 218
    iput p4, p1, Landroid/graphics/Rect;->right:I

    .line 221
    :cond_3
    :goto_1
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwD:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->getItemCount()I

    move-result p2

    sub-int/2addr p2, v1

    if-ne p3, p2, :cond_4

    const-string p2, "ServiceCardAdapter"

    .line 222
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getItemDecoration index="

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", bottom="

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwF:I

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    iget p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$2;->cwF:I

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    :cond_4
    return-void
.end method
