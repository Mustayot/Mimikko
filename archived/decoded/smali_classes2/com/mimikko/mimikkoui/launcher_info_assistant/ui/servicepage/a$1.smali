.class Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$1;
.super Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;
.source "ServiceCardAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->getLayoutManager()Landroid/support/v7/widget/RecyclerView$LayoutManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cwD:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$1;->cwD:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-direct {p0}, Landroid/support/v7/widget/GridLayoutManager$SpanSizeLookup;-><init>()V

    return-void
.end method


# virtual methods
.method public getSpanSize(I)I
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$1;->cwD:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-virtual {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->lZ(I)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    move-result-object p1

    if-nez p1, :cond_0

    .line 188
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$1;->cwD:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;)I

    move-result p1

    return p1

    .line 190
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a$1;->cwD:Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/a;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)I

    move-result p1

    return p1
.end method
