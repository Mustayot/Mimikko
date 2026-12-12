.class Lcom/mimikko/servant/function/appearance/b$a;
.super Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;
.source "AppearanceListPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/servant/function/appearance/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic dfY:Lcom/mimikko/servant/function/appearance/b;


# direct methods
.method private constructor <init>(Lcom/mimikko/servant/function/appearance/b;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcom/mimikko/servant/function/appearance/b$a;->dfY:Lcom/mimikko/servant/function/appearance/b;

    invoke-direct {p0}, Lcom/mimikko/servant/service/filesystem/task/AbstractFileTaskReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/servant/function/appearance/b;Lcom/mimikko/servant/function/appearance/b$1;)V
    .locals 0

    .line 172
    invoke-direct {p0, p1}, Lcom/mimikko/servant/function/appearance/b$a;-><init>(Lcom/mimikko/servant/function/appearance/b;)V

    return-void
.end method

.method private a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V
    .locals 3

    const-string p1, "AppearanceListPresenter"

    .line 183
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

    .line 184
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getHandler()Ljava/lang/String;

    move-result-object p1

    const-string v0, "servant_appearance"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 187
    :cond_0
    invoke-virtual {p3}, Lcom/mimikko/servant/beans/ServantFileAction;->getTag()Ljava/lang/String;

    move-result-object p1

    const-string p3, "#"

    invoke-virtual {p1, p3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    aget-object p1, p1, p3

    .line 188
    iget-object v0, p0, Lcom/mimikko/servant/function/appearance/b$a;->dfY:Lcom/mimikko/servant/function/appearance/b;

    invoke-static {v0, p1}, Lcom/mimikko/servant/function/appearance/b;->a(Lcom/mimikko/servant/function/appearance/b;Ljava/lang/String;)Lcom/mimikko/servant/beans/ServantAppearanceData;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 192
    :cond_1
    sget-object v0, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;->DOWNLOAD:Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayC()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Type;

    move-result-object v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 194
    :goto_0
    sget-object v1, Lcom/mimikko/servant/function/appearance/b$2;->dfZ:[I

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayF()Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo$Status;->ordinal()I

    move-result p2

    aget p2, v1, p2

    packed-switch p2, :pswitch_data_0

    goto :goto_3

    .line 208
    :pswitch_0
    iget-object p2, p0, Lcom/mimikko/servant/function/appearance/b$a;->dfY:Lcom/mimikko/servant/function/appearance/b;

    invoke-static {p2, p1}, Lcom/mimikko/servant/function/appearance/b;->a(Lcom/mimikko/servant/function/appearance/b;Lcom/mimikko/servant/beans/ServantAppearanceData;)Z

    const/4 p3, 0x1

    goto :goto_3

    :pswitch_1
    if-eqz v0, :cond_3

    const/4 p2, 0x7

    goto :goto_1

    :cond_3
    const/16 p2, 0x8

    .line 204
    :goto_1
    invoke-virtual {p1, p2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->setStatus(I)Z

    move-result p3

    goto :goto_3

    :pswitch_2
    if-eqz v0, :cond_4

    const/4 p2, 0x5

    goto :goto_2

    :cond_4
    const/4 p2, 0x6

    .line 199
    :goto_2
    invoke-virtual {p1, p2}, Lcom/mimikko/servant/beans/ServantAppearanceData;->setStatus(I)Z

    move-result p3

    :goto_3
    if-eqz p3, :cond_5

    .line 213
    iget-object p1, p0, Lcom/mimikko/servant/function/appearance/b$a;->dfY:Lcom/mimikko/servant/function/appearance/b;

    invoke-static {p1}, Lcom/mimikko/servant/function/appearance/b;->e(Lcom/mimikko/servant/function/appearance/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/servant/function/appearance/a$b;

    iget-object p2, p0, Lcom/mimikko/servant/function/appearance/b$a;->dfY:Lcom/mimikko/servant/function/appearance/b;

    invoke-static {p2}, Lcom/mimikko/servant/function/appearance/b;->d(Lcom/mimikko/servant/function/appearance/b;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/mimikko/servant/function/appearance/a$b;->bn(Ljava/util/List;)V

    :cond_5
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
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
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "CheckResult"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 176
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->getTag()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/receivers/ServantFileReceiver;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayG()Landroid/os/Parcelable;

    move-result-object v0

    instance-of v0, v0, Lcom/mimikko/servant/beans/ServantFileAction;

    if-eqz v0, :cond_0

    .line 178
    invoke-virtual {p2}, Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;->ayG()Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/beans/ServantFileAction;

    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/servant/function/appearance/b$a;->a(Landroid/content/Context;Lcom/mimikko/servant/service/filesystem/task/FileTaskInfo;Lcom/mimikko/servant/beans/ServantFileAction;)V

    :cond_0
    return-void
.end method
