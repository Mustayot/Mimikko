.class Lcom/android/launcher3/compat/aa$1;
.super Ljava/lang/Object;
.source "WallpaperManagerCompatVOMR1.java"

# interfaces
.implements Landroid/app/WallpaperManager$OnColorsChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/compat/aa;->a(Lcom/android/launcher3/compat/z$a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Tn:Lcom/android/launcher3/compat/z$a;

.field final synthetic To:Lcom/android/launcher3/compat/aa;


# direct methods
.method constructor <init>(Lcom/android/launcher3/compat/aa;Lcom/android/launcher3/compat/z$a;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/android/launcher3/compat/aa$1;->To:Lcom/android/launcher3/compat/aa;

    iput-object p2, p0, Lcom/android/launcher3/compat/aa$1;->Tn:Lcom/android/launcher3/compat/z$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorsChanged(Landroid/app/WallpaperColors;I)V
    .locals 2

    .line 59
    iget-object v0, p0, Lcom/android/launcher3/compat/aa$1;->Tn:Lcom/android/launcher3/compat/z$a;

    iget-object v1, p0, Lcom/android/launcher3/compat/aa$1;->To:Lcom/android/launcher3/compat/aa;

    invoke-static {v1, p1}, Lcom/android/launcher3/compat/aa;->a(Lcom/android/launcher3/compat/aa;Landroid/app/WallpaperColors;)Lcom/android/launcher3/compat/y;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Lcom/android/launcher3/compat/z$a;->a(Lcom/android/launcher3/compat/y;I)V

    return-void
.end method
