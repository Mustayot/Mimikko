.class final Lcom/android/launcher3/popup/PopupPopulator$1;
.super Ljava/lang/Object;
.source "PopupPopulator.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/popup/PopupPopulator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/android/launcher3/shortcuts/e;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/shortcuts/e;Lcom/android/launcher3/shortcuts/e;)I
    .locals 1

    .line 117
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->isDeclaredInManifest()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/android/launcher3/shortcuts/e;->isDeclaredInManifest()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 120
    :cond_0
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->isDeclaredInManifest()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Lcom/android/launcher3/shortcuts/e;->isDeclaredInManifest()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 123
    :cond_1
    invoke-virtual {p1}, Lcom/android/launcher3/shortcuts/e;->getRank()I

    move-result p1

    invoke-virtual {p2}, Lcom/android/launcher3/shortcuts/e;->getRank()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 114
    check-cast p1, Lcom/android/launcher3/shortcuts/e;

    check-cast p2, Lcom/android/launcher3/shortcuts/e;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/popup/PopupPopulator$1;->a(Lcom/android/launcher3/shortcuts/e;Lcom/android/launcher3/shortcuts/e;)I

    move-result p1

    return p1
.end method
