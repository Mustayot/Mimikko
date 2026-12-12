.class Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "BottomPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->dJ(Z)Landroid/animation/Animator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 2

    .line 123
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->a(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 124
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-virtual {v1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 126
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->b(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 127
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->b(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 128
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    invoke-static {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->b(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 129
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;->crl:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage;->setVisibility(I)V

    .line 130
    new-instance p1, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2$1;

    invoke-direct {p1, p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2$1;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage$2;)V

    invoke-static {p1}, Ldef/bhp;->F(Ljava/lang/Runnable;)V

    return-void
.end method
