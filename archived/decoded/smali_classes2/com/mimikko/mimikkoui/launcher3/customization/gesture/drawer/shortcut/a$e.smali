.class Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "ShortcutMenuAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "e"
.end annotation


# instance fields
.field final synthetic cpp:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

.field cpq:Landroid/widget/ImageView;

.field cpr:Landroid/widget/ImageView;

.field cps:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;Landroid/view/View;)V
    .locals 0

    .line 277
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cpp:Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a;

    .line 278
    invoke-direct {p0, p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 279
    sget p1, Lcom/android/launcher3/ba$j;->iv_item_shortcut:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cpq:Landroid/widget/ImageView;

    .line 280
    sget p1, Lcom/android/launcher3/ba$j;->iv_shortcut_del:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cpr:Landroid/widget/ImageView;

    .line 281
    sget p1, Lcom/android/launcher3/ba$j;->tv_shortcut_label:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a$e;->cps:Landroid/widget/TextView;

    return-void
.end method
