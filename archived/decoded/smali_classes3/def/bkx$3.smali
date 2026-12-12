.class Ldef/bkx$3;
.super Ljava/lang/Object;
.source "ServantManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bkx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dhX:Ldef/bkx;


# direct methods
.method constructor <init>(Ldef/bkx;)V
    .locals 0

    .line 118
    iput-object p1, p0, Ldef/bkx$3;->dhX:Ldef/bkx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 121
    iget-object v0, p0, Ldef/bkx$3;->dhX:Ldef/bkx;

    invoke-static {v0}, Ldef/bkx;->e(Ldef/bkx;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Ldef/bkx$3;->dhX:Ldef/bkx;

    invoke-static {v0}, Ldef/bkx;->p(Ldef/bkx;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "run: TryBindService"

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    iget-object v0, p0, Ldef/bkx$3;->dhX:Ldef/bkx;

    iget-object v1, p0, Ldef/bkx$3;->dhX:Ldef/bkx;

    invoke-static {v1}, Ldef/bkx;->d(Ldef/bkx;)Lcom/mimikko/live2d/view/a$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Ldef/bkx;->a(Lcom/mimikko/live2d/view/a$a;)V

    :cond_0
    return-void
.end method
