.class public final synthetic Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$c$_riD7kr-Yer9-6vcTpulgasRVyI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field private final synthetic f$0:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;


# direct methods
.method public synthetic constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$c$_riD7kr-Yer9-6vcTpulgasRVyI;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/-$$Lambda$c$_riD7kr-Yer9-6vcTpulgasRVyI;->f$0:Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;

    check-cast p1, Lcom/android/launcher3/CellLayout;

    check-cast p2, Lcom/android/launcher3/CellLayout;

    invoke-static {v0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;->lambda$_riD7kr-Yer9-6vcTpulgasRVyI(Lcom/mimikko/mimikkoui/launcher3/customization/workspace/c;Lcom/android/launcher3/CellLayout;Lcom/android/launcher3/CellLayout;)I

    move-result p1

    return p1
.end method
