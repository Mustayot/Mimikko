.class Lcom/mimikko/user/function/task/c$2;
.super Lcom/mimikko/common/network/c;
.source "TaskListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/task/c;->lb(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/c<",
        "Lcom/mimikko/user/beans/AwardExchangeModel;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dtU:Lcom/mimikko/user/function/task/c;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/task/c;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lcom/mimikko/user/function/task/c$2;->dtU:Lcom/mimikko/user/function/task/c;

    iput-object p3, p0, Lcom/mimikko/user/function/task/c$2;->val$id:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/c;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/c<",
            "Lcom/mimikko/user/beans/AwardExchangeModel;",
            ">;)V"
        }
    .end annotation

    const-string v0, "TaskListFragment"

    .line 256
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestExchangeAward onSuccess = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/user/beans/AwardExchangeModel;

    iget-object v2, v2, Lcom/mimikko/user/beans/AwardExchangeModel;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " success = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/user/beans/AwardExchangeModel;

    iget-boolean v2, v2, Lcom/mimikko/user/beans/AwardExchangeModel;->success:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 257
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 258
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/user/beans/AwardExchangeModel;

    iget-object v0, v0, Lcom/mimikko/user/beans/AwardExchangeModel;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/mimikko/user/function/task/c$2;->val$id:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 259
    invoke-virtual {p1}, Lcom/mimikko/common/bean/c;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/beans/AwardExchangeModel;

    .line 260
    iget-object v0, p0, Lcom/mimikko/user/function/task/c$2;->dtU:Lcom/mimikko/user/function/task/c;

    iget-object v1, p0, Lcom/mimikko/user/function/task/c$2;->val$id:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mimikko/user/function/task/c;->a(Lcom/mimikko/user/function/task/c;Ljava/lang/String;)V

    .line 261
    iget-object v0, p0, Lcom/mimikko/user/function/task/c$2;->dtU:Lcom/mimikko/user/function/task/c;

    invoke-static {v0}, Lcom/mimikko/user/function/task/c;->f(Lcom/mimikko/user/function/task/c;)Lcom/mimikko/user/function/task/a$a;

    move-result-object v0

    invoke-interface {v0}, Lcom/mimikko/user/function/task/a$a;->aCd()V

    .line 262
    invoke-static {}, Lcom/mimikko/mimikkoui/task/b;->asG()Lcom/mimikko/mimikkoui/task/b;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/user/function/task/c$2;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/task/b;->hT(Ljava/lang/String;)V

    .line 263
    iget-object v0, p0, Lcom/mimikko/user/function/task/c$2;->dtU:Lcom/mimikko/user/function/task/c;

    iget-boolean v1, p1, Lcom/mimikko/user/beans/AwardExchangeModel;->success:Z

    if-eqz v1, :cond_0

    const-string p1, "\u5151\u6362\u6210\u529f"

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lcom/mimikko/user/beans/AwardExchangeModel;->message:Ljava/lang/String;

    :goto_0
    invoke-static {v0, p1}, Lcom/mimikko/user/function/task/c;->b(Lcom/mimikko/user/function/task/c;Ljava/lang/String;)V

    goto :goto_1

    .line 265
    :cond_1
    iget-object p1, p0, Lcom/mimikko/user/function/task/c$2;->dtU:Lcom/mimikko/user/function/task/c;

    const-string v0, "\u9601\u4e0b,\u5151\u6362\u5931\u8d25\u4e86\u5462~"

    invoke-static {p1, v0}, Lcom/mimikko/user/function/task/c;->b(Lcom/mimikko/user/function/task/c;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public a(ZLcom/mimikko/common/network/ErrorCode$Error;)V
    .locals 2

    const-string p2, "TaskListFragment"

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestExchangeAward onEnd = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    iget-object p2, p0, Lcom/mimikko/user/function/task/c$2;->dtU:Lcom/mimikko/user/function/task/c;

    invoke-static {p2}, Lcom/mimikko/user/function/task/c;->g(Lcom/mimikko/user/function/task/c;)V

    if-nez p1, :cond_0

    .line 274
    iget-object p1, p0, Lcom/mimikko/user/function/task/c$2;->dtU:Lcom/mimikko/user/function/task/c;

    const-string p2, "\u9601\u4e0b,\u5151\u6362\u5931\u8d25\u4e86\u5462~"

    invoke-static {p1, p2}, Lcom/mimikko/user/function/task/c;->b(Lcom/mimikko/user/function/task/c;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 1

    .line 251
    iget-object v0, p0, Lcom/mimikko/user/function/task/c$2;->dtU:Lcom/mimikko/user/function/task/c;

    invoke-static {v0}, Lcom/mimikko/user/function/task/c;->e(Lcom/mimikko/user/function/task/c;)V

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 247
    check-cast p1, Lcom/mimikko/common/bean/c;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/task/c$2;->a(Lcom/mimikko/common/bean/c;)V

    return-void
.end method
