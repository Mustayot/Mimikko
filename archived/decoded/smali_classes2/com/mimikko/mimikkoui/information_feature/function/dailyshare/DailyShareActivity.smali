.class public Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity;
.super Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;
.source "DailyShareActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$b;,
        Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$a;
    }
.end annotation

.annotation build Ldef/ff;
    path = "/information/dailyShare"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "DailyShareActivity"

.field private static final URL:Ljava/lang/String; = "https://www.mimikko.cn/client/web_store/buzz"

.field private static final bJb:Ljava/lang/String; = "https://www.mimikko.cn"

.field private static final cil:Ljava/lang/String; = "/article#"

.field private static final cim:Ljava/lang/String; = "https://www.mimikko.cn/client/web_store/buzz/article#"


# instance fields
.field public cin:Ljava/lang/String;
    .annotation build Ldef/fc;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected agC()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 44
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/atr;->inject(Ljava/lang/Object;)V

    .line 45
    invoke-super {p0, p1}, Lcom/mimikko/mimikkoui/web_library/web/BaseWebViewActivity;->onCreate(Landroid/os/Bundle;)V

    .line 46
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity;->avt()V

    const/4 p1, 0x1

    .line 47
    invoke-static {p0, p1}, Ldef/bhm;->h(Landroid/app/Activity;Z)Z

    const-string p1, "DailyShareActivity"

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dailyShareArticleId  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity;->cin:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "https://www.mimikko.cn/client/web_store/buzz/article#"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity;->cin:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity;->loadUrl(Ljava/lang/String;)V

    .line 50
    new-instance p1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$a;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$a;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity;->aW(Ljava/lang/Object;)V

    return-void
.end method
