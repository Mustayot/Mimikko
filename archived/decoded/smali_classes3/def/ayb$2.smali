.class Ldef/ayb$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MimikkoLauncherStateTransitionAnimation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ayb;->dz(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cky:Ldef/ayb;

.field final synthetic ckz:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;


# direct methods
.method constructor <init>(Ldef/ayb;Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)V
    .locals 0

    .line 771
    iput-object p1, p0, Ldef/ayb$2;->cky:Ldef/ayb;

    iput-object p2, p0, Ldef/ayb$2;->ckz:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 774
    iget-object p1, p0, Ldef/ayb$2;->ckz:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->setChildVisibility(I)V

    .line 775
    iget-object p1, p0, Ldef/ayb$2;->ckz:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->setVisibility(I)V

    return-void
.end method
