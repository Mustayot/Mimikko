.class Lcom/android/launcher3/util/k$1;
.super Lcom/android/launcher3/util/k;
.source "ItemInfoMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/util/k;->f(Lcom/android/launcher3/util/k;)Lcom/android/launcher3/util/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Bp:Lcom/android/launcher3/util/k;

.field final synthetic amw:Lcom/android/launcher3/util/k;

.field final synthetic amx:Lcom/android/launcher3/util/k;


# direct methods
.method constructor <init>(Lcom/android/launcher3/util/k;Lcom/android/launcher3/util/k;Lcom/android/launcher3/util/k;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/android/launcher3/util/k$1;->amx:Lcom/android/launcher3/util/k;

    iput-object p2, p0, Lcom/android/launcher3/util/k$1;->amw:Lcom/android/launcher3/util/k;

    iput-object p3, p0, Lcom/android/launcher3/util/k$1;->Bp:Lcom/android/launcher3/util/k;

    invoke-direct {p0}, Lcom/android/launcher3/util/k;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/util/k$1;->amw:Lcom/android/launcher3/util/k;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/launcher3/util/k$1;->Bp:Lcom/android/launcher3/util/k;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/util/k;->a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method
