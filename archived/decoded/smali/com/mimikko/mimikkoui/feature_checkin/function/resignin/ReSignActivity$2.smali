.class Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$2;
.super Lcom/mimikko/common/network/c;
.source "ReSignActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->acq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V
    .locals 0

    .line 270
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$2;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;)V
    .locals 2

    .line 273
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$2;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;->getValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->b(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;I)I

    const-string p1, "ReSignActivity"

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestReSignCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$2;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-static {v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->b(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public cE(Z)V
    .locals 1

    .line 279
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    if-nez p1, :cond_0

    .line 281
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$2;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->b(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;I)I

    .line 283
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$2;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$2;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->b(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;I)V

    .line 284
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$2;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->e(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 270
    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$2;->a(Lcom/mimikko/mimikkoui/feature_checkin/beans/ReSignTimes;)V

    return-void
.end method
