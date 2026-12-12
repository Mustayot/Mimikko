.class Lcom/mimikko/servant/function/choose/ServantChooseActivity$b;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "ServantChooseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/function/choose/ServantChooseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field cqo:I

.field final synthetic dgb:Lcom/mimikko/servant/function/choose/ServantChooseActivity;


# direct methods
.method public constructor <init>(Lcom/mimikko/servant/function/choose/ServantChooseActivity;I)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity$b;->dgb:Lcom/mimikko/servant/function/choose/ServantChooseActivity;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 194
    iput p2, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity$b;->cqo:I

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 0

    .line 201
    invoke-virtual {p3, p2}, Landroid/support/v7/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p2

    if-eqz p2, :cond_0

    .line 202
    iget p2, p0, Lcom/mimikko/servant/function/choose/ServantChooseActivity$b;->cqo:I

    iput p2, p1, Landroid/graphics/Rect;->top:I

    :cond_0
    return-void
.end method
