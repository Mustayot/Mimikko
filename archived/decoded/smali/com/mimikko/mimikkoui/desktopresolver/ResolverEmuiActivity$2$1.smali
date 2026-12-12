.class Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ResolverEmuiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;->onPreDraw()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bTS:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2$1;->bTS:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 1

    .line 147
    sget-boolean p1, Ldef/avr;->Jy:Z

    if-eqz p1, :cond_0

    .line 148
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2$1;->bTS:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$2;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTM:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method
