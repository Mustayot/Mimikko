.class final Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$g;
.super Ljava/lang/Object;
.source "DailyAmwayListActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->abY()V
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
.field final synthetic cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$g;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$g;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0}, Ldef/axz;->A(Landroid/app/Activity;)V

    return-void
.end method
