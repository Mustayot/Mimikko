.class public final synthetic Lcom/android/launcher3/-$$Lambda$Launcher$piqJGjsQpsklr7epJFiAFs3yCKs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/android/launcher3/Launcher;

.field private final synthetic f$1:Ljava/util/HashSet;


# direct methods
.method public synthetic constructor <init>(Lcom/android/launcher3/Launcher;Ljava/util/HashSet;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/launcher3/-$$Lambda$Launcher$piqJGjsQpsklr7epJFiAFs3yCKs;->f$0:Lcom/android/launcher3/Launcher;

    iput-object p2, p0, Lcom/android/launcher3/-$$Lambda$Launcher$piqJGjsQpsklr7epJFiAFs3yCKs;->f$1:Ljava/util/HashSet;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/android/launcher3/-$$Lambda$Launcher$piqJGjsQpsklr7epJFiAFs3yCKs;->f$0:Lcom/android/launcher3/Launcher;

    iget-object v1, p0, Lcom/android/launcher3/-$$Lambda$Launcher$piqJGjsQpsklr7epJFiAFs3yCKs;->f$1:Ljava/util/HashSet;

    invoke-static {v0, v1}, Lcom/android/launcher3/Launcher;->lambda$piqJGjsQpsklr7epJFiAFs3yCKs(Lcom/android/launcher3/Launcher;Ljava/util/HashSet;)V

    return-void
.end method
