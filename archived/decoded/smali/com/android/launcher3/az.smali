.class public Lcom/android/launcher3/az;
.super Lcom/android/launcher3/e;
.source "PromiseAppInfo.java"


# instance fields
.field public level:I


# direct methods
.method public constructor <init>(Lcom/android/launcher3/compat/m$a;)V
    .locals 1
    .param p1    # Lcom/android/launcher3/compat/m$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 29
    invoke-direct {p0}, Lcom/android/launcher3/e;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/android/launcher3/az;->level:I

    .line 30
    iget-object p1, p1, Lcom/android/launcher3/compat/m$a;->componentName:Landroid/content/ComponentName;

    iput-object p1, p0, Lcom/android/launcher3/az;->componentName:Landroid/content/ComponentName;

    .line 31
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.category.LAUNCHER"

    .line 32
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/az;->componentName:Landroid/content/ComponentName;

    .line 33
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x10200000

    .line 34
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/launcher3/az;->intent:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public gI()Lcom/android/launcher3/bb;
    .locals 2

    .line 40
    new-instance v0, Lcom/android/launcher3/bb;

    invoke-direct {v0, p0}, Lcom/android/launcher3/bb;-><init>(Lcom/android/launcher3/e;)V

    .line 41
    iget v1, p0, Lcom/android/launcher3/az;->level:I

    invoke-virtual {v0, v1}, Lcom/android/launcher3/bb;->aw(I)V

    .line 43
    iget v1, v0, Lcom/android/launcher3/bb;->status:I

    or-int/lit8 v1, v1, 0x2

    iput v1, v0, Lcom/android/launcher3/bb;->status:I

    .line 45
    iget v1, v0, Lcom/android/launcher3/bb;->status:I

    or-int/lit8 v1, v1, 0x8

    iput v1, v0, Lcom/android/launcher3/bb;->status:I

    return-object v0
.end method

.method public mo()Landroid/content/Intent;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/android/launcher3/az;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/launcher3/util/t;->aN(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method
