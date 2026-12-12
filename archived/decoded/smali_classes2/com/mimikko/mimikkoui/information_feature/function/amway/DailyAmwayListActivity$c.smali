.class final Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$c;
.super Ljava/lang/Object;
.source "DailyAmwayListActivity.kt"

# interfaces
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;->acf()V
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
        "\u0000$\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u000128\u0010\u0002\u001a4\u0012\u000c\u0012\n \u0005*\u0004\u0018\u00010\u00040\u0004\u0012\u000c\u0012\n \u0005*\u0004\u0018\u00010\u00060\u0006 \u0005*\u000f\u0012\u0002\u0008\u0003\u0012\u0002\u0008\u0003\u0018\u00010\u0003\u00a8\u0006\u00010\u0003\u00a8\u0006\u00012\u000e\u0010\u0007\u001a\n \u0005*\u0004\u0018\u00010\u00080\u00082\u0006\u0010\t\u001a\u00020\nH\n\u00a2\u0006\u0002\u0008\u000b"
    }
    aMD = {
        "<anonymous>",
        "",
        "adapter",
        "Lcom/chad/library/adapter/base/BaseQuickAdapter;",
        "",
        "kotlin.jvm.PlatformType",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        "view",
        "Landroid/view/View;",
        "position",
        "",
        "onItemChildClick"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$c;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemChildClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
            "Ljava/lang/Object;",
            "Lcom/chad/library/adapter/base/BaseViewHolder;",
            ">;",
            "Landroid/view/View;",
            "I)V"
        }
    .end annotation

    const-string v0, "view"

    .line 110
    invoke-static {p2, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->item_amway_icon_wrapper:I

    if-ne p2, v0, :cond_1

    const-string p2, "adapter"

    .line 111
    invoke-static {p1, p2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;

    .line 113
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\n                {\"title\":\""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->getTitle()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\",\"description\":\""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->getDescription()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\",\"pictureUrl\":\""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->ahn()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\",\"type\":2,\"id\":\""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->getDayRecommendId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\"}\n            "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 115
    invoke-static {p1}, Lkotlin/text/p;->nr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "DailyAmwayListActivity"

    .line 116
    invoke-static {p2, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    sget-object p2, Lcom/mimikko/mimikkoui/information_feature/d;->chQ:Lcom/mimikko/mimikkoui/information_feature/d;

    iget-object p3, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$c;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    check-cast p3, Landroid/content/Context;

    invoke-virtual {p2, p1, p3}, Lcom/mimikko/mimikkoui/information_feature/d;->c(Ljava/lang/String;Landroid/content/Context;)V

    goto :goto_0

    .line 111
    :cond_0
    new-instance p1, Lkotlin/an;

    const-string p2, "null cannot be cast to non-null type com.mimikko.mimikkoui.information_feature.function.amway.SimpleDailyAmwayModel.SimpleAmwayItem"

    invoke-direct {p1, p2}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    const-string p2, "adapter"

    .line 119
    invoke-static {p1, p2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getData()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;

    .line 120
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p2

    const-string p3, "/information/dailyAmwayDetail"

    invoke-virtual {p2, p3}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p2

    const-string p3, "key_amwayid"

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->getDayRecommendId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity$c;->cig:Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayListActivity;

    check-cast p2, Landroid/content/Context;

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    :goto_0
    return-void

    .line 119
    :cond_2
    new-instance p1, Lkotlin/an;

    const-string p2, "null cannot be cast to non-null type com.mimikko.mimikkoui.information_feature.function.amway.SimpleDailyAmwayModel.SimpleAmwayItem"

    invoke-direct {p1, p2}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw p1
.end method
