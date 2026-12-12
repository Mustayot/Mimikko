.class public Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/SetDefDskGuideActivity;
.super Landroid/app/Activity;
.source "SetDefDskGuideActivity.java"


# instance fields
.field private bUo:Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private a(Landroid/view/Window;)V
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/SetDefDskGuideActivity;->bUo:Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;->getGravity()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setGravity(I)V

    return-void
.end method

.method private aaE()Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;
    .locals 1

    .line 22
    invoke-static {p0}, Ldef/avp;->cQ(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 23
    new-instance v0, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;-><init>(Landroid/app/Activity;)V

    return-object v0

    .line 25
    :cond_0
    new-instance v0, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method

.method private b(Landroid/view/Window;)V
    .locals 2

    .line 33
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 34
    iget-object v1, p0, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/SetDefDskGuideActivity;->bUo:Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;

    invoke-virtual {v1, v0}, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;->a(Landroid/view/WindowManager$LayoutParams;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 39
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 41
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/SetDefDskGuideActivity;->aaE()Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/SetDefDskGuideActivity;->bUo:Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;

    .line 42
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/SetDefDskGuideActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 43
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/SetDefDskGuideActivity;->a(Landroid/view/Window;)V

    .line 44
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/SetDefDskGuideActivity;->b(Landroid/view/Window;)V

    .line 45
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/SetDefDskGuideActivity;->bUo:Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/a;->aaz()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/desktopresolver/guide/activity/SetDefDskGuideActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method
