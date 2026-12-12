.class Ldef/avj$1;
.super Ljava/lang/Object;
.source "ToastWindow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/avj;->u(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bUk:Ldef/avj;


# direct methods
.method constructor <init>(Ldef/avj;)V
    .locals 0

    .line 37
    iput-object p1, p0, Ldef/avj$1;->bUk:Ldef/avj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 40
    iget-object v0, p0, Ldef/avj$1;->bUk:Ldef/avj;

    iget-object v0, v0, Ldef/avj;->bUj:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
