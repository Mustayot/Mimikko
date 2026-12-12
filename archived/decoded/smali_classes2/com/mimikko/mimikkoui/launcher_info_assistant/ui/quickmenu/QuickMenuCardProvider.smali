.class public Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;
.super Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/BaseServiceCardProvider;
.source "QuickMenuCardProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;,
        Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "QuickMenuCardProvider"

.field public static final cwr:I = 0x0

.field public static final cws:I = 0x1

.field public static final cwt:I = 0x2

.field public static final cwu:I = 0x3

.field public static final cwv:I = 0x4


# instance fields
.field private chM:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/BaseServiceCardProvider;-><init>()V

    return-void
.end method

.method private a(Landroid/content/Context;IIIILjava/lang/String;Z)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;
    .locals 10
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .param p4    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param
    .param p5    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param

    move-object v0, p1

    move v1, p4

    .line 60
    invoke-virtual {p1, p4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 61
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Ldef/bak$o;->service_card_quick_menu_title:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 63
    new-instance v9, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->getType()I

    move-result v1

    move v2, p5

    .line 64
    invoke-virtual {p1, p5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object v0, v9

    move v2, p2

    move v3, p3

    move-object/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;-><init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v9
.end method

.method private static synthetic a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    .line 123
    iget-boolean p2, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;->cww:Z

    if-eqz p2, :cond_0

    const p2, 0x10008000

    goto :goto_0

    :cond_0
    const/4 p2, -0x1

    .line 126
    :goto_0
    invoke-static {}, Ldef/atr;->XL()Ldef/atr;

    move-result-object v0

    iget-object p0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;->path:Ljava/lang/String;

    .line 127
    invoke-virtual {v0, p0}, Ldef/atr;->eA(Ljava/lang/String;)Ldef/att;

    move-result-object p0

    .line 128
    invoke-virtual {p0, p2}, Ldef/att;->jm(I)Ldef/att;

    move-result-object p0

    sget p2, Ldef/bak$a;->activity_open_enter:I

    sget v0, Ldef/bak$a;->activity_open_exit:I

    .line 129
    invoke-virtual {p0, p2, v0}, Ldef/att;->bh(II)Ldef/att;

    move-result-object p0

    .line 130
    invoke-virtual {p0, p1}, Ldef/att;->cn(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic lambda$NoLLF1gBBATBhUty8dEp86oakUk(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;Landroid/content/Context;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)V
    .locals 4

    const-string v0, "QuickMenuCardProvider"

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bindCardView: title="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    iget-object v0, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;->cyh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 116
    move-object v1, p1

    check-cast v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;

    .line 117
    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;)Landroid/widget/TextView;

    move-result-object v2

    iget-object v3, p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    invoke-static {v1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;->a(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;)Landroid/widget/TextView;

    move-result-object v1

    iget v2, p2, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;->iconResId:I

    .line 119
    invoke-static {v0, v2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const/4 v3, 0x0

    .line 118
    invoke-virtual {v1, v2, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 120
    check-cast p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;

    .line 121
    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;->cyh:Landroid/view/View;

    new-instance v1, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/-$$Lambda$QuickMenuCardProvider$NoLLF1gBBATBhUty8dEp86oakUk;

    invoke-direct {v1, p2, v0}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/-$$Lambda$QuickMenuCardProvider$NoLLF1gBBATBhUty8dEp86oakUk;-><init>(Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$a;Landroid/content/Context;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public c(Landroid/content/Context;Landroid/view/ViewGroup;)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/c;
    .locals 2

    .line 106
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Ldef/bak$l;->item_service_card_quick_menu:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string p2, "QuickMenuCardProvider"

    const-string v0, "createCardView: "

    .line 108
    invoke-static {p2, v0}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    new-instance p2, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;

    invoke-direct {p2, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider$b;-><init>(Landroid/view/View;)V

    return-object p2
.end method

.method public eg(Landroid/content/Context;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;",
            ">;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->chM:Ljava/util/List;

    if-nez v0, :cond_0

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->chM:Ljava/util/List;

    .line 71
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->chM:Ljava/util/List;

    const/4 v3, 0x0

    sget v4, Ldef/bak$h;->ic_card_entry_news:I

    sget v5, Ldef/bak$o;->service_card_quick_menu_news:I

    sget v6, Ldef/bak$o;->service_card_quick_menu_news_desc:I

    const-string v7, "/information/newscenter"

    const/4 v8, 0x1

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v8}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->a(Landroid/content/Context;IIIILjava/lang/String;Z)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->chM:Ljava/util/List;

    const/4 v3, 0x1

    sget v4, Ldef/bak$h;->ic_card_entry_wallpaper:I

    sget v5, Ldef/bak$o;->service_card_quick_menu_wallpaper:I

    sget v6, Ldef/bak$o;->service_card_quick_menu_wallpaper_desc:I

    const-string v7, "/wallpaper/main"

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->a(Landroid/content/Context;IIIILjava/lang/String;Z)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->chM:Ljava/util/List;

    const/4 v3, 0x2

    sget v4, Ldef/bak$h;->ic_card_entry_bangumi:I

    sget v5, Ldef/bak$o;->service_card_quick_menu_bangumi:I

    sget v6, Ldef/bak$o;->service_card_quick_menu_bangumi_desc:I

    const-string v7, "/bangumi/main"

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->a(Landroid/content/Context;IIIILjava/lang/String;Z)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->chM:Ljava/util/List;

    const/4 v3, 0x3

    sget v4, Ldef/bak$h;->ic_card_entry_schedule:I

    sget v5, Ldef/bak$o;->service_card_quick_menu_schedule:I

    sget v6, Ldef/bak$o;->service_card_quick_menu_schedule_desc:I

    const-string v7, "/schedule/alltasks"

    const/4 v8, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->a(Landroid/content/Context;IIIILjava/lang/String;Z)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 91
    sget-boolean v0, Ldef/ath;->bJu:Z

    if-eqz v0, :cond_0

    .line 92
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->chM:Ljava/util/List;

    const/4 v3, 0x4

    sget v4, Ldef/bak$h;->ic_card_entry_game_news:I

    sget v5, Ldef/bak$o;->service_card_quick_menu_game_news:I

    sget v6, Ldef/bak$o;->service_card_quick_menu_game_news_desc:I

    const-string v7, "/information/games"

    const/4 v8, 0x1

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v8}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->a(Landroid/content/Context;IIIILjava/lang/String;Z)Lcom/mimikko/mimikkoui/launcher_info_assistent/providers/b;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider;->chM:Ljava/util/List;

    return-object p1
.end method

.method public getSpanCount()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public getType()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method
