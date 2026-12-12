.class Lcom/android/launcher3/compat/t$1;
.super Ljava/util/ArrayList;
.source "UserManagerCompatV17.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/compat/t;->getUserProfiles()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Landroid/os/UserHandle;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/launcher3/compat/t;


# direct methods
.method constructor <init>(Lcom/android/launcher3/compat/t;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/android/launcher3/compat/t$1;->this$0:Lcom/android/launcher3/compat/t;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 90
    invoke-static {}, Lcom/android/launcher3/compat/r;->oX()Lcom/android/launcher3/compat/r;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/launcher3/compat/r;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/launcher3/compat/t$1;->add(Ljava/lang/Object;)Z

    return-void
.end method
