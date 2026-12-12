.class public final synthetic Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$pXkPtGWyVYfzR6UB6GDFcbhEOxE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ldef/ij;


# instance fields
.field private final synthetic f$0:Lcom/chad/library/adapter/base/BaseViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/chad/library/adapter/base/BaseViewHolder;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$pXkPtGWyVYfzR6UB6GDFcbhEOxE;->f$0:Lcom/chad/library/adapter/base/BaseViewHolder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lcom/mimikko/common/utils/-$$Lambda$AutoAdapter$pXkPtGWyVYfzR6UB6GDFcbhEOxE;->f$0:Lcom/chad/library/adapter/base/BaseViewHolder;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, p1}, Lcom/mimikko/common/utils/AutoAdapter;->lambda$pXkPtGWyVYfzR6UB6GDFcbhEOxE(Lcom/chad/library/adapter/base/BaseViewHolder;Ljava/util/Map$Entry;)V

    return-void
.end method
