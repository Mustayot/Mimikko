.class public Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;
.super Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/BaseServiceCardProvider;
.source "DailyShareCardProvider.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DailyShareCardProvider"


# instance fields
.field private cff:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;",
            ">;"
        }
    .end annotation
.end field

.field private chL:Z

.field private chM:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/BaseServiceCardProvider;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;->chL:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)V
    .locals 3

    const-string v0, "DailyShareCardProvider"

    .line 60
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bindCardView: title="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->title:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", mHasShowed="

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;->chL:Z

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    iget-object p2, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;->cyh:Landroid/view/View;

    instance-of p2, p2, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    if-eqz p2, :cond_0

    .line 62
    new-instance p2, Ljava/lang/ref/WeakReference;

    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;->cyh:Landroid/view/View;

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    invoke-direct {p2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;->cff:Ljava/lang/ref/WeakReference;

    .line 63
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;->chL:Z

    if-eqz p2, :cond_0

    .line 64
    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;->cyh:Landroid/view/View;

    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->refresh()V

    :cond_0
    return-void
.end method

.method public ahi()V
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;->cff:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    if-eqz v0, :cond_0

    .line 78
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->refresh()V

    :cond_0
    const/4 v0, 0x1

    .line 80
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;->chL:Z

    return-void
.end method

.method public c(Landroid/content/Context;Landroid/view/ViewGroup;)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;
    .locals 2

    const-string v0, "DailyShareCardProvider"

    const-string v1, "createCardView: "

    .line 52
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->layout_daily_share:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 55
    new-instance p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public eg(Landroid/content/Context;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;->chM:Ljava/util/List;

    if-nez v0, :cond_0

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;->chM:Ljava/util/List;

    .line 41
    new-instance v0, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;->getType()I

    move-result v1

    sget v2, Lcom/mimikko/mimikkoui/information_feature/c$h;->ic_service_card_amway_40dp:I

    sget v3, Lcom/mimikko/mimikkoui/information_feature/c$o;->amway_service_card_share:I

    .line 43
    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/mimikko/mimikkoui/information_feature/c$o;->amway_service_card_desc:I

    .line 44
    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    .line 45
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;->chM:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider;->chM:Ljava/util/List;

    return-object p1
.end method

.method public getSpanCount()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getType()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
