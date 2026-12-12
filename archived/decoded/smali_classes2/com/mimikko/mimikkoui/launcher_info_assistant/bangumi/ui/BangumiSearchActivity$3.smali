.class Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$3;
.super Lcom/mimikko/common/network/c;
.source "BangumiSearchActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->A(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/common/bean/a;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;Landroid/content/Context;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$3;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 283
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 286
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$3;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ar(Ljava/util/List;)V

    .line 287
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$3;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v1, 0xa

    if-lt p1, v1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->dt(Z)V

    goto :goto_2

    .line 284
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$3;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ahK()V

    :goto_2
    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 293
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    const-string v0, "BangumiSearchActivity"

    .line 294
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doSearch... onEnd success="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bjm;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 296
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$3;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->ahK()V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 279
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$3;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
