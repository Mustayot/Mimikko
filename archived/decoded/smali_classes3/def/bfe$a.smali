.class Ldef/bfe$a;
.super Ljava/lang/Object;
.source "ThemeApplyAction.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/bfe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic cQX:Ldef/bfe;


# direct methods
.method private constructor <init>(Ldef/bfe;)V
    .locals 0

    .line 95
    iput-object p1, p0, Ldef/bfe$a;->cQX:Ldef/bfe;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ldef/bfe;Ldef/bfe$1;)V
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Ldef/bfe$a;-><init>(Ldef/bfe;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 99
    iget-object v0, p0, Ldef/bfe$a;->cQX:Ldef/bfe;

    invoke-static {v0}, Ldef/bfe;->a(Ldef/bfe;)Ldef/bff;

    move-result-object v0

    .line 100
    new-instance v1, Ldef/bfa;

    invoke-direct {v1}, Ldef/bfa;-><init>()V

    .line 101
    iget v2, v0, Ldef/bff;->themeType:I

    iput v2, v1, Ldef/bfa;->themeType:I

    .line 102
    iget-object v2, v0, Ldef/bff;->cQZ:Ljava/lang/String;

    iput-object v2, v1, Ldef/bfa;->packageName:Ljava/lang/String;

    .line 103
    iget-object v0, v0, Ldef/bff;->cQY:Ljava/lang/String;

    iput-object v0, v1, Ldef/bfa;->name:Ljava/lang/String;

    .line 104
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v0

    iget-object v2, p0, Ldef/bfe$a;->cQX:Ldef/bfe;

    invoke-static {v2}, Ldef/bfe;->b(Ldef/bfe;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Ldef/bfc;->d(Landroid/content/Context;Ldef/bfa;)V

    .line 105
    invoke-static {}, Ldef/bfc;->atp()Ldef/bfc;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bfc;->amR()V

    .line 106
    iget-object v0, p0, Ldef/bfe$a;->cQX:Ldef/bfe;

    invoke-static {v0}, Ldef/bfe;->c(Ldef/bfe;)Ldef/bfe$b;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bfe$b;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
