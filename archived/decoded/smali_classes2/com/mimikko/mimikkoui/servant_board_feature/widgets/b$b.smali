.class final Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;
.super Landroid/content/BroadcastReceiver;
.source "ServantBoardPresenter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "b"
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xd
    }
    aMB = {
        0x1,
        0x0,
        0x3
    }
    aMC = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u001c\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016\u00a8\u0006\t"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardPresenter$TimeUpdateReceiver;",
        "Landroid/content/BroadcastReceiver;",
        "(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardPresenter;)V",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
        "servant_board_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic cLo:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 144
    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;->cLo:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Ldef/ckb;
        .end annotation
    .end param
    .param p2    # Landroid/content/Intent;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 150
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.TIMEZONE_CHANGED"

    .line 151
    invoke-static {p2, p1}, Ldef/bzs;->n(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 152
    iget-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;->cLo:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->a(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;)Ljava/util/Calendar;

    move-result-object p1

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/Calendar;->setTimeZone(Ljava/util/TimeZone;)V

    .line 154
    :cond_1
    iget-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b$b;->cLo:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/b;->asu()V

    return-void

    :cond_2
    :goto_0
    return-void
.end method
