.class public Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatRecyclerView;
.super Landroid/support/v7/widget/RecyclerView;
.source "SkinCompatRecyclerView.java"

# interfaces
.implements Lskin/support/widget/g;


# instance fields
.field private cnK:Lskin/support/widget/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 20
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroid/support/v7/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 29
    new-instance p1, Lskin/support/widget/a;

    invoke-direct {p1, p0}, Lskin/support/widget/a;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatRecyclerView;->cnK:Lskin/support/widget/a;

    .line 30
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatRecyclerView;->cnK:Lskin/support/widget/a;

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lskin/support/widget/a;->loadFromAttributes(Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public aeq()V
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatRecyclerView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatRecyclerView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0}, Lskin/support/widget/a;->aeq()V

    :cond_0
    return-void
.end method

.method public setBackgroundResource(I)V
    .locals 1

    .line 35
    invoke-super {p0, p1}, Landroid/support/v7/widget/RecyclerView;->setBackgroundResource(I)V

    .line 36
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatRecyclerView;->cnK:Lskin/support/widget/a;

    if-eqz v0, :cond_0

    .line 37
    iget-object v0, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/skin/widget/SkinCompatRecyclerView;->cnK:Lskin/support/widget/a;

    invoke-virtual {v0, p1}, Lskin/support/widget/a;->onSetBackgroundResource(I)V

    :cond_0
    return-void
.end method
