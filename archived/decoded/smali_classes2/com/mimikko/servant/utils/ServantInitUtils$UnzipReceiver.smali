.class public Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;
.super Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;
.source "ServantInitUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/utils/ServantInitUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "UnzipReceiver"
.end annotation


# instance fields
.field final synthetic dkp:Lcom/mimikko/servant/utils/ServantInitUtils;


# direct methods
.method public constructor <init>(Lcom/mimikko/servant/utils/ServantInitUtils;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 3

    .line 97
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayC()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->UNZIP:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-static {v0}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/servant/utils/ServantInitUtils;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 102
    :cond_0
    :try_start_0
    sget-object v0, Lcom/mimikko/servant/utils/ServantInitUtils$1;->dfZ:[I

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 123
    :pswitch_0
    iget-object p1, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-static {p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/servant/utils/ServantInitUtils;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    move-result-object p1

    invoke-static {p2}, Lcom/mimikko/servant/service/filesystem/task/a;->i(Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)I

    move-result p2

    invoke-interface {p1, p2}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;->onProgress(I)V

    goto :goto_0

    .line 120
    :pswitch_1
    iget-object p1, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-static {p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/servant/utils/ServantInitUtils;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    move-result-object p1

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;->onPrepareComplete()V

    goto :goto_0

    .line 117
    :pswitch_2
    iget-object p1, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-static {p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/servant/utils/ServantInitUtils;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    move-result-object p1

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;->onPrepareBegin()V

    goto :goto_0

    .line 113
    :pswitch_3
    iget-object p2, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-static {p2}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/servant/utils/ServantInitUtils;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    move-result-object p2

    invoke-interface {p2}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;->onCancel()V

    .line 114
    iget-object p2, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-static {p2, p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/servant/utils/ServantInitUtils;Landroid/content/Context;)V

    goto :goto_0

    .line 109
    :pswitch_4
    iget-object p2, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-static {p2}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/servant/utils/ServantInitUtils;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    move-result-object p2

    invoke-interface {p2}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;->onError()V

    .line 110
    iget-object p2, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-static {p2, p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/servant/utils/ServantInitUtils;Landroid/content/Context;)V

    goto :goto_0

    .line 105
    :pswitch_5
    iget-object v0, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getTag()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-static {v2}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/servant/utils/ServantInitUtils;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    move-result-object v2

    invoke-virtual {v0, p2, v1, v2}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Ljava/lang/String;ZLcom/mimikko/mimikkoui/servant_service/IInitCallBack;)V

    .line 106
    iget-object p2, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-static {p2, p1}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/servant/utils/ServantInitUtils;Landroid/content/Context;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 129
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    return-void

    :cond_1
    :goto_1
    const-string p1, "UnzipReceiver"

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onReceive: info = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", initCallBack = "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/mimikko/servant/utils/ServantInitUtils$UnzipReceiver;->dkp:Lcom/mimikko/servant/utils/ServantInitUtils;

    invoke-static {p2}, Lcom/mimikko/servant/utils/ServantInitUtils;->a(Lcom/mimikko/servant/utils/ServantInitUtils;)Lcom/mimikko/mimikkoui/servant_service/IInitCallBack;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
