.class final Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "ServantHistoryDialog.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;",
        ">;"
    }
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
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0003J\u0018\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0002H\u0014R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u001a\u0010\u0008\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0013"
    }
    aMD = {
        "Lcom/mimikko/mimikkoui/servant_board_feature/widgets/ServantHistoryDialog$RecordHistoryAdapter;",
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;",
        "Lcom/mimikko/mimikkoui/servant_service/ServantRecord;",
        "()V",
        "simpleFormat",
        "Ljava/text/SimpleDateFormat;",
        "getSimpleFormat",
        "()Ljava/text/SimpleDateFormat;",
        "textColor",
        "",
        "getTextColor",
        "()I",
        "setTextColor",
        "(I)V",
        "convert",
        "",
        "helper",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        "item",
        "servant_board_feature_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private final cLu:Ljava/text/SimpleDateFormat;
    .annotation build Ldef/cka;
    .end annotation
.end field

.field private textColor:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 157
    sget v0, Ldef/bej$l;->item_servant_history:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 160
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->cLu:Ljava/text/SimpleDateFormat;

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/servant_service/ServantRecord;)V
    .locals 5
    .param p1    # Lcom/chad/library/adapter/base/BaseViewHolder;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Lcom/mimikko/mimikkoui/servant_service/ServantRecord;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "helper"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    sget v0, Ldef/bej$i;->servant_name:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->mContext:Landroid/content/Context;

    iget-object v2, p2, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;->servantId:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/mimikko/mimikkoui/servant_library/utils/b;->P(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    .line 164
    sget v0, Ldef/bej$i;->record_time:I

    iget-object v1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->cLu:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    iget-wide v3, p2, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;->recordTime:J

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    .line 165
    sget v0, Ldef/bej$i;->servant_dialog_content:I

    iget-object p2, p2, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;->servantWord:Ljava/lang/String;

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    .line 166
    sget p2, Ldef/bej$i;->servant_name:I

    iget v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->textColor:I

    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    .line 167
    sget p2, Ldef/bej$i;->record_time:I

    iget v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->textColor:I

    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object p1

    .line 168
    sget p2, Ldef/bej$i;->servant_dialog_content:I

    iget v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->textColor:I

    invoke-virtual {p1, p2, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->setTextColor(II)Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method

.method public final asz()Ljava/text/SimpleDateFormat;
    .locals 1
    .annotation build Ldef/cka;
    .end annotation

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->cLu:Ljava/text/SimpleDateFormat;

    return-object v0
.end method

.method public synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 157
    check-cast p2, Lcom/mimikko/mimikkoui/servant_service/ServantRecord;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/servant_service/ServantRecord;)V

    return-void
.end method

.method public final getTextColor()I
    .locals 1

    .line 158
    iget v0, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->textColor:I

    return v0
.end method

.method public final setTextColor(I)V
    .locals 0

    .line 158
    iput p1, p0, Lcom/mimikko/mimikkoui/servant_board_feature/widgets/c$b;->textColor:I

    return-void
.end method
