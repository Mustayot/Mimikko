.class Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;
.super Lcom/mimikko/common/network/c;
.source "FollowBangumiFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->ahz()V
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
.field final synthetic cvY:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;Landroid/content/Context;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;->cvY:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;

    invoke-direct {p0, p2}, Lcom/mimikko/common/network/c;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/common/bean/f;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mimikko/common/bean/f<",
            "Lcom/mimikko/common/bean/a;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 222
    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 223
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;->cvY:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 224
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;->cvY:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mimikko/common/bean/f;->getRows()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 225
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;->cvY:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;->cvY:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;Ljava/util/List;)V

    .line 226
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;->cvY:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->amY()V

    goto :goto_0

    .line 228
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;->cvY:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->amZ()V

    :goto_0
    return-void
.end method

.method public cE(Z)V
    .locals 0

    .line 234
    invoke-super {p0, p1}, Lcom/mimikko/common/network/c;->cE(Z)V

    if-nez p1, :cond_0

    .line 236
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;->cvY:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d;->amZ()V

    :cond_0
    return-void
.end method

.method public synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 219
    check-cast p1, Lcom/mimikko/common/bean/f;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/d$1;->a(Lcom/mimikko/common/bean/f;)V

    return-void
.end method
