.class public Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "DailyAmwayAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;",
        ">;"
    }
.end annotation


# instance fields
.field private mColor:I

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 26
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$l;->item_daily_amway:I

    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(I)V

    .line 27
    iput-object p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->mContext:Landroid/content/Context;

    .line 28
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->avd()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 29
    sget p1, Lcom/mimikko/mimikkoui/information_feature/c$f;->white:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/mimikko/mimikkoui/information_feature/c$f;->news_date_color:I

    :goto_0
    iput p1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->mColor:I

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;)V
    .locals 3

    .line 34
    sget v0, Lcom/mimikko/mimikkoui/information_feature/c$i;->item_amway_title:I

    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/information_feature/c$i;->item_amway_date:I

    .line 35
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->aho()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldef/bgs;->ic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 36
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;->ahn()Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x50

    invoke-static {p2, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/image/c;->C(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    .line 37
    invoke-static {}, Ldef/bid;->auF()Ldef/bid;

    move-result-object v0

    iget-object v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->mContext:Landroid/content/Context;

    sget v2, Lcom/mimikko/mimikkoui/information_feature/c$i;->item_amway_bg:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p2, v2}, Ldef/bid;->a(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V

    .line 38
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$i;->item_amway_share_icon:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->mColor:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-static {p2, v0}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 39
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$i;->item_amway_bg:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    .line 40
    sget p2, Lcom/mimikko/mimikkoui/information_feature/c$i;->item_amway_icon_wrapper:I

    invoke-virtual {p1, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->addOnClickListener(I)Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 20
    check-cast p2, Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/information_feature/function/amway/DailyAmwayAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/information_feature/function/amway/a$a;)V

    return-void
.end method
