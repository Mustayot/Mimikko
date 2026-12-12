.class public Ldef/axc;
.super Landroid/app/Dialog;
.source "SimpleDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/axc$b;,
        Ldef/axc$a;
    }
.end annotation


# static fields
.field public static final ccl:Ljava/lang/String; = "btn_dialog_confirm"

.field public static final ccm:Ljava/lang/String; = "btn_dialog_cancel"

.field public static final ccn:Ljava/lang/String; = "btn_dialog_other"


# instance fields
.field private cco:Landroid/view/View;

.field private ccp:Landroid/view/View;

.field private ccq:I

.field private ccr:F

.field private ccs:Ldef/axc$b;

.field private cct:Landroid/widget/Button;

.field private ccu:Landroid/widget/Button;

.field private ccv:Z

.field private ccw:F

.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 46
    sget v0, Lcom/mimikko/mimikkoui/feature_launcher_settings/b$n;->DialogSimple:I

    invoke-direct {p0, p1, v0}, Ldef/axc;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x0

    .line 50
    invoke-direct {p0, p1, p2, v0}, Ldef/axc;-><init>(Landroid/content/Context;ILdef/axc$a;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILdef/axc$a;)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 54
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 43
    iput p1, p0, Ldef/axc;->ccw:F

    .line 56
    invoke-static {p3}, Ldef/axc$a;->b(Ldef/axc$a;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Ldef/axc;->setContentView(Landroid/view/View;)V

    .line 58
    invoke-direct {p0, p3}, Ldef/axc;->a(Ldef/axc$a;)V

    .line 60
    invoke-direct {p0}, Ldef/axc;->aeZ()V

    .line 62
    invoke-direct {p0}, Ldef/axc;->afa()V

    return-void
.end method

.method private a(Ldef/axc$a;)V
    .locals 1

    .line 67
    invoke-static {p1}, Ldef/axc$a;->c(Ldef/axc$a;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ldef/axc;->context:Landroid/content/Context;

    .line 68
    invoke-static {p1}, Ldef/axc$a;->b(Ldef/axc$a;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ldef/axc;->cco:Landroid/view/View;

    .line 69
    invoke-static {p1}, Ldef/axc$a;->d(Ldef/axc$a;)I

    move-result v0

    iput v0, p0, Ldef/axc;->ccq:I

    .line 70
    invoke-static {p1}, Ldef/axc$a;->e(Ldef/axc$a;)F

    move-result v0

    iput v0, p0, Ldef/axc;->ccr:F

    .line 71
    invoke-static {p1}, Ldef/axc$a;->f(Ldef/axc$a;)Ldef/axc$b;

    move-result-object v0

    iput-object v0, p0, Ldef/axc;->ccs:Ldef/axc$b;

    .line 72
    invoke-static {p1}, Ldef/axc$a;->g(Ldef/axc$a;)Z

    move-result v0

    iput-boolean v0, p0, Ldef/axc;->ccv:Z

    .line 73
    invoke-static {p1}, Ldef/axc$a;->h(Ldef/axc$a;)F

    move-result p1

    iput p1, p0, Ldef/axc;->ccw:F

    return-void
.end method

.method private aeZ()V
    .locals 2

    .line 78
    iget-boolean v0, p0, Ldef/axc;->ccv:Z

    invoke-virtual {p0, v0}, Ldef/axc;->setCanceledOnTouchOutside(Z)V

    .line 80
    iget-object v0, p0, Ldef/axc;->cco:Landroid/view/View;

    const-string v1, "btn_dialog_confirm"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ldef/axc;->cct:Landroid/widget/Button;

    .line 81
    iget-object v0, p0, Ldef/axc;->cco:Landroid/view/View;

    const-string v1, "btn_dialog_cancel"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ldef/axc;->ccu:Landroid/widget/Button;

    .line 82
    iget-object v0, p0, Ldef/axc;->cco:Landroid/view/View;

    const-string v1, "btn_dialog_other"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ldef/axc;->ccp:Landroid/view/View;

    .line 84
    iget-object v0, p0, Ldef/axc;->cct:Landroid/widget/Button;

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Ldef/axc;->cct:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    :cond_0
    iget-object v0, p0, Ldef/axc;->ccu:Landroid/widget/Button;

    if-eqz v0, :cond_1

    .line 89
    iget-object v0, p0, Ldef/axc;->ccu:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    :cond_1
    iget-object v0, p0, Ldef/axc;->ccp:Landroid/view/View;

    if-eqz v0, :cond_2

    .line 92
    iget-object v0, p0, Ldef/axc;->ccp:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    return-void
.end method

.method private afa()V
    .locals 5

    .line 97
    iget-object v0, p0, Ldef/axc;->context:Landroid/content/Context;

    invoke-static {v0}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Ldef/axc;->ccr:F

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 98
    invoke-virtual {p0}, Ldef/axc;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 99
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 100
    iget v3, p0, Ldef/axc;->ccq:I

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 101
    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 102
    iget v3, p0, Ldef/axc;->ccw:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_0

    int-to-float v0, v0

    iget v3, p0, Ldef/axc;->ccw:F

    mul-float v0, v0, v3

    float-to-int v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x2

    :goto_0
    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 103
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public a(Ldef/axc$b;)Ldef/axc;
    .locals 0

    .line 108
    iput-object p1, p0, Ldef/axc;->ccs:Ldef/axc$b;

    return-object p0
.end method

.method public b(Ldef/axc$b;)Ldef/axc;
    .locals 0

    .line 113
    iput-object p1, p0, Ldef/axc;->ccs:Ldef/axc$b;

    return-object p0
.end method

.method public c(Ldef/axc$b;)Ldef/axc;
    .locals 0

    .line 118
    iput-object p1, p0, Ldef/axc;->ccs:Ldef/axc$b;

    return-object p0
.end method

.method public dismiss()V
    .locals 1

    .line 132
    invoke-virtual {p0}, Ldef/axc;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 133
    invoke-super {p0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 139
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 140
    iget-object v1, p0, Ldef/axc;->ccs:Ldef/axc$b;

    if-eqz v1, :cond_0

    .line 141
    iget-object v1, p0, Ldef/axc;->ccs:Ldef/axc$b;

    invoke-interface {v1, p1, p0}, Ldef/axc$b;->onItemClick(Landroid/view/View;Landroid/app/Dialog;)V

    :cond_0
    const-string p1, "btn_dialog_cancel"

    .line 144
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 145
    invoke-virtual {p0}, Ldef/axc;->dismiss()V

    :cond_1
    return-void
.end method

.method public show()V
    .locals 1

    .line 124
    invoke-virtual {p0}, Ldef/axc;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 127
    :cond_0
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method
