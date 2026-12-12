.class Lcom/android/launcher3/ac$2$1;
.super Ljava/lang/Object;
.source "LauncherAnimUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/ac$2;->onDraw()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AO:Landroid/view/ViewTreeObserver$OnDrawListener;

.field final synthetic BB:Lcom/android/launcher3/ac$2;


# direct methods
.method constructor <init>(Lcom/android/launcher3/ac$2;Landroid/view/ViewTreeObserver$OnDrawListener;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/android/launcher3/ac$2$1;->BB:Lcom/android/launcher3/ac$2;

    iput-object p2, p0, Lcom/android/launcher3/ac$2$1;->AO:Landroid/view/ViewTreeObserver$OnDrawListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/android/launcher3/ac$2$1;->BB:Lcom/android/launcher3/ac$2;

    iget-object v0, v0, Lcom/android/launcher3/ac$2;->val$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/ac$2$1;->AO:Landroid/view/ViewTreeObserver$OnDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnDrawListener(Landroid/view/ViewTreeObserver$OnDrawListener;)V

    return-void
.end method
