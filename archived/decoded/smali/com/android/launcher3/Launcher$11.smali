.class Lcom/android/launcher3/Launcher$11;
.super Landroid/os/AsyncTask;
.source "Launcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/launcher3/Launcher;->a(Lcom/android/launcher3/af;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic AK:Lcom/android/launcher3/Launcher;

.field final synthetic AV:Lcom/android/launcher3/ae;

.field final synthetic AW:Lcom/android/launcher3/af;


# direct methods
.method constructor <init>(Lcom/android/launcher3/Launcher;Lcom/android/launcher3/ae;Lcom/android/launcher3/af;)V
    .locals 0

    .line 2405
    iput-object p1, p0, Lcom/android/launcher3/Launcher$11;->AK:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/Launcher$11;->AV:Lcom/android/launcher3/ae;

    iput-object p3, p0, Lcom/android/launcher3/Launcher$11;->AW:Lcom/android/launcher3/af;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2405
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/launcher3/Launcher$11;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method public varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1

    .line 2407
    iget-object p1, p0, Lcom/android/launcher3/Launcher$11;->AV:Lcom/android/launcher3/ae;

    iget-object v0, p0, Lcom/android/launcher3/Launcher$11;->AW:Lcom/android/launcher3/af;

    iget v0, v0, Lcom/android/launcher3/af;->Cl:I

    invoke-virtual {p1, v0}, Lcom/android/launcher3/ae;->deleteAppWidgetId(I)V

    const/4 p1, 0x0

    return-object p1
.end method
