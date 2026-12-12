.class public abstract Lcom/android/launcher3/util/x;
.super Ljava/lang/Object;
.source "RunnableWithId.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final ana:I = 0x1

.field public static final anb:I = 0x2


# instance fields
.field public final id:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput p1, p0, Lcom/android/launcher3/util/x;->id:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 34
    instance-of v0, p1, Lcom/android/launcher3/util/x;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/android/launcher3/util/x;

    iget p1, p1, Lcom/android/launcher3/util/x;->id:I

    iget v0, p0, Lcom/android/launcher3/util/x;->id:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
