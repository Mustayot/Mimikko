.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "DockAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field private cax:Landroid/widget/ImageView;

.field private cay:Landroid/widget/CheckBox;

.field final synthetic caz:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;Landroid/view/View;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;->caz:Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b;

    .line 99
    invoke-direct {p0, p2}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 100
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->iv_item:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;->cax:Landroid/widget/ImageView;

    .line 101
    sget p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->cb_item:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;->cay:Landroid/widget/CheckBox;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;)Landroid/widget/ImageView;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;->cax:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;)Landroid/widget/CheckBox;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/b$a;->cay:Landroid/widget/CheckBox;

    return-object p0
.end method
