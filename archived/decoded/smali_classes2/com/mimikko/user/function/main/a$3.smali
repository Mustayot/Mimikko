.class Lcom/mimikko/user/function/main/a$3;
.super Ljava/lang/Object;
.source "MinePageFragment.java"

# interfaces
.implements Ldef/bed;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/main/a;->aAZ()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/bed<",
        "Ljava/util/ArrayList<",
        "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic dqR:Lcom/mimikko/user/function/main/a;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/main/a;)V
    .locals 0

    .line 399
    iput-object p1, p0, Lcom/mimikko/user/function/main/a$3;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(ILjava/util/ArrayList;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)V"
        }
    .end annotation

    .line 402
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 403
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 404
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    .line 405
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 407
    :cond_0
    iget-object p2, p0, Lcom/mimikko/user/function/main/a$3;->dqR:Lcom/mimikko/user/function/main/a;

    invoke-static {p2}, Lcom/mimikko/user/function/main/a;->c(Lcom/mimikko/user/function/main/a;)Landroid/content/Context;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Landroid/app/Activity;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/String;

    .line 408
    invoke-static {}, Ldef/bgw;->asm()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, p2

    const/4 p2, 0x1

    const-string v2, "mimikko/avatar"

    aput-object v2, p1, p2

    invoke-static {p1}, Ldef/bgw;->e([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xc8

    const/16 v4, 0xc8

    const/4 v5, 0x1

    const/4 v6, 0x1

    .line 407
    invoke-static/range {v0 .. v6}, Ldef/bec;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;IIII)V

    :cond_1
    return-void
.end method

.method public synthetic i(ILjava/lang/Object;)V
    .locals 0

    .line 399
    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/main/a$3;->c(ILjava/util/ArrayList;)V

    return-void
.end method

.method public onCancel(ILjava/lang/String;)V
    .locals 0

    return-void
.end method
