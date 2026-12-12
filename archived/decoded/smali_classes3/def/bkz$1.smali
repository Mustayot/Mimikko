.class Ldef/bkz$1;
.super Ljava/lang/Object;
.source "ServantViewPresenter.java"

# interfaces
.implements Lcom/mimikko/live2d/view/a$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bkz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dig:Ldef/bkz;


# direct methods
.method constructor <init>(Ldef/bkz;)V
    .locals 0

    .line 125
    iput-object p1, p0, Ldef/bkz$1;->dig:Ldef/bkz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Zu()V
    .locals 4

    .line 128
    iget-object v0, p0, Ldef/bkz$1;->dig:Ldef/bkz;

    invoke-static {v0}, Ldef/bkz;->a(Ldef/bkz;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_library/utils/c;->fC(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "ServantViewPresenter"

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "in connectSuccessful ;ServantUtils.getServant():"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    invoke-static {}, Lcom/mimikko/servant/utils/g;->azo()Lcom/mimikko/servant/models/ServantEntity;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 129
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 133
    :cond_0
    iget-object v0, p0, Ldef/bkz$1;->dig:Ldef/bkz;

    invoke-static {v0}, Ldef/bkz;->a(Ldef/bkz;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "key_servant_appearance_id"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->j(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 134
    iget-object v1, p0, Ldef/bkz$1;->dig:Ldef/bkz;

    invoke-static {v1}, Ldef/bkz;->a(Ldef/bkz;)Landroid/content/Context;

    move-result-object v1

    const-string v2, "key_servant_color_id"

    const-string v3, ""

    invoke-static {v1, v2, v3}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->j(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 135
    iget-object v2, p0, Ldef/bkz$1;->dig:Ldef/bkz;

    invoke-static {v2}, Ldef/bkz;->b(Ldef/bkz;)Ldef/bkx;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ldef/bkx;->aj(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    iget-object v0, p0, Ldef/bkz$1;->dig:Ldef/bkz;

    invoke-static {v0}, Ldef/bkz;->c(Ldef/bkz;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 137
    iget-object v0, p0, Ldef/bkz$1;->dig:Ldef/bkz;

    invoke-static {v0}, Ldef/bkz;->b(Ldef/bkz;)Ldef/bkx;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bkx;->onResume()V

    :cond_1
    return-void
.end method

.method public Zv()V
    .locals 2

    const-string v0, "ServantViewPresenter"

    const-string v1, "in connectFailed"

    .line 143
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
