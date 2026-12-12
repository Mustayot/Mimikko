.class final Lcom/mimikko/mimikkoui/information_feature/widgets/a$c;
.super Ljava/lang/Object;
.source "DailySuggestionsPresenter.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/widgets/a;->aif()V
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
.field final synthetic cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/widgets/a;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$c;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$c;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->refresh()V

    .line 222
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$c;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->aih()Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->ail()V

    .line 223
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/a$c;->cjD:Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->dw(Z)V

    return-void
.end method
