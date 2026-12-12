.class public final Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;
.super Lcom/mimikko/common/network/c;
.source "DailySuggestionsPresenter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/widgets/a;-><init>(Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;",
        ">;>;"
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
        "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u00020\u0001J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0008\u0010\u0008\u001a\u00020\u0005H\u0016J\u0018\u0010\t\u001a\u00020\u00052\u000e\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0002H\u0016\u00a8\u0006\u000b"
    }
    aMD = {
        "com/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsPresenter$dailyObserver$1",
        "Lcom/mimikko/common/network/BaseObserver;",
        "Lcom/mimikko/common/bean/HttpResponseV2;",
        "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;",
        "onEnd",
        "",
        "success",
        "",
        "onStart",
        "onSuccess",
        "data",
        "information_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/widgets/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 2
    .param p1    # Lcom/mimikko/common/bean/c;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 51
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;

    if-eqz p1, :cond_0

    .line 53
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->getDayRecommendId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->setDayRecommendId(Ljava/lang/String;)V

    .line 54
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->getDayRecommendTypeId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->setDayRecommendTypeId(Ljava/lang/String;)V

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->getPictureUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->gn(Ljava/lang/String;)V

    .line 56
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->go(Ljava/lang/String;)V

    .line 58
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->aih()Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;

    move-result-object v0

    .line 59
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->setTitle(Ljava/lang/String;)V

    .line 60
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->getCreationTime()Ljava/util/Date;

    move-result-object v1

    invoke-static {v1}, Ldef/bgs;->f(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->setTime(Ljava/lang/String;)V

    .line 61
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->setSubTitle(Ljava/lang/String;)V

    .line 63
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->getPictureUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->setBackImage(Ljava/lang/String;)V

    .line 66
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v0

    const-string v1, "calendar"

    .line 67
    invoke-static {v0, v1}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/DailySuggestionModel;->getPublishTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 69
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->ahX()Ldef/yw;

    move-result-object p1

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->ahV()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ldef/yw;->cb(Ljava/lang/String;)Ldef/yt;

    move-result-object p1

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ldef/yt;->set(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public cE(Z)V
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->du(Z)V

    if-nez p1, :cond_0

    .line 79
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    const/4 v0, 0x0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->setDayRecommendId(Ljava/lang/String;)V

    .line 80
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->aih()Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;

    move-result-object p1

    const-string v0, ""

    .line 81
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->setTitle(Ljava/lang/String;)V

    const-string v0, ""

    .line 82
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->setSubTitle(Ljava/lang/String;)V

    const-string v0, ""

    .line 84
    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->setBackImage(Ljava/lang/String;)V

    .line 88
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->dv(Z)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->dv(Z)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 45
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a$b;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
