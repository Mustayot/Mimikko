.class Lcom/mimikko/servant/utils/d$1;
.super Landroid/os/Handler;
.source "ServantDebugManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/utils/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dkk:Lcom/mimikko/servant/utils/d;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/utils/d;Landroid/os/Looper;)V
    .locals 0

    .line 401
    iput-object p1, p0, Lcom/mimikko/servant/utils/d$1;->dkk:Lcom/mimikko/servant/utils/d;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 0

    .line 404
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 405
    iget-object p1, p0, Lcom/mimikko/servant/utils/d$1;->dkk:Lcom/mimikko/servant/utils/d;

    invoke-static {p1}, Lcom/mimikko/servant/utils/d;->a(Lcom/mimikko/servant/utils/d;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 408
    :cond_0
    iget-object p1, p0, Lcom/mimikko/servant/utils/d$1;->dkk:Lcom/mimikko/servant/utils/d;

    invoke-static {p1}, Lcom/mimikko/servant/utils/d;->b(Lcom/mimikko/servant/utils/d;)V

    return-void
.end method
