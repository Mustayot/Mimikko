.class Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;
.super Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;
.source "NewFeaturesActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/servant_service/IInitCallBack$Stub;-><init>()V

    return-void
.end method

.method private synthetic ade()V
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    return-void
.end method

.method private synthetic adf()V
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 88
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->c(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Landroid/widget/Button;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 89
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->d(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 90
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    return-void
.end method

.method private synthetic ke(I)V
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 107
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public static synthetic lambda$64EllCRRBiKJjbKkjFdK7oGdmx8(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->ke(I)V

    return-void
.end method

.method public static synthetic lambda$NankALBQtjGeUxb6WeD7wJiovew(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->adf()V

    return-void
.end method

.method public static synthetic lambda$qMSHjwAtWENIqF5ORQlqIeePA2c(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->ade()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "NewFeaturesActivity"

    const-string v1, "onCancel: Servant init cancel"

    .line 79
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;Z)V

    return-void
.end method

.method public onComplete()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "NewFeaturesActivity"

    const-string v1, "onComplete: Servant init complete"

    .line 65
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;Z)V

    .line 67
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->fB(Landroid/content/Context;)V

    return-void
.end method

.method public onError()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "NewFeaturesActivity"

    const-string v1, "onError: Servant init error"

    .line 73
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;Z)V

    return-void
.end method

.method public onPrepareBegin()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "NewFeaturesActivity"

    const-string v1, "onPrepareBegin: "

    .line 85
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$1$NankALBQtjGeUxb6WeD7wJiovew;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$1$NankALBQtjGeUxb6WeD7wJiovew;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onPrepareComplete()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "NewFeaturesActivity"

    const-string v1, "onPrepareComplete: "

    .line 96
    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$1$qMSHjwAtWENIqF5ORQlqIeePA2c;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$1$qMSHjwAtWENIqF5ORQlqIeePA2c;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProgress(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-string v0, "NewFeaturesActivity"

    .line 104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onProgress: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;->bYo:Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;

    new-instance v1, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$1$64EllCRRBiKJjbKkjFdK7oGdmx8;

    invoke-direct {v1, p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/-$$Lambda$NewFeaturesActivity$1$64EllCRRBiKJjbKkjFdK7oGdmx8;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity$1;I)V

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_init/activity/NewFeaturesActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
