.class Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer$1;
.super Ljava/lang/Object;
.source "DotsContainer.java"

# interfaces
.implements Landroid/support/animation/DynamicAnimation$OnAnimationEndListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;->y(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic cnS:Ljava/lang/Runnable;

.field final synthetic cnT:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;Ljava/lang/Runnable;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer$1;->cnT:Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer$1;->cnS:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/support/animation/DynamicAnimation;ZFF)V
    .locals 0

    .line 133
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer$1;->cnS:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 134
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/dots/DotsContainer$1;->cnS:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
