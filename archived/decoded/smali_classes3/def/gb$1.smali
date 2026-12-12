.class Ldef/gb$1;
.super Ljava/lang/Object;
.source "_ARouter.java"

# interfaces
.implements Ldef/fg;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/gb;->a(Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic mp:Ldef/fb;

.field final synthetic ne:Ldef/fi;

.field final synthetic nf:Ldef/gb;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$requestCode:I


# direct methods
.method constructor <init>(Ldef/gb;Landroid/content/Context;ILdef/fi;Ldef/fb;)V
    .locals 0

    .line 303
    iput-object p1, p0, Ldef/gb$1;->nf:Ldef/gb;

    iput-object p2, p0, Ldef/gb$1;->val$context:Landroid/content/Context;

    iput p3, p0, Ldef/gb$1;->val$requestCode:I

    iput-object p4, p0, Ldef/gb$1;->ne:Ldef/fi;

    iput-object p5, p0, Ldef/gb$1;->mp:Ldef/fb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/fb;)V
    .locals 4

    .line 311
    iget-object v0, p0, Ldef/gb$1;->nf:Ldef/gb;

    iget-object v1, p0, Ldef/gb$1;->val$context:Landroid/content/Context;

    iget v2, p0, Ldef/gb$1;->val$requestCode:I

    iget-object v3, p0, Ldef/gb$1;->ne:Ldef/fi;

    invoke-static {v0, v1, p1, v2, v3}, Ldef/gb;->a(Ldef/gb;Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;

    return-void
.end method

.method public j(Ljava/lang/Throwable;)V
    .locals 4

    .line 321
    iget-object v0, p0, Ldef/gb$1;->ne:Ldef/fi;

    if-eqz v0, :cond_0

    .line 322
    iget-object v0, p0, Ldef/gb$1;->ne:Ldef/fi;

    iget-object v1, p0, Ldef/gb$1;->mp:Ldef/fb;

    invoke-interface {v0, v1}, Ldef/fi;->f(Ldef/fb;)V

    .line 325
    :cond_0
    sget-object v0, Ldef/gb;->mW:Ldef/ft;

    const-string v1, "ARouter::"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Navigation failed, termination by interceptor : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ldef/ft;->n(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
