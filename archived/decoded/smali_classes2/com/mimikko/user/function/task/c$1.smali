.class Lcom/mimikko/user/function/task/c$1;
.super Lcom/mimikko/common/network/c;
.source "TaskListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/task/c;->aCg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/common/network/c<",
        "Lcom/mimikko/common/bean/f<",
        "Lcom/mimikko/user/function/task/d;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dtU:Lcom/mimikko/user/function/task/c;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/task/c;Landroid/content/Context;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lcom/mimikko/user/function/task/c$1;->dtU:Lcom/mimikko/user/function/task/c;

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
            "Lcom/mimikko/user/function/task/d;",
            ">;)V"
        }
    .end annotation

    const-string v0, "TaskListFragment"

    .line 216
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestTaskListByTypeId onSuccess typeId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mimikko/user/function/task/c$1;->dtU:Lcom/mimikko/user/function/task/c;

    invoke-static {v2}, Lcom/mimikko/user/function/task/c;->a(Lcom/mimikko/user/function/task/c;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " size = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "data "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 216
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    iget-object v0, p0, Lcom/mimikko/user/function/task/c$1;->dtU:Lcom/mimikko/user/function/task/c;

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mimikko/user/function/task/c;->a(Lcom/mimikko/user/function/task/c;Ljava/util/List;)V

    .line 219
    iget-object p1, p0, Lcom/mimikko/user/function/task/c$1;->dtU:Lcom/mimikko/user/function/task/c;

    invoke-static {p1}, Lcom/mimikko/user/function/task/c;->c(Lcom/mimikko/user/function/task/c;)Lcom/mimikko/user/function/task/TaskListAdapter;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/user/function/task/c$1;->dtU:Lcom/mimikko/user/function/task/c;

    invoke-static {v0}, Lcom/mimikko/user/function/task/c;->b(Lcom/mimikko/user/function/task/c;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/user/function/task/TaskListAdapter;->setData(Ljava/util/List;)V

    .line 220
    iget-object p1, p0, Lcom/mimikko/user/function/task/c$1;->dtU:Lcom/mimikko/user/function/task/c;

    invoke-static {p1}, Lcom/mimikko/user/function/task/c;->d(Lcom/mimikko/user/function/task/c;)V

    return-void
.end method

.method public cE(Z)V
    .locals 3

    .line 226
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    .line 227
    iget-object v0, p0, Lcom/mimikko/user/function/task/c$1;->dtU:Lcom/mimikko/user/function/task/c;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mimikko/user/function/task/c;->a(Lcom/mimikko/user/function/task/c;Z)Z

    if-nez p1, :cond_0

    .line 229
    iget-object v0, p0, Lcom/mimikko/user/function/task/c$1;->dtU:Lcom/mimikko/user/function/task/c;

    invoke-static {v0}, Lcom/mimikko/user/function/task/c;->c(Lcom/mimikko/user/function/task/c;)Lcom/mimikko/user/function/task/TaskListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/user/function/task/TaskListAdapter;->auu()V

    :cond_0
    const-string v0, "TaskListFragment"

    .line 231
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " requestTaskListByTypeId onEnd "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 211
    iget-object v0, p0, Lcom/mimikko/user/function/task/c$1;->dtU:Lcom/mimikko/user/function/task/c;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimikko/user/function/task/c;->a(Lcom/mimikko/user/function/task/c;Z)Z

    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 208
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/user/function/task/c$1;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
