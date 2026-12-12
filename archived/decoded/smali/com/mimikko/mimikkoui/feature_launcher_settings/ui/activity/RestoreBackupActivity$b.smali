.class final Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;
.super Landroid/os/AsyncTask;
.source "RestoreBackupActivity.kt"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "StaticFieldLeak"
    }
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0011\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u0083\u0004\u0018\u00002\u0014\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001B\r\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J%\u0010\u000e\u001a\u00020\u00032\u0016\u0010\u000f\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010\u00020\u0010\"\u0004\u0018\u00010\u0002H\u0014\u00a2\u0006\u0002\u0010\u0011J\u0010\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0003H\u0014J\u0008\u0010\u0015\u001a\u00020\u0013H\u0014R\u001a\u0010\u0007\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0016"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$RestoreBackupTask;",
        "Landroid/os/AsyncTask;",
        "Ljava/lang/Void;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;Landroid/content/Context;)V",
        "contents",
        "getContents",
        "()I",
        "setContents",
        "(I)V",
        "getContext",
        "()Landroid/content/Context;",
        "doInBackground",
        "params",
        "",
        "([Ljava/lang/Void;)Ljava/lang/Integer;",
        "onPostExecute",
        "",
        "result",
        "onPreExecute",
        "launcher_settings_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private cbP:I

.field private final context:Landroid/content/Context;
    .annotation build Ldef/cka;
    .end annotation
.end field

.field final synthetic this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;Landroid/content/Context;)V
    .locals 1
    .param p2    # Landroid/content/Context;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 202
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final aeL()I
    .locals 1

    .line 203
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    return v0
.end method

.method protected varargs c([Ljava/lang/Void;)Ljava/lang/Integer;
    .locals 1
    .param p1    # [Ljava/lang/Void;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "params"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 229
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->j(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)Ldef/axn;

    move-result-object p1

    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    invoke-virtual {p1, v0}, Ldef/axn;->kL(I)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "backup.restore(contents)"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 202
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->c([Ljava/lang/Void;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 202
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->context:Landroid/content/Context;

    return-object v0
.end method

.method public final kt(I)V
    .locals 0

    .line 203
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    return-void
.end method

.method protected ku(I)V
    .locals 3

    .line 233
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    const/4 v0, -0x1

    if-le p1, v0, :cond_0

    .line 236
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->d(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "progressText"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->backup_restarting:I

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 237
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b$a;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b$a;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;)V

    check-cast v0, Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 246
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;Z)V

    .line 248
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_close:I

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->restore_failed:I

    invoke-static {p1, v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;II)V

    :goto_0
    return-void
.end method

.method public synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 202
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->ku(I)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .line 205
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 207
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)Landroid/view/View;

    move-result-object v0

    const-string v1, "config"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 208
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)Landroid/support/design/widget/FloatingActionButton;

    move-result-object v0

    const-string v2, "startButton"

    invoke-static {v0, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/support/design/widget/FloatingActionButton;->setVisibility(I)V

    .line 210
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->c(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)Landroid/view/View;

    move-result-object v0

    const-string v2, "progress"

    invoke-static {v0, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->d(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v3, "progressText"

    invoke-static {v0, v3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 213
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;Z)V

    .line 214
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->f(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    const-string v3, "restoreHomeScreen"

    invoke-static {v0, v3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 215
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    or-int/2addr v0, v2

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    .line 217
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->g(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    const-string v2, "restoreSettings"

    invoke-static {v0, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 218
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    .line 220
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->h(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    const-string v2, "restoreWallpaper"

    invoke-static {v0, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 221
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    .line 223
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;->i(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    const-string v2, "restoreNotes"

    invoke-static {v0, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 224
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    or-int/2addr v0, v1

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/RestoreBackupActivity$b;->cbP:I

    :cond_3
    return-void
.end method
