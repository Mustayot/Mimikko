.class final Lcom/android/launcher3/util/e$3;
.super Lcom/android/launcher3/util/e;
.source "FlagOp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/util/e;->bD(I)Lcom/android/launcher3/util/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic alT:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 23
    iput p1, p0, Lcom/android/launcher3/util/e$3;->alT:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/launcher3/util/e;-><init>(Lcom/android/launcher3/util/e$1;)V

    return-void
.end method


# virtual methods
.method public bB(I)I
    .locals 1

    .line 26
    iget v0, p0, Lcom/android/launcher3/util/e$3;->alT:I

    xor-int/lit8 v0, v0, -0x1

    and-int/2addr p1, v0

    return p1
.end method
