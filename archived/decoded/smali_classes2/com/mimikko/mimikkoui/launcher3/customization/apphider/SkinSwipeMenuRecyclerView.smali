.class public Lcom/mimikko/mimikkoui/launcher3/customization/apphider/SkinSwipeMenuRecyclerView;
.super Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;
.source "SkinSwipeMenuRecyclerView.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cnK:Lskin/support/widget/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2, p3}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 21
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/SkinSwipeMenuRecyclerView;->cnK:Lskin/support/widget/a;

    .line 22
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/SkinSwipeMenuRecyclerView;->cnK:Lskin/support/widget/a;

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/SkinSwipeMenuRecyclerView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 36
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/SkinSwipeMenuRecyclerView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    :cond_0
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1

    .line 27
    invoke-super {p0, p1}, Lcom/yanzhenjie/recyclerview/swipe/SwipeMenuRecyclerView;->setBackgroundResource(I)V

    .line 28
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/SkinSwipeMenuRecyclerView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 29
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/SkinSwipeMenuRecyclerView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
    return-void
.end method
