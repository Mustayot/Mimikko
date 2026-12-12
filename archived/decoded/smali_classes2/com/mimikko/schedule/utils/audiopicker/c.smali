.class Lcom/mimikko/schedule/utils/audiopicker/c;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "AudioPickerDecoration.java"


# instance fields
.field private cqo:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 16
    iput p1, p0, Lcom/mimikko/schedule/utils/audiopicker/c;->cqo:I

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 0

    .line 21
    iget p2, p0, Lcom/mimikko/schedule/utils/audiopicker/c;->cqo:I

    const/4 p3, 0x0

    invoke-virtual {p1, p3, p3, p3, p2}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method
