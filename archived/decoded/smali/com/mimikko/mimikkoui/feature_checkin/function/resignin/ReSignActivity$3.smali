.class Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$3;
.super Lcom/mimikko/common/network/c;
.source "ReSignActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->acr()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;)V
    .locals 0

    .line 290
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$3;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;)V
    .locals 8

    const-string v0, "ReSignActivity"

    .line 294
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " request data = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$3;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getStartTime()J

    move-result-wide v3

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getEndTime()J

    move-result-wide v5

    .line 296
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getSignRecords()Ljava/util/List;

    move-result-object v7

    .line 295
    invoke-static/range {v2 .. v7}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;JJLjava/util/List;)V

    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 301
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    .line 302
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$3;->bWR:Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity;->dismissDialog()V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 290
    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/resignin/ReSignActivity$3;->b(Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;)V

    return-void
.end method
