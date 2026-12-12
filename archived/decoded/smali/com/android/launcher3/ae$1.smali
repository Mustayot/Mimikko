.class Lcom/android/launcher3/ae$1;
.super Ljava/lang/Object;
.source "LauncherAppWidgetHost.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/ae;->a(Lcom/android/launcher3/BaseActivity;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic BO:Lcom/android/launcher3/BaseActivity;

.field final synthetic BP:Lcom/android/launcher3/ae;

.field final synthetic val$requestCode:I


# direct methods
.method constructor <init>(Lcom/android/launcher3/ae;Lcom/android/launcher3/BaseActivity;I)V
    .locals 0

    .line 232
    iput-object p1, p0, Lcom/android/launcher3/ae$1;->BP:Lcom/android/launcher3/ae;

    iput-object p2, p0, Lcom/android/launcher3/ae$1;->BO:Lcom/android/launcher3/BaseActivity;

    iput p3, p0, Lcom/android/launcher3/ae$1;->val$requestCode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 235
    iget-object v0, p0, Lcom/android/launcher3/ae$1;->BO:Lcom/android/launcher3/BaseActivity;

    iget v1, p0, Lcom/android/launcher3/ae$1;->val$requestCode:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/launcher3/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method
