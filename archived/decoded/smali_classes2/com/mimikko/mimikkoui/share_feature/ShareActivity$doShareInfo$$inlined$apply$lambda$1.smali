.class public final Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;
.super Ljava/lang/Object;
.source "ShareActivity.kt"

# interfaces
.implements Lcom/umeng/socialize/UMShareListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->doShareInfo(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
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
        "\u0000-\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0003\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u001c\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016J\u0012\u0010\t\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u000b\u00b8\u0006\u0000"
    }
    aMD = {
        "com/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$2$1",
        "Lcom/umeng/socialize/UMShareListener;",
        "onCancel",
        "",
        "p0",
        "Lcom/umeng/socialize/bean/SHARE_MEDIA;",
        "onError",
        "p1",
        "",
        "onResult",
        "onStart",
        "share_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic $image$inlined:Ldef/caq$h;

.field final synthetic $media$inlined:Lcom/umeng/socialize/bean/SHARE_MEDIA;

.field final synthetic $web$inlined:Ldef/caq$h;

.field final synthetic this$0:Lcom/mimikko/mimikkoui/share_feature/ShareActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/share_feature/ShareActivity;Lcom/umeng/socialize/bean/SHARE_MEDIA;Ldef/caq$h;Ldef/caq$h;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->$media$inlined:Lcom/umeng/socialize/bean/SHARE_MEDIA;

    iput-object p3, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->$image$inlined:Ldef/caq$h;

    iput-object p4, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->$web$inlined:Ldef/caq$h;

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
    .locals 4
    .param p1    # Lcom/umeng/socialize/bean/SHARE_MEDIA;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 173
    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "status"

    const-string v3, "cancel"

    .line 174
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "share_media"

    if-eqz p1, :cond_0

    .line 175
    invoke-virtual {p1}, Lcom/umeng/socialize/bean/SHARE_MEDIA;->name()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x0

    .line 173
    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->setResult(ILandroid/content/Intent;)V

    .line 177
    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->finish()V

    .line 178
    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->setMInShareProgress(Z)V

    return-void
.end method

.method public onError(Lcom/umeng/socialize/bean/SHARE_MEDIA;Ljava/lang/Throwable;)V
    .locals 4
    .param p1    # Lcom/umeng/socialize/bean/SHARE_MEDIA;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Throwable;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    const-string v0, "ShareActivity"

    const-string v1, "doShareInfo"

    .line 182
    invoke-static {v0, v1, p2}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 183
    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "status"

    const-string v3, "error"

    .line 184
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "share_media"

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    .line 185
    invoke-virtual {p1}, Lcom/umeng/socialize/bean/SHARE_MEDIA;->name()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v3

    :goto_0
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "error_msg"

    if-eqz p2, :cond_1

    .line 186
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    :cond_1
    invoke-virtual {v1, p1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x0

    .line 183
    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->setResult(ILandroid/content/Intent;)V

    .line 188
    iget-object p2, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->finish()V

    .line 189
    iget-object p2, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    invoke-virtual {p2, p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->setMInShareProgress(Z)V

    return-void
.end method

.method public onResult(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
    .locals 4
    .param p1    # Lcom/umeng/socialize/bean/SHARE_MEDIA;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "status"

    const-string v3, "result"

    .line 165
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "share_media"

    if-eqz p1, :cond_0

    .line 166
    invoke-virtual {p1}, Lcom/umeng/socialize/bean/SHARE_MEDIA;->name()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 164
    invoke-virtual {v0, p1, v1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->setResult(ILandroid/content/Intent;)V

    .line 168
    iget-object p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->finish()V

    .line 169
    iget-object p1, p0, Lcom/mimikko/mimikkoui/share_feature/ShareActivity$doShareInfo$$inlined$apply$lambda$1;->this$0:Lcom/mimikko/mimikkoui/share_feature/ShareActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/share_feature/ShareActivity;->setMInShareProgress(Z)V

    return-void
.end method

.method public onStart(Lcom/umeng/socialize/bean/SHARE_MEDIA;)V
    .locals 0
    .param p1    # Lcom/umeng/socialize/bean/SHARE_MEDIA;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    return-void
.end method
