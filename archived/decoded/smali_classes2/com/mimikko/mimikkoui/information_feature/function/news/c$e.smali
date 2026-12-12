.class final Lcom/mimikko/mimikkoui/information_feature/function/news/c$e;
.super Ljava/lang/Object;
.source "SelectedNewsFragment.kt"

# interfaces
.implements Lcom/chad/library/adapter/base/BaseQuickAdapter$RequestLoadMoreListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Landroid/view/View;Landroid/os/Bundle;)V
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
        "onLoadMoreRequested"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news/c;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$e;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLoadMoreRequested()V
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/c$e;->cjb:Lcom/mimikko/mimikkoui/information_feature/function/news/c;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mimikko/mimikkoui/information_feature/function/news/c;->a(Lcom/mimikko/mimikkoui/information_feature/function/news/c;Z)V

    return-void
.end method
