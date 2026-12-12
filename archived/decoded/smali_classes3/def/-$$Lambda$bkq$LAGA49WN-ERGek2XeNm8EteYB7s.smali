.class public final synthetic Ldef/-$$Lambda$bkq$LAGA49WN-ERGek2XeNm8EteYB7s;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Landroid/app/Activity;

.field private final synthetic f$1:Lcom/mimikko/mimikkoui/task/TaskEvent;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldef/-$$Lambda$bkq$LAGA49WN-ERGek2XeNm8EteYB7s;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Ldef/-$$Lambda$bkq$LAGA49WN-ERGek2XeNm8EteYB7s;->f$1:Lcom/mimikko/mimikkoui/task/TaskEvent;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Ldef/-$$Lambda$bkq$LAGA49WN-ERGek2XeNm8EteYB7s;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Ldef/-$$Lambda$bkq$LAGA49WN-ERGek2XeNm8EteYB7s;->f$1:Lcom/mimikko/mimikkoui/task/TaskEvent;

    invoke-static {v0, v1}, Ldef/bkq;->lambda$LAGA49WN-ERGek2XeNm8EteYB7s(Landroid/app/Activity;Lcom/mimikko/mimikkoui/task/TaskEvent;)V

    return-void
.end method
