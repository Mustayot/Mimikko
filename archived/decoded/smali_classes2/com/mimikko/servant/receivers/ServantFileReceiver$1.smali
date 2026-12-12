.class Lcom/mimikko/servant/receivers/ServantFileReceiver$1;
.super Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;
.source "ServantFileReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/servant/receivers/ServantFileReceiver;->al(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dgE:Ljava/lang/String;

.field final synthetic diA:Lcom/mimikko/servant/receivers/ServantFileReceiver;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/receivers/ServantFileReceiver;Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->diA:Lcom/mimikko/servant/receivers/ServantFileReceiver;

    iput-object p2, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->dgE:Ljava/lang/String;

    iput-object p3, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 3

    .line 192
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->dgE:Ljava/lang/String;

    const v2, 0x30025

    invoke-virtual {v0, v2, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public onComplete()V
    .locals 5

    .line 176
    invoke-static {}, Lcom/mimikko/servant/utils/f;->ayX()Lcom/mimikko/servant/utils/f;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->dgE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/servant/utils/f;->jU(Ljava/lang/String;)V

    .line 177
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->dgE:Ljava/lang/String;

    const v2, 0x30024

    invoke-virtual {v0, v2, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 178
    iget-object v0, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->dgE:Ljava/lang/String;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->hR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 179
    iget-object v1, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->val$context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/servant/b$n;->servant_data_download_complete:I

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 181
    iget-object v1, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->val$context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/servant/b$n;->servant_data_download_complete_go:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 182
    iget-object v2, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->diA:Lcom/mimikko/servant/receivers/ServantFileReceiver;

    iget-object v3, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->val$context:Landroid/content/Context;

    const-class v4, Lcom/mimikko/servant/function/choose/ServantChooseActivity;

    invoke-static {v2, v3, v0, v1, v4}, Lcom/mimikko/servant/receivers/ServantFileReceiver;->a(Lcom/mimikko/servant/receivers/ServantFileReceiver;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method public onError()V
    .locals 3

    .line 187
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/servant/receivers/ServantFileReceiver$1;->dgE:Ljava/lang/String;

    const v2, 0x30026

    invoke-virtual {v0, v2, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public onPrepareBegin()V
    .locals 0

    return-void
.end method

.method public onPrepareComplete()V
    .locals 0

    return-void
.end method

.method public onProgress(I)V
    .locals 0

    return-void
.end method
