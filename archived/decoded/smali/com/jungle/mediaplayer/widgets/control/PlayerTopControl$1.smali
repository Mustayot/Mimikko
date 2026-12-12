.class Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$1;
.super Ljava/lang/Object;
.source "PlayerTopControl.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->hx(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bsL:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;


# direct methods
.method constructor <init>(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$1;->bsL:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 73
    iget-object p1, p0, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$1;->bsL:Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;

    invoke-static {p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;->a(Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl;)Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/jungle/mediaplayer/widgets/control/PlayerTopControl$a;->QC()V

    return-void
.end method
