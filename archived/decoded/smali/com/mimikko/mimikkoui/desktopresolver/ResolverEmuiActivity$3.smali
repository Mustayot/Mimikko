.class Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;
.super Ljava/lang/Object;
.source "ResolverEmuiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->aan()V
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

    .line 157
    iput-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 160
    iget-object v0, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object v0, v0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTK:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3$1;

    invoke-direct {v1, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3$1;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;)V

    const/16 v2, 0x1f4

    invoke-static {v0, v2, v1}, Ldef/avm;->b(Landroid/view/View;ILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method
