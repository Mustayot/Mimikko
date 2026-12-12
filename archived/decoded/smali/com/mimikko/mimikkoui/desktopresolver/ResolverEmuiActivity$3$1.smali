.class Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3$1;
.super Ljava/lang/Object;
.source "ResolverEmuiActivity.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bTT:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;)V
    .locals 0

    .line 160
    iput-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3$1;->bTT:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    .line 167
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3$1;->bTT:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTL:Ldef/avk;

    invoke-virtual {p1}, Ldef/avk;->aaD()V

    .line 168
    iget-object p1, p0, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3$1;->bTT:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity$3;->bTR:Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/mimikko/mimikkoui/desktopresolver/ResolverEmuiActivity;->bTL:Ldef/avk;

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
