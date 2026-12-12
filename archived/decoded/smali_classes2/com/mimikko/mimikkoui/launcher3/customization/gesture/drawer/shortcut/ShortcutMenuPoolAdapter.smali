.class public Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;
.super Lcom/chad/library/adapter/base/BaseMultiItemQuickAdapter;
.source "ShortcutMenuPoolAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseMultiItemQuickAdapter<",
        "Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;",
        "Lcom/chad/library/adapter/base/BaseViewHolder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0}, Lcom/chad/library/adapter/base/BaseMultiItemQuickAdapter;-><init>(Ljava/util/List;)V

    .line 21
    sget v0, Lcom/android/launcher3/ba$m;->item_shortcut_menu_pool_1x1:I

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;->addItemType(II)V

    .line 22
    sget v0, Lcom/android/launcher3/ba$m;->item_shortcut_menu_pool_2x1:I

    const/4 v1, 0x2

    invoke-virtual {p0, v1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;->addItemType(II)V

    return-void
.end method


# virtual methods
.method protected a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;)V
    .locals 2

    .line 28
    sget v0, Lcom/android/launcher3/ba$j;->iv_shortcut_pool_icon:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 29
    sget v1, Lcom/android/launcher3/ba$j;->tv_shortcut_pool_label:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 30
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 31
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->getIconResId()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 32
    invoke-virtual {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;->qF()I

    move-result p1

    invoke-static {v0, p1}, Ldef/bhs;->x(Landroid/view/View;I)V

    return-void
.end method

.method protected synthetic convert(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 16
    check-cast p2, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;

    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuPoolAdapter;->a(Lcom/chad/library/adapter/base/BaseViewHolder;Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/c;)V

    return-void
.end method
