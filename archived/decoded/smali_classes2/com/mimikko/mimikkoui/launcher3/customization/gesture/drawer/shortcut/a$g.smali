.class Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$g;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "ShortcutMenuAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "g"
.end annotation


# instance fields
.field final synthetic cpp:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

.field cpq:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;)V
    .locals 0

    .line 301
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$g;->cpp:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    .line 302
    invoke-direct {p0, p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 303
    sget p1, Lcom/android/launcher3/ba$j;->iv_item_shortcut:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$g;->cpq:Landroid/widget/ImageView;

    return-void
.end method
