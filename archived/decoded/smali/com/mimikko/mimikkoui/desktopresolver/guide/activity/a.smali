.class public Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;
.super Ljava/lang/Object;
.source "SetDefDskGuideController.java"


# instance fields
.field private bUp:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;->bUp:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method protected a(Landroid/view/WindowManager$LayoutParams;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    return-object p1
.end method

.method protected aaz()Landroid/view/View;
    .locals 6

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 30
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_first:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->select:I

    sget v4, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->i_mimikkoui_push:I

    sget v5, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->app_name:I

    invoke-direct {v1, v2, v3, v4, v5}, Ldef/avg;-><init>(IIII)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 31
    new-instance v1, Ldef/avg;

    sget v2, Lcom/mimikko/mimikkoui/desktopresolver/d$b;->mimikkoui_resolver_guide_step_second:I

    sget v3, Lcom/mimikko/mimikkoui/desktopresolver/d$e;->mimikko_default_set_select_back:I

    invoke-direct {v1, v2, v3}, Ldef/avg;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 32
    new-instance v1, Ldef/avh;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;->bUp:Landroid/app/Activity;

    invoke-direct {v1, v2}, Ldef/avh;-><init>(Landroid/content/Context;)V

    .line 33
    invoke-virtual {v1, v0}, Ldef/avh;->s(Ljava/util/ArrayList;)V

    .line 34
    invoke-virtual {v1}, Ldef/avh;->aaz()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected getGravity()I
    .locals 1

    const/16 v0, 0x33

    return v0
.end method
