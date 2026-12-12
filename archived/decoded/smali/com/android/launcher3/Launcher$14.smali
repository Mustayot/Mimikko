.class Lcom/android/launcher3/Launcher$14;
.super Ljava/lang/Object;
.source "Launcher.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->a(Landroid/view/View;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic AX:Landroid/view/View;

.field final synthetic ns:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 2593
    iput-object p1, p0, Lcom/android/launcher3/Launcher$14;->AK:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$14;->AX:Landroid/view/View;

    iput-object p3, p0, Lcom/android/launcher3/Launcher$14;->ns:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2596
    iget-object p1, p0, Lcom/android/launcher3/Launcher$14;->AK:Lcom/android/launcher3/Launcher;

    iget-object p2, p0, Lcom/android/launcher3/Launcher$14;->AX:Landroid/view/View;

    iget-object v0, p0, Lcom/android/launcher3/Launcher$14;->ns:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/Launcher;Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method
