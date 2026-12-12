.class Ldef/pm$c;
.super Ljava/lang/Object;
.source "GifFrameLoader.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/pm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "c"
.end annotation


# static fields
.field static final aGA:I = 0x2

.field static final aGz:I = 0x1


# instance fields
.field final synthetic aGB:Ldef/pm;


# direct methods
.method constructor <init>(Ldef/pm;)V
    .locals 0

    .line 292
    iput-object p1, p0, Ldef/pm$c;->aGB:Ldef/pm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 296
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 297
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ldef/pm$a;

    .line 298
    iget-object v0, p0, Ldef/pm$c;->aGB:Ldef/pm;

    invoke-virtual {v0, p1}, Ldef/pm;->a(Ldef/pm$a;)V

    return v1

    .line 300
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 301
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ldef/pm$a;

    .line 302
    iget-object v0, p0, Ldef/pm$c;->aGB:Ldef/pm;

    iget-object v0, v0, Ldef/pm;->auM:Lcom/bumptech/glide/l;

    invoke-virtual {v0, p1}, Lcom/bumptech/glide/l;->d(Ldef/qw;)V

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
