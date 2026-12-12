.class Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$4;
.super Ljava/lang/Object;
.source "ResolverEmuiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->aao()V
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

    .line 249
    iput-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$4;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 252
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->aaq()Landroid/view/ViewGroup;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 255
    :cond_0
    invoke-static {}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->aaq()Landroid/view/ViewGroup;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x3e8

    new-instance v2, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$4$1;

    invoke-direct {v2, p0}, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$4$1;-><init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$4;)V

    invoke-static {v0, v1, v2}, Ldef/avm;->b(Landroid/view/View;ILandroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method
