.class public Lcom/android/launcher3/util/a;
.super Ljava/lang/Object;
.source "CellAndSpan.java"


# instance fields
.field public spanX:I

.field public spanY:I

.field public tN:I

.field public tO:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 11
    iput v0, p0, Lcom/android/launcher3/util/a;->tN:I

    .line 16
    iput v0, p0, Lcom/android/launcher3/util/a;->tO:I

    const/4 v0, 0x1

    .line 21
    iput v0, p0, Lcom/android/launcher3/util/a;->spanX:I

    .line 26
    iput v0, p0, Lcom/android/launcher3/util/a;->spanY:I

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 11
    iput v0, p0, Lcom/android/launcher3/util/a;->tN:I

    .line 16
    iput v0, p0, Lcom/android/launcher3/util/a;->tO:I

    const/4 v0, 0x1

    .line 21
    iput v0, p0, Lcom/android/launcher3/util/a;->spanX:I

    .line 26
    iput v0, p0, Lcom/android/launcher3/util/a;->spanY:I

    .line 39
    iput p1, p0, Lcom/android/launcher3/util/a;->tN:I

    .line 40
    iput p2, p0, Lcom/android/launcher3/util/a;->tO:I

    .line 41
    iput p3, p0, Lcom/android/launcher3/util/a;->spanX:I

    .line 42
    iput p4, p0, Lcom/android/launcher3/util/a;->spanY:I

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/util/a;)V
    .locals 1

    .line 32
    iget v0, p1, Lcom/android/launcher3/util/a;->tN:I

    iput v0, p0, Lcom/android/launcher3/util/a;->tN:I

    .line 33
    iget v0, p1, Lcom/android/launcher3/util/a;->tO:I

    iput v0, p0, Lcom/android/launcher3/util/a;->tO:I

    .line 34
    iget v0, p1, Lcom/android/launcher3/util/a;->spanX:I

    iput v0, p0, Lcom/android/launcher3/util/a;->spanX:I

    .line 35
    iget p1, p1, Lcom/android/launcher3/util/a;->spanY:I

    iput p1, p0, Lcom/android/launcher3/util/a;->spanY:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/util/a;->tN:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/util/a;->tO:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/util/a;->spanX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/launcher3/util/a;->spanY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
