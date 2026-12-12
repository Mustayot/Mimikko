.class public Lcom/aleaf/eleastictyview/c;
.super Lcom/aleaf/eleastictyview/e;
.source "ElasticityScrollViewHelper.java"


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 14
    invoke-direct {p0, p1}, Lcom/aleaf/eleastictyview/e;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/util/AttributeSet;I)V
    .locals 2

    .line 19
    iget-object v0, p0, Lcom/aleaf/eleastictyview/c;->mView:Landroid/view/View;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/View;->setOverScrollMode(I)V

    .line 20
    iget-object v0, p0, Lcom/aleaf/eleastictyview/c;->mView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setWillNotDraw(Z)V

    .line 21
    invoke-super {p0, p1, p2}, Lcom/aleaf/eleastictyview/e;->a(Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 22
    invoke-virtual {p0, p1}, Lcom/aleaf/eleastictyview/c;->setOrientation(I)V

    return-void
.end method
