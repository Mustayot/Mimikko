.class Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$1;
.super Lcom/mimikko/common/network/c;
.source "BangumiSearchActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->aca()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/common/bean/b;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;Landroid/content/Context;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$1;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/b;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 142
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, "BangumiSearchActivity"

    .line 143
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getHotKeywordsList data="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/Observable;

    move-result-object p1

    sget-object v0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$YfN1mnD4nGw8OB41K196vegcjbQ;->INSTANCE:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/-$$Lambda$YfN1mnD4nGw8OB41K196vegcjbQ;

    .line 145
    invoke-virtual {p1, v0}, Lio/reactivex/Observable;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Observable;

    move-result-object p1

    .line 146
    invoke-virtual {p1}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 147
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$1;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 139
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$1;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
