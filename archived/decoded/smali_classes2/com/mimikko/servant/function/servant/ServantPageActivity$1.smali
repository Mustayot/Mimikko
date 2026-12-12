.class Lcom/mimikko/servant/function/servant/ServantPageActivity$1;
.super Ljava/lang/Object;
.source "ServantPageActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/function/servant/ServantPageActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dhK:Lcom/mimikko/servant/function/servant/ServantPageActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/servant/ServantPageActivity;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/mimikko/servant/function/servant/ServantPageActivity$1;->dhK:Lcom/mimikko/servant/function/servant/ServantPageActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "ServantPageActivity"

    const-string v1, "mStartRunnable"

    .line 127
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    iget-object v0, p0, Lcom/mimikko/servant/function/servant/ServantPageActivity$1;->dhK:Lcom/mimikko/servant/function/servant/ServantPageActivity;

    invoke-static {v0}, Lcom/mimikko/servant/function/servant/ServantPageActivity;->a(Lcom/mimikko/servant/function/servant/ServantPageActivity;)Ldef/bkz;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bkz;->onResume()V

    return-void
.end method
