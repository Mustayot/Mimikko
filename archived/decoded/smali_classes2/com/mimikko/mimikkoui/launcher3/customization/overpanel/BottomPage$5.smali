.class Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$5;
.super Landroid/animation/AnimatorListenerAdapter;
.source "BottomPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->o(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

.field final synthetic val$child:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;Landroid/view/View;)V
    .locals 0

    .line 263
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$5;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$5;->val$child:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 266
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$5;->val$child:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
