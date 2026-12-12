.class Lcom/google/android/flexbox/FlexboxLayout$g;
.super Ljava/lang/Object;
.source "FlexboxLayout.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/flexbox/FlexboxLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "g"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/google/android/flexbox/FlexboxLayout$g;",
        ">;"
    }
.end annotation


# instance fields
.field index:I

.field order:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 2055
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V
    .locals 0

    .line 2055
    invoke-direct {p0}, Lcom/google/android/flexbox/FlexboxLayout$g;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/google/android/flexbox/FlexboxLayout$g;)I
    .locals 2
    .param p1    # Lcom/google/android/flexbox/FlexboxLayout$g;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 2065
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout$g;->order:I

    iget v1, p1, Lcom/google/android/flexbox/FlexboxLayout$g;->order:I

    if-eq v0, v1, :cond_0

    .line 2066
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout$g;->order:I

    iget p1, p1, Lcom/google/android/flexbox/FlexboxLayout$g;->order:I

    sub-int/2addr v0, p1

    return v0

    .line 2068
    :cond_0
    iget v0, p0, Lcom/google/android/flexbox/FlexboxLayout$g;->index:I

    iget p1, p1, Lcom/google/android/flexbox/FlexboxLayout$g;->index:I

    sub-int/2addr v0, p1

    return v0
.end method

.method public synthetic compareTo(Ljava/lang/Object;)I
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 2055
    check-cast p1, Lcom/google/android/flexbox/FlexboxLayout$g;

    invoke-virtual {p0, p1}, Lcom/google/android/flexbox/FlexboxLayout$g;->a(Lcom/google/android/flexbox/FlexboxLayout$g;)I

    move-result p1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 2073
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Order{order="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/google/android/flexbox/FlexboxLayout$g;->order:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/google/android/flexbox/FlexboxLayout$g;->index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
