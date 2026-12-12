.class Lcom/mimikko/user/function/skin/b$1;
.super Ljava/lang/Object;
.source "CustomSkinPresenter.java"

# interfaces
.implements Ldef/bed;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/user/function/skin/b;->aBV()V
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
.field final synthetic dtt:Lcom/mimikko/user/function/skin/b;


# direct methods
.method constructor <init>(Lcom/mimikko/user/function/skin/b;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/mimikko/user/function/skin/b$1;->dtt:Lcom/mimikko/user/function/skin/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public c(ILjava/util/ArrayList;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;)V"
        }
    .end annotation

    .line 172
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b$1;->dtt:Lcom/mimikko/user/function/skin/b;

    invoke-static {p1}, Lcom/mimikko/user/function/skin/b;->a(Lcom/mimikko/user/function/skin/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-gtz p1, :cond_0

    goto :goto_0

    .line 175
    :cond_0
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b$1;->dtt:Lcom/mimikko/user/function/skin/b;

    .line 176
    invoke-static {p1}, Lcom/mimikko/user/function/skin/b;->b(Lcom/mimikko/user/function/skin/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    const/4 p1, 0x0

    .line 177
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;->getPath()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/mimikko/user/function/skin/b$1;->dtt:Lcom/mimikko/user/function/skin/b;

    .line 178
    invoke-static {p1}, Lcom/mimikko/user/function/skin/b;->c(Lcom/mimikko/user/function/skin/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v2

    iget-object p1, p0, Lcom/mimikko/user/function/skin/b$1;->dtt:Lcom/mimikko/user/function/skin/b;

    .line 179
    invoke-static {p1}, Lcom/mimikko/user/function/skin/b;->d(Lcom/mimikko/user/function/skin/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v3

    iget-object p1, p0, Lcom/mimikko/user/function/skin/b$1;->dtt:Lcom/mimikko/user/function/skin/b;

    .line 180
    invoke-static {p1}, Lcom/mimikko/user/function/skin/b;->e(Lcom/mimikko/user/function/skin/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v4

    iget-object p1, p0, Lcom/mimikko/user/function/skin/b$1;->dtt:Lcom/mimikko/user/function/skin/b;

    .line 181
    invoke-static {p1}, Lcom/mimikko/user/function/skin/b;->f(Lcom/mimikko/user/function/skin/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/skin/a$b;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bhk;->gm(Landroid/content/Context;)I

    move-result v5

    .line 175
    invoke-static/range {v0 .. v5}, Ldef/bec;->a(Landroid/app/Activity;Ljava/lang/String;IIII)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public synthetic i(ILjava/lang/Object;)V
    .locals 0

    .line 169
    check-cast p2, Ljava/util/ArrayList;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/user/function/skin/b$1;->c(ILjava/util/ArrayList;)V

    return-void
.end method

.method public onCancel(ILjava/lang/String;)V
    .locals 0

    .line 186
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b$1;->dtt:Lcom/mimikko/user/function/skin/b;

    invoke-static {p1}, Lcom/mimikko/user/function/skin/b;->g(Lcom/mimikko/user/function/skin/b;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mimikko/user/function/skin/b$1;->dtt:Lcom/mimikko/user/function/skin/b;

    invoke-static {p1}, Lcom/mimikko/user/function/skin/b;->h(Lcom/mimikko/user/function/skin/b;)Ldef/bij;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 187
    iget-object p1, p0, Lcom/mimikko/user/function/skin/b$1;->dtt:Lcom/mimikko/user/function/skin/b;

    invoke-static {p1}, Lcom/mimikko/user/function/skin/b;->i(Lcom/mimikko/user/function/skin/b;)Ldef/bij;

    move-result-object p1

    check-cast p1, Lcom/mimikko/user/function/skin/a$b;

    invoke-interface {p1}, Lcom/mimikko/user/function/skin/a$b;->onFinish()V

    :cond_0
    return-void
.end method
