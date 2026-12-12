.class final Lcom/android/launcher3/bh$c;
.super Lcom/android/launcher3/util/b;
.source "WidgetPreviewLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/bh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "c"
.end annotation


# instance fields
.field final Kc:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/ComponentName;Landroid/os/UserHandle;Ljava/lang/String;)V
    .locals 0

    .line 678
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    .line 679
    iput-object p3, p0, Lcom/android/launcher3/bh$c;->Kc:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 689
    invoke-super {p0, p1}, Lcom/android/launcher3/util/b;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p1, Lcom/android/launcher3/bh$c;

    iget-object p1, p1, Lcom/android/launcher3/bh$c;->Kc:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/launcher3/bh$c;->Kc:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hashCode()I
    .locals 2

    .line 684
    invoke-super {p0}, Lcom/android/launcher3/util/b;->hashCode()I

    move-result v0

    iget-object v1, p0, Lcom/android/launcher3/bh$c;->Kc:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method
