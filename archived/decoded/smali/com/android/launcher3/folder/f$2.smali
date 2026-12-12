.class final Lcom/android/launcher3/folder/f$2;
.super Landroid/util/Property;
.source "PreviewBackground.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/folder/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/Property<",
        "Lcom/android/launcher3/folder/f;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/Class;Ljava/lang/String;)V
    .locals 0

    .line 126
    invoke-direct {p0, p1, p2}, Landroid/util/Property;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/folder/f;Ljava/lang/Integer;)V
    .locals 0

    .line 134
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p1, p2}, Lcom/android/launcher3/folder/f;->b(Lcom/android/launcher3/folder/f;I)I

    .line 135
    invoke-virtual {p1}, Lcom/android/launcher3/folder/f;->invalidate()V

    return-void
.end method

.method public f(Lcom/android/launcher3/folder/f;)Ljava/lang/Integer;
    .locals 0

    .line 129
    invoke-static {p1}, Lcom/android/launcher3/folder/f;->d(Lcom/android/launcher3/folder/f;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 126
    check-cast p1, Lcom/android/launcher3/folder/f;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/folder/f$2;->f(Lcom/android/launcher3/folder/f;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic set(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 126
    check-cast p1, Lcom/android/launcher3/folder/f;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcom/android/launcher3/folder/f$2;->a(Lcom/android/launcher3/folder/f;Ljava/lang/Integer;)V

    return-void
.end method
