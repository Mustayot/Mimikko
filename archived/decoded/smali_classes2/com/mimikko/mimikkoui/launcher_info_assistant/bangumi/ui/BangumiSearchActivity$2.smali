.class Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;
.super Ljava/lang/Object;
.source "BangumiSearchActivity.java"

# interfaces
.implements Lcom/mimikko/common/ui/search_history/SearchHistoryView$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->anh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public XO()V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->e(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->c(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public eB(Ljava/lang/String;)V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 199
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 200
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->b(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)V

    return-void
.end method

.method public eC(Ljava/lang/String;)V
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->c(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 206
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->d(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)Lcom/mimikko/common/ui/search_history/SearchHistoryView;

    move-result-object p1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity$2;->cvR:Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;

    invoke-static {v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;->c(Lcom/mimikko/mimikkoui/launcher_info_assistant/bangumi/ui/BangumiSearchActivity;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/common/ui/search_history/SearchHistoryView;->setHistory(Ljava/util/List;)V

    return-void
.end method
