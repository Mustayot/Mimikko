.class Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;
.super Landroid/support/v7/widget/RecyclerView$OnScrollListener;
.source "BaseRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cWa:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;->cWa:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroid/support/v7/widget/RecyclerView;I)V
    .locals 0

    .line 285
    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;->cWa:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->a(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)Landroid/content/Context;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;->cWa:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->b(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Landroid/app/Activity;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;->cWa:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    .line 286
    invoke-static {p1}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->c(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isDestroyed()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    if-nez p2, :cond_1

    .line 291
    :try_start_0
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;->cWa:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->d(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->gx(Landroid/content/Context;)V

    goto :goto_0

    .line 293
    :cond_1
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->auE()Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter$2;->cWa:Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;

    invoke-static {p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->e(Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/b;->gy(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 296
    :catch_0
    invoke-static {}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;->auB()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onScrollStateChanged exception"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method
