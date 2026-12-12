.class final Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b$a;
.super Ljava/lang/Object;
.source "DailyAmwayDetailActivity.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b;->downloadPicture(Ljava/lang/String;)V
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
.field final synthetic chU:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

.field final synthetic chV:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b$a;->chU:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b$a;->chV:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b$a;->chU:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity$b$a;->chV:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;->a(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayDetailActivity;Ljava/lang/String;)V

    return-void
.end method
