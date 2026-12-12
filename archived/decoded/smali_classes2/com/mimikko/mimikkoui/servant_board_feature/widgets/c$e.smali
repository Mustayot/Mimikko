.class final Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$e;
.super Ljava/lang/Object;
.source "ServantHistoryDialog.kt"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->asy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Consumer<",
        "Ljava/util/List<",
        "+",
        "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;",
        ">;>;"
    }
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
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012*\u0010\u0002\u001a&\u0012\u000c\u0012\n \u0005*\u0004\u0018\u00010\u00040\u0004 \u0005*\u0012\u0012\u000c\u0012\n \u0005*\u0004\u0018\u00010\u00040\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0006"
    }
    aMD = {
        "<anonymous>",
        "",
        "list",
        "",
        "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;",
        "kotlin.jvm.PlatformType",
        "accept"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic cLv:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$e;->cLv:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic accept(Ljava/lang/Object;)V
    .locals 0

    .line 29
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$e;->bg(Ljava/util/List;)V

    return-void
.end method

.method public final bg(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;",
            ">;)V"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$e;->cLv:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->a(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;)Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;

    move-result-object v0

    check-cast p1, Ljava/util/Collection;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->addAll(Ljava/util/Collection;)V

    const-string p1, "ServantHistoryDialog#requestData"

    .line 87
    invoke-static {p1}, Ldef/bhr;->end(Ljava/lang/String;)V

    return-void
.end method
