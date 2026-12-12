.class Lcom/mimikko/mimikkoui/analytics/bugly/a$3;
.super Ljava/lang/Object;
.source "BuglyUtil.java"

# interfaces
.implements Lcom/tencent/bugly/beta/upgrade/UpgradeStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/analytics/bugly/a;->d(Landroid/content/Context;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/analytics/bugly/a;Landroid/content/Context;)V
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDownloadCompleted(Z)V
    .locals 6

    .line 277
    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->getStrategyTask()Lcom/tencent/bugly/beta/download/DownloadTask;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 278
    invoke-virtual {v0}, Lcom/tencent/bugly/beta/download/DownloadTask;->getSaveFile()Ljava/io/File;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    const-string v3, "BuglyUtil"

    .line 279
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onDownloadCompleted isManual="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", savedFile="

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_1

    .line 280
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    :cond_1
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", fileExist="

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 281
    invoke-static {v2}, Ldef/bgw;->X(Ljava/io/File;)Z

    move-result p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 279
    invoke-static {v3, p1}, Ldef/bgl;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    sget-boolean p1, Lcom/mimikko/mimikkoui/analytics/bugly/a;->bRj:Z

    if-nez p1, :cond_2

    if-eqz v0, :cond_2

    .line 283
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->c(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(Landroid/content/Context;Lcom/tencent/bugly/beta/download/DownloadTask;)V

    .line 286
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->b(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ldef/bft;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 287
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->b(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ldef/bft;

    move-result-object p1

    invoke-interface {p1}, Ldef/bft;->afI()V

    :cond_3
    return-void
.end method

.method public onUpgradeFailed(Z)V
    .locals 3

    const-string v0, "BuglyUtil"

    .line 257
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUpgradeFailed isManual="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", upgradeInfo="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    .line 258
    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->getUpgradeInfo()Lcom/tencent/bugly/beta/UpgradeInfo;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(Lcom/tencent/bugly/beta/UpgradeInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 257
    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->getType()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 260
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->val$context:Landroid/content/Context;

    sget v1, Lcom/mimikko/mimikkoui/analytics/d$j;->bugly_check_fail:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    .line 262
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->b(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ldef/bft;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 263
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->b(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ldef/bft;

    move-result-object p1

    invoke-interface {p1}, Ldef/bft;->afG()V

    :cond_1
    return-void
.end method

.method public onUpgradeNoVersion(Z)V
    .locals 3

    const-string v0, "BuglyUtil"

    .line 293
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUpgradeNoVersion isManual="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", upgradeInfo="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->getUpgradeInfo()Lcom/tencent/bugly/beta/UpgradeInfo;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(Lcom/tencent/bugly/beta/UpgradeInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->getType()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 295
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->val$context:Landroid/content/Context;

    sget v1, Lcom/mimikko/mimikkoui/analytics/d$j;->bugly_check_not_version:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bht;->ad(Landroid/content/Context;Ljava/lang/String;)V

    .line 297
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->b(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ldef/bft;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 298
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->b(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ldef/bft;

    move-result-object p1

    invoke-interface {p1}, Ldef/bft;->afJ()V

    :cond_1
    return-void
.end method

.method public onUpgradeSuccess(Z)V
    .locals 3

    const-string v0, "BuglyUtil"

    .line 238
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUpgradeSuccess isManual="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", upgradeInfo="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    .line 239
    invoke-static {}, Lcom/tencent/bugly/beta/Beta;->getUpgradeInfo()Lcom/tencent/bugly/beta/UpgradeInfo;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(Lcom/tencent/bugly/beta/UpgradeInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 238
    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->getType()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 242
    invoke-static {}, Ldef/bgs;->getCurrentDate()Ljava/lang/String;

    move-result-object p1

    .line 244
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->a(Lcom/mimikko/mimikkoui/analytics/bugly/a;Ljava/lang/String;)V

    .line 246
    iget-object v0, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->ZE()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "checkupdate"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 249
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->b(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ldef/bft;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 250
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->b(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ldef/bft;

    move-result-object p1

    invoke-interface {p1}, Ldef/bft;->afF()V

    :cond_1
    return-void
.end method

.method public onUpgrading(Z)V
    .locals 3

    const-string v0, "BuglyUtil"

    .line 269
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUpgrading isManual="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->b(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ldef/bft;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 271
    iget-object p1, p0, Lcom/mimikko/mimikkoui/analytics/bugly/a$3;->bRs:Lcom/mimikko/mimikkoui/analytics/bugly/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/analytics/bugly/a;->b(Lcom/mimikko/mimikkoui/analytics/bugly/a;)Ldef/bft;

    move-result-object p1

    invoke-interface {p1}, Ldef/bft;->afH()V

    :cond_0
    return-void
.end method
