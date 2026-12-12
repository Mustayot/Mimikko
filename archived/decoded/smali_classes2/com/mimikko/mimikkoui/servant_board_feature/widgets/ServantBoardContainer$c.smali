.class final Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer$c;
.super Ljava/lang/Object;
.source "ServantBoardContainer.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;->onFinishInflate()V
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
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    aMD = {
        "<anonymous>",
        "",
        "run"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic cLg:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer$c;->cLg:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer$c;->cLg:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantBoardContainer;->asr()V

    return-void
.end method
