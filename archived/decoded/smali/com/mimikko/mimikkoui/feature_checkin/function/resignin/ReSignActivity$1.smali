.class Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;
.super Lcom/mimikko/common/network/c;
.source "ReSignActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->b(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/mimikkoui/feature_checkin/beans/WeekSignStatus;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ReSignActivity"

    .line 210
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSuccess: data="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)I

    .line 212
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->b(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;I)V

    .line 213
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->c(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V

    .line 214
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const v1, 0x30009

    invoke-virtual {p1, v1, v0}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 227
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    if-nez p1, :cond_0

    .line 229
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->dismissDialog()V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 207
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method

.method protected r(ILjava/lang/String;)V
    .locals 1

    .line 219
    invoke-super {p0, p1, p2}, Lcom/mimikko/common/network/c;->r(ILjava/lang/String;)V

    const/16 v0, 0x79

    if-ne p1, v0, :cond_0

    .line 220
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 221
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$1;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-static {p1, p2}, Ldef/bht;->a(Landroid/content/Context;Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
