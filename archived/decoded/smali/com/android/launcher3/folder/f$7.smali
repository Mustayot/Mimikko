.class Lcom/android/launcher3/folder/f$7;
.super Ljava/lang/Object;
.source "PreviewBackground.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/folder/f;->b(Lcom/android/launcher3/CellLayout;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic Mw:Lcom/android/launcher3/CellLayout;

.field final synthetic aaZ:Lcom/android/launcher3/folder/f;

.field final synthetic abf:I

.field final synthetic abg:I


# direct methods
.method constructor <init>(Lcom/android/launcher3/folder/f;Lcom/android/launcher3/CellLayout;II)V
    .locals 0

    .line 459
    iput-object p1, p0, Lcom/android/launcher3/folder/f$7;->aaZ:Lcom/android/launcher3/folder/f;

    iput-object p2, p0, Lcom/android/launcher3/folder/f$7;->Mw:Lcom/android/launcher3/CellLayout;

    iput p3, p0, Lcom/android/launcher3/folder/f$7;->abf:I

    iput p4, p0, Lcom/android/launcher3/folder/f$7;->abg:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 462
    iget-object v0, p0, Lcom/android/launcher3/folder/f$7;->aaZ:Lcom/android/launcher3/folder/f;

    iget-object v1, p0, Lcom/android/launcher3/folder/f$7;->Mw:Lcom/android/launcher3/CellLayout;

    iget v2, p0, Lcom/android/launcher3/folder/f$7;->abf:I

    iget v3, p0, Lcom/android/launcher3/folder/f$7;->abg:I

    invoke-static {v0, v1, v2, v3}, Lcom/android/launcher3/folder/f;->a(Lcom/android/launcher3/folder/f;Lcom/android/launcher3/CellLayout;II)V

    return-void
.end method
