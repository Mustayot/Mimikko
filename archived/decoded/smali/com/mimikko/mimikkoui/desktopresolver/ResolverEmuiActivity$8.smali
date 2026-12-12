.class Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$8;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ResolverEmuiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->e()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;)V
    .locals 0

    .line 446
    iput-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$8;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 1

    .line 456
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$8;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    sget p2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTw:I

    invoke-virtual {p1, p2}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->a(I)V

    .line 457
    sget-boolean p1, Ldef/avr;->Jy:Z

    if-eqz p1, :cond_0

    .line 458
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$8;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTA:Landroid/view/View;

    const/4 p2, 0x0

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;Z)V
    .locals 0

    .line 449
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$8;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTB:Landroid/view/View;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 450
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$8;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTC:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 451
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$8;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTH:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method
