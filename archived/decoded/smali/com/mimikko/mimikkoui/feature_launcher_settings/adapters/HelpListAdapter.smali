.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;
.super Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;
.source "HelpListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter<",
        "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    .line 13
    invoke-direct {p0, v0}, Lcom/mimikko/mimikkoui/ui_toolkit_library/adapter/BaseRecyclerAdapter;-><init>(Ljava/util/List;)V

    .line 16
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter$1;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->setMultiTypeDelegate(Lcom/chad/library/adapter/base/util/MultiTypeDelegate;)V

    .line 22
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->getMultiTypeDelegate()Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->preference_category:I

    const/4 v2, 0x3

    invoke-virtual {v0, v2, v1}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;->registerItemType(II)Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    .line 24
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->getMultiTypeDelegate()Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->item_help_list:I

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;->registerItemType(II)Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    .line 26
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->getMultiTypeDelegate()Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->item_help_list:I

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Lcom/chad/library/adapter/base/util/MultiTypeDelegate;->registerItemType(II)Lcom/chad/library/adapter/base/util/MultiTypeDelegate;

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 36
    :cond_0
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->title:I

    iget-object p2, p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;->title:Ljava/lang/String;

    invoke-virtual {p1, v0, p2}, Lcom/chad/library/adapter/base/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 9
    check-cast p2, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/HelpListAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HelpItemModel;)V

    return-void
.end method
