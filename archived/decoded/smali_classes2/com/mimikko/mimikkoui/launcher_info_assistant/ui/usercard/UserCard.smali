.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCard;
.super Landroid/widget/FrameLayout;
.source "UserCard.java"


# instance fields
.field private cxv:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCard;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCard;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 26
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCard;->b(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method protected b(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 43
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 44
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCard;->cxv:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->ajF()V

    .line 45
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCard;->cxv:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->ed(Z)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 50
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 51
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCard;->cxv:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->anT()V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 36
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 37
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCard;->cxv:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    .line 38
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCard;->cxv:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter;->init()V

    return-void
.end method
