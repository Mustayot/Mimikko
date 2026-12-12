.class public Lcom/aleaf/eleastictyview/b;
.super Lcom/aleaf/eleastictyview/e;
.source "ElasticityRecyclerViewHelper.java"


# instance fields
.field private lG:Landroid/support/v7/widget/RecyclerView;


# direct methods
.method public constructor <init>(Landroid/support/v7/widget/RecyclerView;)V
    .locals 0
    .param p1    # Landroid/support/v7/widget/RecyclerView;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 17
    invoke-direct {p0, p1}, Lcom/aleaf/eleastictyview/e;-><init>(Landroid/view/View;)V

    .line 18
    iput-object p1, p0, Lcom/aleaf/eleastictyview/b;->lG:Landroid/support/v7/widget/RecyclerView;

    return-void
.end method


# virtual methods
.method public a(Landroid/util/AttributeSet;I)V
    .locals 2

    .line 23
    iget-object v0, p0, Lcom/aleaf/eleastictyview/b;->lG:Landroid/support/v7/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setOverScrollMode(I)V

    .line 24
    iget-object v0, p0, Lcom/aleaf/eleastictyview/b;->lG:Landroid/support/v7/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setWillNotDraw(Z)V

    .line 25
    invoke-super {p0, p1, p2}, Lcom/aleaf/eleastictyview/e;->a(Landroid/util/AttributeSet;I)V

    return-void
.end method
