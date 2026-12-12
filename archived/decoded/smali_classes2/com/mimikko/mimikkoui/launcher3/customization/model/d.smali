.class public Lcom/mimikko/mimikkoui/launcher3/customization/model/d;
.super Lcom/android/launcher3/model/m;
.source "MimikkoAllAppUpdatedTask.java"


# instance fields
.field private cqR:Ljava/lang/Runnable;

.field private cqS:Ljava/lang/Runnable;


# direct methods
.method varargs constructor <init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Lcom/android/launcher3/model/m;-><init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/Runnable;Ljava/lang/Runnable;[Ljava/lang/String;)V
    .locals 2

    .line 33
    invoke-static {}, Lcom/android/launcher3/compat/r;->oY()Landroid/os/UserHandle;

    move-result-object v0

    const/4 v1, 0x2

    .line 31
    invoke-direct {p0, v1, v0, p3}, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;-><init>(ILandroid/os/UserHandle;[Ljava/lang/String;)V

    .line 35
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;->cqR:Ljava/lang/Runnable;

    .line 36
    iput-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;->cqS:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method protected A(Ljava/lang/Runnable;)V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;->acL:Ljava/util/concurrent/Executor;

    invoke-interface {v0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V
    .locals 2

    .line 41
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;->cqR:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;->acL:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;->cqR:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 45
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/android/launcher3/model/m;->a(Lcom/android/launcher3/ad;Lcom/android/launcher3/model/c;Lcom/android/launcher3/b;)V

    .line 47
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;->cqS:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 48
    iget-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;->acL:Ljava/util/concurrent/Executor;

    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/model/d;->cqS:Ljava/lang/Runnable;

    invoke-interface {p1, p2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method
