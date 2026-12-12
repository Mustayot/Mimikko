.class Lcom/mimikko/live2d/view/Live2dView$2;
.super Ljava/lang/Object;
.source "Live2dView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/live2d/view/Live2dView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bQQ:Lcom/mimikko/live2d/view/Live2dView;


# direct methods
.method constructor <init>(Lcom/mimikko/live2d/view/Live2dView;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView$2;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 189
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    const-string v0, "Live2dView"

    const-string v1, "stop accelHelper"

    .line 190
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView$2;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    invoke-static {v0}, Lcom/mimikko/live2d/view/Live2dView;->b(Lcom/mimikko/live2d/view/Live2dView;)Lcom/mimikko/live2d/view/b;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/view/b;->cJ(Z)V

    .line 193
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView$2;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/mimikko/live2d/view/Live2dView;->setVisibility(I)V

    .line 194
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView$2;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    invoke-static {v0}, Lcom/mimikko/live2d/view/Live2dView;->a(Lcom/mimikko/live2d/view/Live2dView;)Ldef/auf;

    move-result-object v0

    invoke-virtual {v0}, Ldef/auf;->stop()V

    return-void
.end method
