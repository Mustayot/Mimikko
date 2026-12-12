.class public final synthetic Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$elCEI_X6chLmNt1lWfWFFOWg3XY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/functions/Function;


# instance fields
.field private final synthetic f$0:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$elCEI_X6chLmNt1lWfWFFOWg3XY;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/-$$Lambda$a$elCEI_X6chLmNt1lWfWFFOWg3XY;->f$0:Landroid/content/Context;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p1}, Lcom/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a;->lambda$elCEI_X6chLmNt1lWfWFFOWg3XY(Landroid/content/Context;Ljava/lang/Integer;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
