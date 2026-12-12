.class Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager$1;
.super Landroid/support/v4/view/PagerAdapter;
.source "AnimationViewpager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cxd:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager$1;->cxd:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    invoke-direct {p0}, Landroid/support/v4/view/PagerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 65
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager$1;->cxd:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    invoke-static {p3}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager$1;->cxd:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 1
    .param p1    # Landroid/view/ViewGroup;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager$1;->cxd:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    .line 59
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object p2
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
