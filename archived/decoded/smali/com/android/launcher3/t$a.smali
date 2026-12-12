.class Lcom/android/launcher3/t$a;
.super Lcom/android/launcher3/util/w;
.source "IconCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/t;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/launcher3/util/w<",
        "Lcom/android/launcher3/compat/f;",
        ">;"
    }
.end annotation


# instance fields
.field private final mIntent:Landroid/content/Intent;

.field private final xA:Landroid/os/UserHandle;

.field final synthetic xy:Lcom/android/launcher3/t;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/t;Landroid/content/Intent;Landroid/os/UserHandle;)V
    .locals 0

    .line 894
    iput-object p1, p0, Lcom/android/launcher3/t$a;->xy:Lcom/android/launcher3/t;

    invoke-direct {p0}, Lcom/android/launcher3/util/w;-><init>()V

    .line 895
    iput-object p2, p0, Lcom/android/launcher3/t$a;->mIntent:Landroid/content/Intent;

    .line 896
    iput-object p3, p0, Lcom/android/launcher3/t$a;->xA:Landroid/os/UserHandle;

    return-void
.end method


# virtual methods
.method public synthetic get()Ljava/lang/Object;
    .locals 1

    .line 889
    invoke-virtual {p0}, Lcom/android/launcher3/t$a;->iC()Lcom/android/launcher3/compat/f;

    move-result-object v0

    return-object v0
.end method

.method public iC()Lcom/android/launcher3/compat/f;
    .locals 3

    .line 901
    iget-object v0, p0, Lcom/android/launcher3/t$a;->xy:Lcom/android/launcher3/t;

    invoke-static {v0}, Lcom/android/launcher3/t;->b(Lcom/android/launcher3/t;)Lcom/android/launcher3/compat/i;

    move-result-object v0

    iget-object v1, p0, Lcom/android/launcher3/t$a;->mIntent:Landroid/content/Intent;

    iget-object v2, p0, Lcom/android/launcher3/t$a;->xA:Landroid/os/UserHandle;

    invoke-virtual {v0, v1, v2}, Lcom/android/launcher3/compat/i;->b(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/android/launcher3/compat/f;

    move-result-object v0

    return-object v0
.end method
