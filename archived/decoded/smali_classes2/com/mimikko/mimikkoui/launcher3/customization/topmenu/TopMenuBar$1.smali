.class Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "TopMenuBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;->d(Lcom/android/launcher3/CellLayout;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mu:Ljava/lang/Runnable;

.field final synthetic csm:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;Ljava/lang/Runnable;)V
    .locals 0

    .line 309
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar$1;->csm:Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar$1;->Mu:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 312
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar$1;->Mu:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 313
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar$1;->Mu:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
