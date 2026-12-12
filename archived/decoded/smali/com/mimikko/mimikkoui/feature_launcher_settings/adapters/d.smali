.class public Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;
.super Landroid/widget/BaseAdapter;
.source "HomeWifiListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;
    }
.end annotation


# instance fields
.field private caC:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Ljava/util/List;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->caC:Ljava/util/List;

    .line 33
    iput-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->context:Landroid/content/Context;

    return-void
.end method

.method private a(Landroid/widget/RadioButton;)V
    .locals 4

    .line 96
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bja;->avd()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_rbtn_state_unselected:I

    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-static {v0, v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v0

    .line 98
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$h;->ic_rbtn_state_selected:I

    iget-object v3, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/support/graphics/drawable/VectorDrawableCompat;->create(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/support/graphics/drawable/VectorDrawableCompat;

    move-result-object v1

    .line 99
    iget-object v2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$f;->colorBlueTint_custom:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->setTint(I)V

    .line 100
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object v2

    invoke-virtual {v2}, Ldef/bja;->getSkinThemeColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/support/graphics/drawable/VectorDrawableCompat;->setTint(I)V

    .line 101
    invoke-static {v0, v1}, Ldef/bgu;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    .line 102
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->caC:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->caC:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->caC:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    const/4 p3, 0x0

    if-nez p2, :cond_0

    .line 56
    iget-object p2, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->context:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$l;->item_home_wifi:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 57
    new-instance v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;-><init>(Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;)V

    .line 58
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->item_home_wifi_name:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caD:Landroid/widget/TextView;

    .line 59
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->item_home_wifi_signal_1:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caE:Landroid/widget/ImageView;

    .line 60
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->item_home_wifi_signal_2:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caF:Landroid/widget/ImageView;

    .line 61
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->item_home_wifi_signal_3:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caG:Landroid/widget/ImageView;

    .line 62
    sget v1, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$i;->item_home_wifi_radio:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RadioButton;

    iput-object v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caH:Landroid/widget/RadioButton;

    .line 63
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 65
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;

    .line 67
    :goto_0
    iget-object v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caH:Landroid/widget/RadioButton;

    invoke-direct {p0, v1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->a(Landroid/widget/RadioButton;)V

    .line 69
    iget-object v1, p0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d;->caC:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;

    .line 71
    iget-object v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caD:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->getWifiSSID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caH:Landroid/widget/RadioButton;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->isSeleted()Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 74
    iget-object v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caE:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 75
    iget-object v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caF:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 76
    iget-object v1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caG:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 78
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/feature_launcher_settings/beans/HomeWifiBean;->getWifiRssi()I

    move-result p1

    const/16 v1, 0x64

    if-eq p1, v1, :cond_3

    const/16 v1, 0xc8

    if-eq p1, v1, :cond_2

    const/16 v1, 0x12c

    if-eq p1, v1, :cond_1

    goto :goto_1

    .line 86
    :cond_1
    iget-object p1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caE:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 83
    :cond_2
    iget-object p1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caF:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 80
    :cond_3
    iget-object p1, v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/adapters/d$a;->caG:Landroid/widget/ImageView;

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1
    return-object p2
.end method
