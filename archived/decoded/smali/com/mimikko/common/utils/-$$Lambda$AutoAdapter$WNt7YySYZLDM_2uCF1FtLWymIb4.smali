.class public final synthetic Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$WNt7YySYZLDM_2uCF1FtLWymIb4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/jr;


# instance fields
.field private final synthetic f$0:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$WNt7YySYZLDM_2uCF1FtLWymIb4;->f$0:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$WNt7YySYZLDM_2uCF1FtLWymIb4;->f$0:Landroid/view/View;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, p1}, Lcom/mimikko/common/utils/AutoAdapter;->lambda$WNt7YySYZLDM_2uCF1FtLWymIb4(Landroid/view/View;Ljava/util/Map$Entry;)Z

    move-result p1

    return p1
.end method
