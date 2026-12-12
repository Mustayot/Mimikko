.class public Ldef/ayu;
.super Ljava/lang/Object;
.source "BottomPanelPresenter.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;
.implements Ldef/ayv;


# static fields
.field private static final crA:I = 0x3

.field public static final crB:I = 0x0

.field public static final crC:I = 0x1

.field public static final crD:I = 0x2

.field public static final crE:I = 0x3

.field public static final crF:I = 0x4

.field public static final crG:I = 0x6

.field public static final crH:I = 0x7

.field public static final crI:I = 0x8

.field public static final crJ:I = 0xb

.field public static final crK:I = 0x9

.field public static final crL:I = 0xa

.field private static final crz:I = 0x6


# instance fields
.field private context:Landroid/content/Context;

.field private crM:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

.field private crN:Z

.field private crO:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;

.field private crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;)V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Ldef/ayu;->crN:Z

    .line 163
    new-instance v0, Ldef/ayu$1;

    invoke-direct {v0, p0}, Ldef/ayu$1;-><init>(Ldef/ayu;)V

    iput-object v0, p0, Ldef/ayu;->crO:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;

    .line 51
    iput-object p1, p0, Ldef/ayu;->context:Landroid/content/Context;

    .line 52
    iput-object p2, p0, Ldef/ayu;->crM:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

    return-void
.end method

.method static synthetic a(Ldef/ayu;)Lcom/mimikko/mimikkoui/launcher3/customization/a;
    .locals 0

    .line 26
    iget-object p0, p0, Ldef/ayu;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    return-object p0
.end method

.method private alP()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;",
            ">;"
        }
    .end annotation

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 108
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;

    sget v2, Lcom/android/launcher3/ba$q;->bottom_panel_widgets:I

    .line 109
    invoke-direct {p0, v2}, Ldef/ayu;->lN(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$h;->ic_entry_widget:I

    const/4 v4, 0x2

    const/4 v5, 0x1

    invoke-direct {v1, v2, v3, v5, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;-><init>(Ljava/lang/String;III)V

    .line 112
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;

    sget v2, Lcom/android/launcher3/ba$q;->bottom_panel_desktop_setting:I

    .line 115
    invoke-direct {p0, v2}, Ldef/ayu;->lN(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$h;->ic_entry_desktop_setting:I

    const/4 v5, 0x3

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;-><init>(Ljava/lang/String;III)V

    .line 118
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;

    sget v2, Lcom/android/launcher3/ba$q;->bottom_panel_sign:I

    .line 122
    invoke-direct {p0, v2}, Ldef/ayu;->lN(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$h;->ic_entry_sign:I

    const/4 v4, 0x4

    invoke-direct {v1, v2, v3, v5, v4}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;-><init>(Ljava/lang/String;III)V

    .line 125
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;

    sget v2, Lcom/android/launcher3/ba$q;->bottom_panel_hide_apps:I

    .line 129
    invoke-direct {p0, v2}, Ldef/ayu;->lN(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$h;->ic_bottom_panel_entry_hide_apps:I

    const/16 v5, 0xb

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;-><init>(Ljava/lang/String;III)V

    .line 132
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;

    sget v2, Lcom/android/launcher3/ba$q;->bottom_panel_system_setting:I

    .line 136
    invoke-direct {p0, v2}, Ldef/ayu;->lN(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$h;->ic_system_setting_26dp:I

    const/4 v4, 0x5

    const/16 v5, 0x8

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;-><init>(Ljava/lang/String;III)V

    .line 139
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    new-instance v1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;

    sget v2, Lcom/android/launcher3/ba$q;->bottom_panel_help:I

    .line 142
    invoke-direct {p0, v2}, Ldef/ayu;->lN(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/android/launcher3/ba$h;->ic_top_menu_help_26dp:I

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;-><init>(Ljava/lang/String;III)V

    .line 145
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private alQ()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/c;",
            ">;"
        }
    .end annotation

    .line 159
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Not implement !"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private alR()Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;
    .locals 3

    .line 174
    new-instance v0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;

    iget-object v1, p0, Ldef/ayu;->context:Landroid/content/Context;

    .line 175
    invoke-direct {p0}, Ldef/ayu;->alP()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v1, p0, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel$a;Ljava/util/List;)V

    .line 176
    iget-object v1, p0, Ldef/ayu;->crO:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;

    invoke-virtual {v0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->a(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b$a;)V

    const/4 v1, 0x3

    const/4 v2, 0x6

    .line 177
    invoke-virtual {v0, v1, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/b;->bx(II)V

    return-object v0
.end method

.method private lN(I)Ljava/lang/String;
    .locals 1

    .line 153
    iget-object v0, p0, Ldef/ayu;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V
    .locals 1

    .line 57
    iput-object p1, p0, Ldef/ayu;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 60
    iget-object p1, p0, Ldef/ayu;->crM:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;

    invoke-direct {p0}, Ldef/ayu;->alR()Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/a;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/CellBottomPanel;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    return-void
.end method

.method public by(II)V
    .locals 0

    return-void
.end method

.method public t(Landroid/view/View;I)V
    .locals 2

    const/4 v0, 0x1

    const v1, 0x30011

    packed-switch p2, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 97
    :pswitch_1
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string p2, "/apphider/password"

    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object p2, p0, Ldef/ayu;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 98
    invoke-interface {p2}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 94
    :pswitch_2
    iget-object p1, p0, Ldef/ayu;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.SETTINGS"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 84
    :pswitch_3
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const/16 p2, 0x10

    .line 85
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 84
    invoke-virtual {p1, v1, p2}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 86
    iget-object p1, p0, Ldef/ayu;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->dA(Z)V

    goto :goto_0

    .line 89
    :pswitch_4
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const/4 p2, 0x4

    .line 90
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 89
    invoke-virtual {p1, v1, p2}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    .line 91
    iget-object p1, p0, Ldef/ayu;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->dA(Z)V

    goto :goto_0

    .line 81
    :pswitch_5
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string p2, "/checkin/sign"

    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object p2, p0, Ldef/ayu;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 78
    :pswitch_6
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string p2, "/launcher_settings/main"

    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object p2, p0, Ldef/ayu;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    goto :goto_0

    .line 75
    :pswitch_7
    iget-object p2, p0, Ldef/ayu;->crk:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-interface {p2, p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->onClickAddWidgetButton(Landroid/view/View;)V

    goto :goto_0

    .line 72
    :pswitch_8
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object p1

    const-string p2, "/launcher_settings/help/main"

    invoke-virtual {p1, p2}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p1

    iget-object p2, p0, Ldef/ayu;->context:Landroid/content/Context;

    invoke-virtual {p1, p2}, Ldef/att;->cn(Landroid/content/Context;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
