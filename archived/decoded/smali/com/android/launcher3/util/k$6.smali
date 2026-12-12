.class final Lcom/android/launcher3/util/k$6;
.super Lcom/android/launcher3/util/k;
.source "ItemInfoMatcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/util/k;->d(Ljava/util/HashSet;)Lcom/android/launcher3/util/k;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic amA:Ljava/util/HashSet;


# direct methods
.method constructor <init>(Ljava/util/HashSet;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/android/launcher3/util/k$6;->amA:Ljava/util/HashSet;

    invoke-direct {p0}, Lcom/android/launcher3/util/k;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/aa;Landroid/content/ComponentName;)Z
    .locals 1

    .line 129
    iget p2, p1, Lcom/android/launcher3/aa;->ze:I

    const/4 v0, 0x6

    if-ne p2, v0, :cond_0

    iget-object p2, p0, Lcom/android/launcher3/util/k$6;->amA:Ljava/util/HashSet;

    .line 130
    invoke-static {p1}, Lcom/android/launcher3/shortcuts/f;->t(Lcom/android/launcher3/aa;)Lcom/android/launcher3/shortcuts/f;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
