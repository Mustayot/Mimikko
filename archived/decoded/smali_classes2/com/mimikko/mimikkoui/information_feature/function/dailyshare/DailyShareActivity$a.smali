.class Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$a;
.super Ljava/lang/Object;
.source "DailyShareActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private cio:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$a;->cio:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static synthetic a(Ljava/lang/String;Landroid/app/Activity;)V
    .locals 3

    .line 69
    const-class v0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$b;

    invoke-static {p0, v0}, Lcom/mimikko/common/utils/g;->e(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$b;

    if-eqz p0, :cond_0

    const-string v0, "DailyShareActivity"

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shareLink "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    sget-object v0, Lcom/mimikko/mimikkoui/information_feature/d;->chQ:Lcom/mimikko/mimikkoui/information_feature/d;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://www.mimikko.cn"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$b;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$b;->title:Ljava/lang/String;

    iget-object p0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$b;->cip:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2, p0}, Lcom/mimikko/mimikkoui/information_feature/d;->c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static synthetic lambda$uRF037vk7gQJQkqNdgP--bQ4bp8(Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$a;->a(Ljava/lang/String;Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method public getUserID()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 80
    invoke-static {}, Ldef/bjw;->getUserId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    return-object v0
.end method

.method public isInApp()Z
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x1

    return v0
.end method

.method public shareLink(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareActivity$a;->cio:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "DailyShareActivity"

    .line 67
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "shareJson "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/-$$Lambda$DailyShareActivity$a$uRF037vk7gQJQkqNdgP--bQ4bp8;

    invoke-direct {v1, p1, v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/-$$Lambda$DailyShareActivity$a$uRF037vk7gQJQkqNdgP--bQ4bp8;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
