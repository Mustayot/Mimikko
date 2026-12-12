.class final Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView$h;
.super Ljava/lang/Object;
.source "DailySuggestionsView.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->onFinishInflate()V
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
.field final synthetic this$0:Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;)V
    .locals 0

    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView$h;->this$0:Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    .line 108
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView$h;->this$0:Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->aip()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 109
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView$h;->this$0:Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->a(Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;)Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->aie()V

    goto :goto_0

    .line 111
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView$h;->this$0:Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->ail()V

    .line 112
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView$h;->this$0:Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->a(Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;)Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->aid()V

    .line 113
    iget-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView$h;->this$0:Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;->a(Lcom/mimikko/mimikkoui/information_feature/widgets/DailySuggestionsView;)Lcom/mimikko/mimikkoui/information_feature/widgets/a;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/information_feature/widgets/a;->dw(Z)V

    :goto_0
    return-void
.end method
