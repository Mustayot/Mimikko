.class Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;
.super Lcom/mimikko/common/network/c;
.source "DailySharePresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Ljava/util/List<",
        "Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;",
        ">;>;"
    }
.end annotation


# instance fields
.field private ciy:Z

.field final synthetic ciz:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciz:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public ap(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;",
            ">;)V"
        }
    .end annotation

    const-string v0, "DailySharePresenter"

    .line 47
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reciver data: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 48
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciy:Z

    .line 52
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciz:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;)Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    move-result-object v1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->setTitle(Ljava/lang/String;)V

    .line 53
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciz:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;)Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    move-result-object v1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;

    invoke-virtual {v2}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->ahq()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->setBackImage(Ljava/lang/String;)V

    .line 54
    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciz:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/a;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 49
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciy:Z

    :goto_1
    return-void
.end method

.method public cE(Z)V
    .locals 2

    .line 60
    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciy:Z

    if-nez v0, :cond_0

    if-nez p1, :cond_1

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciz:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;)Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->setTitle(Ljava/lang/String;)V

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciz:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;)Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView;->setBackImage(Ljava/lang/String;)V

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciz:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;Ljava/lang/String;)Ljava/lang/String;

    :cond_1
    if-eqz p1, :cond_2

    .line 66
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciz:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciz:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->b(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;I)I

    .line 68
    :cond_2
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ciz:Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;->a(Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b;Z)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 41
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/information_feature/function/dailyshare/b$1;->ap(Ljava/util/List;)V

    return-void
.end method
