.class Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "MimikkoWorkspace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->a(IILjava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mu:Ljava/lang/Runnable;

.field final synthetic cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;


# direct methods
.method constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;Ljava/lang/Runnable;)V
    .locals 0

    .line 605
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$2;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$2;->Mu:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 608
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$2;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kx:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 609
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$2;->cua:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;

    iget-object p1, p1, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->Kx:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 611
    :cond_0
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$2;->Mu:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 612
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace$2;->Mu:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method
