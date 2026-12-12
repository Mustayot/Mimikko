.class Lcom/mimikko/servant/function/myservant/b$8;
.super Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;
.source "MyServantPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/function/myservant/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dhE:Lcom/mimikko/servant/function/myservant/b;


# direct methods
.method constructor <init>(Lcom/mimikko/servant/function/myservant/b;)V
    .locals 0

    .line 894
    iput-object p1, p0, Lcom/mimikko/servant/function/myservant/b$8;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;-><init>()V

    return-void
.end method

.method private a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 4

    const-string p1, "MyServantPresenter"

    .line 905
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " onAction action : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 906
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getHandler()Ljava/lang/String;

    move-result-object p1

    const-string v0, "language"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 909
    :cond_0
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getLevel()I

    move-result p1

    .line 910
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 911
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getServantId()Ljava/lang/String;

    move-result-object v1

    .line 912
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getNickName()Ljava/lang/String;

    move-result-object p3

    .line 914
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 915
    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b$8;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {v0}, Lcom/mimikko/common/config/enums/Language;->from(Ljava/lang/String;)Lcom/mimikko/common/config/enums/Language;

    move-result-object v0

    invoke-static {v2, v1, p1, v0}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;Ljava/lang/String;ILcom/mimikko/common/config/enums/Language;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object p1

    goto :goto_0

    .line 917
    :cond_1
    iget-object p1, p0, Lcom/mimikko/servant/function/myservant/b$8;->dhE:Lcom/mimikko/servant/function/myservant/b;

    iget-object v2, p0, Lcom/mimikko/servant/function/myservant/b$8;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {v2, p3, v0}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, v1, p3, v0}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/mimikko/servant/beans/VoicePackageInfo;

    move-result-object p1

    :goto_0
    if-nez p1, :cond_2

    return-void

    .line 922
    :cond_2
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayC()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->DOWNLOAD:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    .line 924
    :goto_1
    sget-object v1, Lcom/mimikko/servant/function/myservant/b$9;->dfZ:[I

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result p2

    aget p2, v1, p2

    packed-switch p2, :pswitch_data_0

    goto :goto_5

    .line 937
    :pswitch_0
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 938
    iget-object p2, p0, Lcom/mimikko/servant/function/myservant/b$8;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p2, p1}, Lcom/mimikko/servant/function/myservant/b;->b(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    goto :goto_2

    .line 940
    :cond_4
    iget-object p2, p0, Lcom/mimikko/servant/function/myservant/b$8;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p2, p1}, Lcom/mimikko/servant/function/myservant/b;->c(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    :goto_2
    const/4 v2, 0x1

    goto :goto_5

    :pswitch_1
    if-eqz v0, :cond_5

    const/4 p2, 0x5

    goto :goto_3

    :cond_5
    const/4 p2, 0x6

    .line 933
    :goto_3
    invoke-virtual {p1, p2}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    move-result v2

    goto :goto_5

    :pswitch_2
    if-eqz v0, :cond_6

    const/4 p2, 0x7

    goto :goto_4

    :cond_6
    const/16 p2, 0x8

    .line 928
    :goto_4
    invoke-virtual {p1, p2}, Lcom/mimikko/servant/beans/VoicePackageInfo;->setStatus(I)Z

    move-result v2

    :goto_5
    if-eqz v2, :cond_7

    .line 946
    iget-object p2, p0, Lcom/mimikko/servant/function/myservant/b$8;->dhE:Lcom/mimikko/servant/function/myservant/b;

    invoke-static {p2, p1}, Lcom/mimikko/servant/function/myservant/b;->a(Lcom/mimikko/servant/function/myservant/b;Lcom/mimikko/servant/beans/VoicePackageInfo;)V

    :cond_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 898
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getTag()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 899
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayG()Landroid/os/Parcelable;

    move-result-object v0

    instance-of v0, v0, Lcom/mimikko/servant/beans/ServantFileAction;

    if-eqz v0, :cond_0

    .line 900
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayG()Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/beans/ServantFileAction;

    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/servant/function/myservant/b$8;->a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V

    :cond_0
    return-void
.end method
