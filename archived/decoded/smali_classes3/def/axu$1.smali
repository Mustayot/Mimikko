.class Ldef/axu$1;
.super Ljava/lang/Object;
.source "MemoryInfoProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/axu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cgH:Ldef/axu;


# direct methods
.method constructor <init>(Ldef/axu;)V
    .locals 0

    .line 46
    iput-object p1, p0, Ldef/axu$1;->cgH:Ldef/axu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 49
    iget-object v0, p0, Ldef/axu$1;->cgH:Ldef/axu;

    invoke-static {v0}, Ldef/axu;->a(Ldef/axu;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v0, "MemoryInfoProxy"

    const-string v1, "refresh mem"

    .line 50
    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    iget-object v0, p0, Ldef/axu$1;->cgH:Ldef/axu;

    invoke-static {v0}, Ldef/axu;->b(Ldef/axu;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldef/axu;->ee(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 52
    iget-object v1, p0, Ldef/axu$1;->cgH:Ldef/axu;

    invoke-static {v1}, Ldef/axu;->a(Ldef/axu;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    iget-object v0, p0, Ldef/axu$1;->cgH:Ldef/axu;

    invoke-static {v0}, Ldef/axu;->d(Ldef/axu;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Ldef/axu$1;->cgH:Ldef/axu;

    invoke-static {v1}, Ldef/axu;->c(Ldef/axu;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
