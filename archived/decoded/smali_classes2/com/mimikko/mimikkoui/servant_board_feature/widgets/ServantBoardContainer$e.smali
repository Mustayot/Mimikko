.class final Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer$e;
.super Ljava/lang/Object;
.source "ServantBoardContainer.kt"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;->asq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    aMD = {
        "<anonymous>",
        "",
        "it",
        "Landroid/content/DialogInterface;",
        "kotlin.jvm.PlatformType",
        "onDismiss"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic cLg:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer$e;->cLg:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 74
    iget-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer$e;->cLg:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;

    const/4 v0, 0x0

    check-cast v0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;

    invoke-static {p1, v0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;->a(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;)V

    .line 75
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const/4 v0, 0x1

    .line 77
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const v1, 0x30019

    .line 75
    invoke-virtual {p1, v1, v0}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    return-void
.end method
