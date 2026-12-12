.class Lcom/mimikko/live2d/view/Live2dView$1;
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

    .line 174
    iput-object p1, p0, Lcom/mimikko/live2d/view/Live2dView$1;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 177
    sget-boolean v0, Ldef/aub;->bOU:Z

    if-eqz v0, :cond_0

    const-string v0, "Live2dView"

    const-string v1, "start accelHelper"

    .line 178
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    :cond_0
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView$1;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    invoke-static {v0}, Lcom/mimikko/live2d/view/Live2dView;->a(Lcom/mimikko/live2d/view/Live2dView;)Ldef/auf;

    move-result-object v0

    invoke-virtual {v0}, Ldef/auf;->stop()V

    .line 181
    iget-object v0, p0, Lcom/mimikko/live2d/view/Live2dView$1;->bQQ:Lcom/mimikko/live2d/view/Live2dView;

    invoke-static {v0}, Lcom/mimikko/live2d/view/Live2dView;->a(Lcom/mimikko/live2d/view/Live2dView;)Ldef/auf;

    move-result-object v0

    invoke-virtual {v0}, Ldef/auf;->start()V

    return-void
.end method
