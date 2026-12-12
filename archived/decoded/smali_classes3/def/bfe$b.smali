.class Ldef/bfe$b;
.super Landroid/os/Handler;
.source "ThemeApplyAction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bfe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic cQX:Ldef/bfe;


# direct methods
.method public constructor <init>(Ldef/bfe;)V
    .locals 0

    .line 85
    iput-object p1, p0, Ldef/bfe$b;->cQX:Ldef/bfe;

    .line 86
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 0

    .line 91
    iget-object p1, p0, Ldef/bfe$b;->cQX:Ldef/bfe;

    invoke-virtual {p1}, Ldef/bfe;->afv()V

    return-void
.end method
