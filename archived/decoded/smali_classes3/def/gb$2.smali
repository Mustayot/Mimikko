.class Ldef/gb$2;
.super Ljava/lang/Object;
.source "_ARouter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/gb;->b(Landroid/content/Context;Ldef/fb;ILdef/fi;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic mp:Ldef/fb;

.field final synthetic ne:Ldef/fi;

.field final synthetic nf:Ldef/gb;

.field final synthetic ng:Landroid/content/Context;

.field final synthetic nh:Landroid/content/Intent;

.field final synthetic val$requestCode:I


# direct methods
.method constructor <init>(Ldef/gb;ILandroid/content/Context;Landroid/content/Intent;Ldef/fb;Ldef/fi;)V
    .locals 0

    .line 353
    iput-object p1, p0, Ldef/gb$2;->nf:Ldef/gb;

    iput p2, p0, Ldef/gb$2;->val$requestCode:I

    iput-object p3, p0, Ldef/gb$2;->ng:Landroid/content/Context;

    iput-object p4, p0, Ldef/gb$2;->nh:Landroid/content/Intent;

    iput-object p5, p0, Ldef/gb$2;->mp:Ldef/fb;

    iput-object p6, p0, Ldef/gb$2;->ne:Ldef/fi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 356
    iget v0, p0, Ldef/gb$2;->val$requestCode:I

    if-lez v0, :cond_0

    .line 357
    iget-object v0, p0, Ldef/gb$2;->ng:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Ldef/gb$2;->nh:Landroid/content/Intent;

    iget v2, p0, Ldef/gb$2;->val$requestCode:I

    iget-object v3, p0, Ldef/gb$2;->mp:Ldef/fb;

    invoke-virtual {v3}, Ldef/fb;->eL()Landroid/os/Bundle;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Landroid/support/v4/app/ActivityCompat;->startActivityForResult(Landroid/app/Activity;Landroid/content/Intent;ILandroid/os/Bundle;)V

    goto :goto_0

    .line 359
    :cond_0
    iget-object v0, p0, Ldef/gb$2;->ng:Landroid/content/Context;

    iget-object v1, p0, Ldef/gb$2;->nh:Landroid/content/Intent;

    iget-object v2, p0, Ldef/gb$2;->mp:Ldef/fb;

    invoke-virtual {v2}, Ldef/fb;->eL()Landroid/os/Bundle;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/support/v4/app/ActivityCompat;->startActivity(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 362
    :goto_0
    iget-object v0, p0, Ldef/gb$2;->mp:Ldef/fb;

    invoke-virtual {v0}, Ldef/fb;->eM()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ldef/gb$2;->mp:Ldef/fb;

    invoke-virtual {v0}, Ldef/fb;->eN()I

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    iget-object v0, p0, Ldef/gb$2;->ng:Landroid/content/Context;

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_2

    .line 363
    iget-object v0, p0, Ldef/gb$2;->ng:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Ldef/gb$2;->mp:Ldef/fb;

    invoke-virtual {v1}, Ldef/fb;->eM()I

    move-result v1

    iget-object v2, p0, Ldef/gb$2;->mp:Ldef/fb;

    invoke-virtual {v2}, Ldef/fb;->eN()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->overridePendingTransition(II)V

    .line 366
    :cond_2
    iget-object v0, p0, Ldef/gb$2;->ne:Ldef/fi;

    if-eqz v0, :cond_3

    .line 367
    iget-object v0, p0, Ldef/gb$2;->ne:Ldef/fi;

    iget-object v1, p0, Ldef/gb$2;->mp:Ldef/fb;

    invoke-interface {v0, v1}, Ldef/fi;->e(Ldef/fb;)V

    :cond_3
    return-void
.end method
