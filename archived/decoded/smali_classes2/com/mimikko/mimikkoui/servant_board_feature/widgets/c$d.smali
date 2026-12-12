.class final Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$d;
.super Ljava/lang/Object;
.source "ServantHistoryDialog.kt"

# interfaces
.implements Lio/reactivex/functions/Function;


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
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Function<",
        "TT;TR;>;"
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
        "\u0000\u0014\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a&\u0012\u000c\u0012\n \u0003*\u0004\u0018\u00010\u00020\u0002 \u0003*\u0012\u0012\u000c\u0012\n \u0003*\u0004\u0018\u00010\u00020\u0002\u0018\u00010\u00010\u00012\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0002\u0008\u0006"
    }
    aMD = {
        "<anonymous>",
        "",
        "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;",
        "kotlin.jvm.PlatformType",
        "it",
        "",
        "apply"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic cLv:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$d;->cLv:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 29
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$d;->hM(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final hM(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;",
            ">;"
        }
    .end annotation

    const-string v0, "it"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    const-string v0, "calendar"

    .line 72
    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p1, v0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 v0, 0x0

    const/16 v1, 0xa

    .line 73
    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    .line 74
    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 75
    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 76
    iget-object p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$d;->cLv:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldef/bel;->ft(Landroid/content/Context;)Ldef/bel;

    move-result-object p1

    const-string v0, "ServantTeaseReceiverManager.getInstance(context)"

    invoke-static {p1, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ldef/bel;->asp()Lcom/mimikko/mimikkoui/servant_service/IServantService;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 78
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$d;->cLv:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$d;->cLv:Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;->asx()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/mimikko/mimikkoui/servant_service/IServantService;->getServantRecords(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 80
    :cond_0
    invoke-static {}, Lkotlin/collections/t;->emptyList()Ljava/util/List;

    move-result-object p1

    :goto_0
    return-object p1
.end method
