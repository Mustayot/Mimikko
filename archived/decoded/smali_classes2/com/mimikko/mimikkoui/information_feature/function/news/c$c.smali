.class final Lcom/mimikko/mimikkoui/information_feature/function/news/c$c;
.super Ljava/lang/Object;
.source "SelectedNewsFragment.kt"

# interfaces
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/c;->ahD()V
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
        "onItemClick"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$c;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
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

    .line 78
    iget-object p2, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$c;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    .line 79
    invoke-virtual {p1, p3}, Lcom/chad/library/adapter/base/BaseQuickAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    check-cast p1, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;

    .line 80
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p3

    const-string v0, "/information/detail"

    invoke-virtual {p3, v0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p3

    const-string v0, "key_newsid"

    .line 81
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/beans/NewsModel$NewsItemModel;->getNewsId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, v0, p1}, Ldef/att;->Q(Ljava/lang/String;Ljava/lang/String;)Ldef/att;

    move-result-object p1

    .line 82
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void

    .line 79
    :cond_0
    new-instance p1, Lkotlin/an;

    const-string p2, "null cannot be cast to non-null type com.mimikko.mimikkoui.information_feature.beans.NewsModel.NewsItemModel"

    invoke-direct {p1, p2}, Lkotlin/an;-><init>(Ljava/lang/String;)V

    throw p1
.end method
