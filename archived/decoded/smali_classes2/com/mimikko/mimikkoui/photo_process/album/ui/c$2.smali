.class Lcom/mimikko/mimikkoui/photo_process/album/ui/c$2;
.super Ljava/lang/Object;
.source "AlbumNullFragment.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/photo_process/album/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/album/ui/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/mimikko/mimikkoui/photo_process/album/a<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;)V
    .locals 0

    .line 202
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$2;->cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public A(ILjava/lang/String;)V
    .locals 1
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 205
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "KEY_OUTPUT_IMAGE_PATH"

    .line 206
    invoke-virtual {p1, v0, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    iget-object p2, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$2;->cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    const/4 v0, -0x1

    invoke-static {p2, v0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->a(Lcom/mimikko/mimikkoui/photo_process/album/ui/c;ILandroid/os/Bundle;)V

    .line 208
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$2;->cGg:Lcom/mimikko/mimikkoui/photo_process/album/ui/c;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c;->finish()V

    return-void
.end method

.method public synthetic onAction(ILjava/lang/Object;)V
    .locals 0
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 202
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/ui/c$2;->A(ILjava/lang/String;)V

    return-void
.end method
