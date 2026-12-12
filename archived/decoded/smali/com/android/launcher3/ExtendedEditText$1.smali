.class Lcom/android/launcher3/ExtendedEditText$1;
.super Ljava/lang/Object;
.source "ExtendedEditText.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/ExtendedEditText;->onLayout(ZIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic wE:Lcom/android/launcher3/ExtendedEditText;


# direct methods
.method constructor <init>(Lcom/android/launcher3/ExtendedEditText;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/android/launcher3/ExtendedEditText$1;->wE:Lcom/android/launcher3/ExtendedEditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/android/launcher3/ExtendedEditText$1;->wE:Lcom/android/launcher3/ExtendedEditText;

    invoke-static {v0}, Lcom/android/launcher3/ExtendedEditText;->a(Lcom/android/launcher3/ExtendedEditText;)Z

    .line 94
    iget-object v0, p0, Lcom/android/launcher3/ExtendedEditText$1;->wE:Lcom/android/launcher3/ExtendedEditText;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/launcher3/ExtendedEditText;->a(Lcom/android/launcher3/ExtendedEditText;Z)Z

    return-void
.end method
