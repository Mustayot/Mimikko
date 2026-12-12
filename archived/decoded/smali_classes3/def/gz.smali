.class public Ldef/gz;
.super Landroid/support/v7/widget/RecyclerView$ItemDecoration;
.source "FocusedItemDecorator.java"


# instance fields
.field private acd:Ldef/gy;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$ItemDecoration;-><init>()V

    .line 35
    new-instance v0, Ldef/gz$1;

    invoke-direct {v0, p0, p1}, Ldef/gz$1;-><init>(Ldef/gz;Landroid/view/View;)V

    iput-object v0, p0, Ldef/gz;->acd:Ldef/gy;

    return-void
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;Landroid/support/v7/widget/RecyclerView;Landroid/support/v7/widget/RecyclerView$State;)V
    .locals 0

    .line 50
    iget-object p2, p0, Ldef/gz;->acd:Ldef/gy;

    invoke-virtual {p2, p1}, Ldef/gy;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public qY()Landroid/view/View$OnFocusChangeListener;
    .locals 1

    .line 45
    iget-object v0, p0, Ldef/gz;->acd:Ldef/gy;

    return-object v0
.end method
