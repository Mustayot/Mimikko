.class public Lcom/mimikko/schedule/view/a;
.super Landroid/app/Dialog;
.source "CustomBottomDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/schedule/view/a$a;
    }
.end annotation


# instance fields
.field private cvG:I

.field private dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

.field private dfc:Lcom/mimikko/schedule/view/a$a;

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 35
    sget v0, Lcom/mimikko/schedule/c$n;->CustomDialogTheme:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 36
    iput-object p1, p0, Lcom/mimikko/schedule/view/a;->mContext:Landroid/content/Context;

    .line 37
    invoke-static {}, Ldef/bja;->auY()Ldef/bja;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bja;->getSkinThemeColor()I

    move-result p1

    iput p1, p0, Lcom/mimikko/schedule/view/a;->cvG:I

    return-void
.end method

.method private synthetic cr(Landroid/view/View;)V
    .locals 0

    .line 49
    iget-object p1, p0, Lcom/mimikko/schedule/view/a;->dfc:Lcom/mimikko/schedule/view/a$a;

    invoke-interface {p1}, Lcom/mimikko/schedule/view/a$a;->customBottomDialogOkAction()V

    return-void
.end method

.method public static synthetic lambda$VD8jayMyFeo4jPdfuayDkeEzg6U(Lcom/mimikko/schedule/view/a;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/mimikko/schedule/view/a;->cr(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/schedule/view/a$a;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/mimikko/schedule/view/a;->dfc:Lcom/mimikko/schedule/view/a$a;

    return-void
.end method

.method public cq(Landroid/view/View;)V
    .locals 3

    .line 45
    iget-object v0, p0, Lcom/mimikko/schedule/view/a;->mContext:Landroid/content/Context;

    sget v1, Lcom/mimikko/schedule/c$l;->view_dialog_bottom_outter:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 46
    sget v1, Lcom/mimikko/schedule/c$i;->schedule_edit_ex_item:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/mimikko/common/ui/settinglist/ListItem;

    iput-object v1, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    .line 47
    iget-object v1, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->getLabelTextView()Landroid/widget/TextView;

    move-result-object v1

    iget v2, p0, Lcom/mimikko/schedule/view/a;->cvG:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 48
    iget-object v1, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v1

    iget v2, p0, Lcom/mimikko/schedule/view/a;->cvG:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 49
    iget-object v1, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mimikko/schedule/view/-$$Lambda$a$VD8jayMyFeo4jPdfuayDkeEzg6U;

    invoke-direct {v2, p0}, Lcom/mimikko/schedule/view/-$$Lambda$a$VD8jayMyFeo4jPdfuayDkeEzg6U;-><init>(Lcom/mimikko/schedule/view/a;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    iget-object v1, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->getIconImageView()Landroid/widget/ImageView;

    move-result-object v1

    iget v2, p0, Lcom/mimikko/schedule/view/a;->cvG:I

    invoke-static {v1, v2}, Ldef/bhs;->a(Landroid/widget/ImageView;I)V

    .line 51
    iget-object v1, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v1}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v2, 0x0

    .line 52
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 53
    iget-object v2, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v2}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    .line 56
    iget-object v2, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v2}, Lcom/mimikko/common/ui/settinglist/ListItem;->getContentTextView()Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 57
    sget v1, Lcom/mimikko/schedule/c$i;->schedule_custom_view:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 58
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 59
    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 60
    invoke-virtual {p0, v0}, Lcom/mimikko/schedule/view/a;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public d(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 64
    iget-object v0, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setIcon(I)V

    .line 65
    iget-object p1, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p1, p2}, Lcom/mimikko/common/ui/settinglist/ListItem;->setLabel(Ljava/lang/String;)V

    .line 66
    iget-object p1, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {p1, p3}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    return-void
.end method

.method public jg(Ljava/lang/String;)V
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/mimikko/schedule/view/a;->dfb:Lcom/mimikko/common/ui/settinglist/ListItem;

    invoke-virtual {v0, p1}, Lcom/mimikko/common/ui/settinglist/ListItem;->setContent(Ljava/lang/String;)V

    return-void
.end method

.method public show()V
    .locals 3

    .line 75
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    .line 76
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/a;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/16 v1, 0x50

    .line 77
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v1, -0x1

    .line 78
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    .line 79
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 80
    iget-object v1, p0, Lcom/mimikko/schedule/view/a;->mContext:Landroid/content/Context;

    const/high16 v2, 0x43960000    # 300.0f

    invoke-static {v1, v2}, Ldef/bgt;->dip2px(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 81
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/a;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 82
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/a;->getWindow()Landroid/view/Window;

    move-result-object v1

    sget v2, Lcom/mimikko/schedule/c$n;->CustomWindowAnim:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->setWindowAnimations(I)V

    .line 83
    invoke-virtual {p0}, Lcom/mimikko/schedule/view/a;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method
