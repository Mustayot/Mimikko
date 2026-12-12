.class Ldef/awq$1;
.super Ljava/lang/Object;
.source "WelcomeFragment.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/awq;->adn()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic bYL:Ldef/awq;


# direct methods
.method constructor <init>(Ldef/awq;)V
    .locals 0

    .line 94
    iput-object p1, p0, Ldef/awq$1;->bYL:Ldef/awq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    .line 102
    iget-object p1, p0, Ldef/awq$1;->bYL:Ldef/awq;

    iget-object p1, p1, Ldef/awq;->bYt:Ldef/awr;

    iget-object v0, p0, Ldef/awq$1;->bYL:Ldef/awq;

    iget-object v0, v0, Ldef/awq;->bYs:Lcom/mimikko/mimikkoui/feature_launcher_init/view/GuideButtonImageView;

    invoke-virtual {p1, v0}, Ldef/awr;->ba(Landroid/view/View;)V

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
