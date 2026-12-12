.class public Lcom/android/launcher3/compat/y;
.super Ljava/lang/Object;
.source "WallpaperColorsCompat.java"


# static fields
.field public static final SW:I = 0x1

.field public static final SX:I = 0x2


# instance fields
.field private final SY:I

.field private final SZ:I

.field private final Ta:I

.field private final Tb:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput p1, p0, Lcom/android/launcher3/compat/y;->SY:I

    .line 36
    iput p2, p0, Lcom/android/launcher3/compat/y;->SZ:I

    .line 37
    iput p3, p0, Lcom/android/launcher3/compat/y;->Ta:I

    .line 38
    iput p4, p0, Lcom/android/launcher3/compat/y;->Tb:I

    return-void
.end method


# virtual methods
.method public getPrimaryColor()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/android/launcher3/compat/y;->SY:I

    return v0
.end method

.method public pa()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/android/launcher3/compat/y;->SZ:I

    return v0
.end method

.method public pb()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/android/launcher3/compat/y;->Ta:I

    return v0
.end method

.method public pc()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/android/launcher3/compat/y;->Tb:I

    return v0
.end method
