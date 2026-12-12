.class final Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$c;
.super Ljava/lang/Object;
.source "NewsDetailActivity.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->abY()V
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    aMD = {
        "<anonymous>",
        "",
        "it",
        "Landroid/view/View;",
        "kotlin.jvm.PlatformType",
        "onClick"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic ciX:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$c;->ciX:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 33
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity$c;->ciX:Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;

    const-string v0, "share()"

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity;->iW(Ljava/lang/String;)V

    return-void
.end method
