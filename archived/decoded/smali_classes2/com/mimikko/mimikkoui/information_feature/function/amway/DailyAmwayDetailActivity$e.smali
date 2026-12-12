.class final Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$e;
.super Ljava/lang/Object;
.source "DailyAmwayDetailActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->kZ(I)V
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
.field final synthetic chX:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$e;->chX:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$e;->chX:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Ldef/axz;->y(Landroid/app/Activity;)Z

    .line 106
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$e;->chX:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->c(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$e$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$e$1;-><init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$e;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
