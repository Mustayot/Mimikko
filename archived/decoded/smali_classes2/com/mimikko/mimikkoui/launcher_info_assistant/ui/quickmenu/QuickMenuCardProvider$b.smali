.class Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;
.super Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;
.source "QuickMenuCardProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "b"
.end annotation


# instance fields
.field private cwx:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 156
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;-><init>(Landroid/view/View;)V

    .line 157
    sget v0, Ldef/bak$i;->icon_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;->cwx:Landroid/widget/TextView;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;)Landroid/widget/TextView;
    .locals 0

    .line 152
    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;->cwx:Landroid/widget/TextView;

    return-object p0
.end method
