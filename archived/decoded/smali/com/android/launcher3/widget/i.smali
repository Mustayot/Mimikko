.class public Lcom/android/launcher3/widget/i;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "WidgetsRowViewHolder.java"


# instance fields
.field public final apy:Landroid/view/ViewGroup;

.field public final apz:Lcom/android/launcher3/BubbleTextView;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .locals 1

    .line 30
    invoke-direct {p0, p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 32
    sget v0, Lcom/android/launcher3/ba$j;->widgets_cell_list:I

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/android/launcher3/widget/i;->apy:Landroid/view/ViewGroup;

    .line 33
    sget v0, Lcom/android/launcher3/ba$j;->section:I

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/launcher3/BubbleTextView;

    iput-object p1, p0, Lcom/android/launcher3/widget/i;->apz:Lcom/android/launcher3/BubbleTextView;

    return-void
.end method
