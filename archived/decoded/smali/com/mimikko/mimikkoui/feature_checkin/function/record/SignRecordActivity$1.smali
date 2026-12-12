.class Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;
.super Lcom/mimikko/common/network/c;
.source "SignRecordActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->cO(Z)V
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
.field final synthetic bWk:Z

.field final synthetic bWl:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;Z)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;->bWl:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;

    iput-boolean p2, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;->bWk:Z

    invoke-direct {p0}, Lcom/mimikko/common/network/c;-><init>()V

    return-void
.end method


# virtual methods
.method public b(Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;)V
    .locals 3

    const-string v0, "SignRecordActivity"

    .line 140
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " request data = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 141
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;->getSignRecords()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 145
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;->bWl:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;

    iget-boolean v1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;->bWk:Z

    invoke-static {v0, v1, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;ZLcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;)V

    return-void

    .line 142
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;->bWl:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;->bWk:Z

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;Z)V

    return-void
.end method

.method public cE(Z)V
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;->bWl:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->b(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;Z)Z

    if-nez p1, :cond_0

    .line 152
    iget-object p1, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;->bWl:Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;

    iget-boolean v0, p0, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;->bWk:Z

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;->a(Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity;Z)V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 136
    check-cast p1, Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/feature_checkin/function/record/SignRecordActivity$1;->b(Lcom/mimikko/mimikkoui/feature_checkin/beans/SignRecordWrapper;)V

    return-void
.end method
