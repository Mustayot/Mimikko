.class final Lcom/android/launcher3/util/k$3;
.super Lcom/android/launcher3/util/k;
.source "ItemInfoMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/util/k;->e(Landroid/os/UserHandle;)Lcom/android/launcher3/util/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic Bo:Landroid/os/UserHandle;


# direct methods
.method constructor <init>(Landroid/os/UserHandle;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/android/launcher3/util/k$3;->Bo:Landroid/os/UserHandle;

    invoke-direct {p0}, Lcom/android/launcher3/util/k;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z
    .locals 0

    .line 100
    iget-object p1, p1, Lcom/android/launcher3/aa;->yl:Landroid/os/UserHandle;

    iget-object p2, p0, Lcom/android/launcher3/util/k$3;->Bo:Landroid/os/UserHandle;

    invoke-virtual {p1, p2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
