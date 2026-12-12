.class final Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;
.super Landroid/os/AsyncTask;
.source "NewBackupActivity.kt"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "StaticFieldLeak"
    }
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;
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
        "Ljava/lang/Boolean;",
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
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0008\n\u0002\u0010\u0011\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0008\u0083\u0004\u0018\u00002\u0014\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001B\r\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J%\u0010\u0015\u001a\u00020\u00032\u0016\u0010\u0016\u001a\u000c\u0012\u0008\u0008\u0001\u0012\u0004\u0018\u00010\u00020\u0017\"\u0004\u0018\u00010\u0002H\u0014\u00a2\u0006\u0002\u0010\u0018J\u0010\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u0003H\u0014J\u0008\u0010\u001c\u001a\u00020\u001aH\u0014R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\u00a8\u0006\u001d"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$CreateBackupTask;",
        "Landroid/os/AsyncTask;",
        "Ljava/lang/Void;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;Landroid/content/Context;)V",
        "backupNameStr",
        "",
        "getBackupNameStr",
        "()Ljava/lang/String;",
        "setBackupNameStr",
        "(Ljava/lang/String;)V",
        "contents",
        "",
        "getContents",
        "()I",
        "setContents",
        "(I)V",
        "getContext",
        "()Landroid/content/Context;",
        "doInBackground",
        "params",
        "",
        "([Ljava/lang/Void;)Ljava/lang/Boolean;",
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

.field private cbQ:Ljava/lang/String;
    .annotation build Ldef/cka;
    .end annotation
.end field

.field private final context:Landroid/content/Context;
    .annotation build Ldef/cka;
    .end annotation
.end field

.field final synthetic this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;Landroid/content/Context;)V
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

    .line 191
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->context:Landroid/content/Context;

    const-string p1, ""

    .line 193
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbQ:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final aeL()I
    .locals 1

    .line 192
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbP:I

    return v0
.end method

.method public final aeM()Ljava/lang/String;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 193
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbQ:Ljava/lang/String;

    return-object v0
.end method

.method protected varargs b([Ljava/lang/Void;)Ljava/lang/Boolean;
    .locals 3
    .param p1    # [Ljava/lang/Void;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation build Ldef/cka;
    .end annotation

    const-string v0, "params"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 220
    new-instance p1, Ldef/axn;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->j(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ldef/axn;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    .line 221
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbQ:Ljava/lang/String;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->j(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;)Landroid/net/Uri;

    move-result-object v1

    iget v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbP:I

    invoke-virtual {p1, v0, v1, v2}, Ldef/axn;->b(Ljava/lang/String;Landroid/net/Uri;I)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "MimikkoBackupManager(con\u2026Str, backupUri, contents)"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method protected de(Z)V
    .locals 3

    .line 225
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    const/4 v0, -0x1

    if-eqz p1, :cond_0

    .line 228
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-static {v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->j(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->setResult(ILandroid/content/Intent;)V

    .line 229
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->finish()V

    goto :goto_0

    .line 231
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;Z)V

    .line 232
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->content:I

    invoke-virtual {p1, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$m;->backup_failed:I

    invoke-static {p1, v1, v0}, Landroid/support/design/widget/Snackbar;->make(Landroid/view/View;II)Landroid/support/design/widget/Snackbar;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/design/widget/Snackbar;->show()V

    :goto_0
    return-void
.end method

.method public synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 191
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->b([Ljava/lang/Void;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public final fF(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbQ:Ljava/lang/String;

    return-void
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 191
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->context:Landroid/content/Context;

    return-object v0
.end method

.method public final kt(I)V
    .locals 0

    .line 192
    iput p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbP:I

    return-void
.end method

.method public synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 191
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->de(Z)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 4

    .line 195
    invoke-super {p0}, Landroid/os/AsyncTask;->onPreExecute()V

    .line 197
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;)Landroid/view/View;

    move-result-object v0

    const-string v1, "config"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 198
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->b(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;)Landroid/support/design/widget/FloatingActionButton;

    move-result-object v0

    const-string v2, "startButton"

    invoke-static {v0, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/support/design/widget/FloatingActionButton;->setVisibility(I)V

    .line 200
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->c(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;)Landroid/view/View;

    move-result-object v0

    const-string v2, "progress"

    invoke-static {v0, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 202
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->a(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;Z)V

    .line 204
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->e(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    const-string v3, "backupHomeScreen"

    invoke-static {v0, v3}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 205
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbP:I

    or-int/2addr v0, v2

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbP:I

    .line 207
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->f(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    const-string v2, "backupSettings"

    invoke-static {v0, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 208
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbP:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbP:I

    .line 210
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->g(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    const-string v2, "backupWallpaper"

    invoke-static {v0, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 211
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbP:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbP:I

    .line 213
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->h(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    const-string v2, "backupNotes"

    invoke-static {v0, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 214
    iget v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbP:I

    or-int/2addr v0, v1

    iput v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbP:I

    .line 216
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->this$0:Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;->i(Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "backupName"

    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/ui/activity/NewBackupActivity$b;->cbQ:Ljava/lang/String;

    return-void
.end method
