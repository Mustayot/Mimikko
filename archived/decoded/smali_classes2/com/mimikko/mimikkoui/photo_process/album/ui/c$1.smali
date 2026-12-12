.class Lcom/mimikko/mimikkoui/photo_process/album/ui/c$1;
.super Ljava/lang/Object;
.source "AlbumNullFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$1;->cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 184
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 185
    sget v0, Ldef/bbg$h;->btn_camera_image:I

    if-ne p1, v0, :cond_0

    .line 186
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$1;->cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/b;->fa(Landroid/content/Context;)Ldef/bby;

    move-result-object p1

    .line 187
    invoke-interface {p1}, Ldef/bby;->aqh()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bbr;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$1;->cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    .line 188
    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)Lcom/mimikko/mimikkoui/photo_process/album/a;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/bbr;->b(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbr;

    .line 189
    invoke-virtual {p1}, Ldef/bbr;->start()V

    goto :goto_0

    .line 190
    :cond_0
    sget v0, Ldef/bbg$h;->btn_camera_video:I

    if-ne p1, v0, :cond_1

    .line 191
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$1;->cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/album/b;->fa(Landroid/content/Context;)Ldef/bby;

    move-result-object p1

    .line 192
    invoke-interface {p1}, Ldef/bby;->aqg()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ldef/bbu;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$1;->cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    .line 193
    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->d(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)I

    move-result v0

    invoke-virtual {p1, v0}, Ldef/bbu;->mG(I)Ldef/bbu;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$1;->cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    .line 194
    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->c(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ldef/bbu;->cw(J)Ldef/bbu;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$1;->cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    .line 195
    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->b(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ldef/bbu;->cx(J)Ldef/bbu;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$1;->cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    .line 196
    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)Lcom/mimikko/mimikkoui/photo_process/album/a;

    move-result-object v0

    invoke-virtual {p1, v0}, Ldef/bbu;->b(Lcom/mimikko/mimikkoui/photo_process/album/a;)Ldef/bbk;

    move-result-object p1

    check-cast p1, Ldef/bbu;

    .line 197
    invoke-virtual {p1}, Ldef/bbu;->start()V

    :cond_1
    :goto_0
    return-void
.end method
