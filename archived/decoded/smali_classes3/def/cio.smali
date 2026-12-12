.class public Ldef/cio;
.super Ljava/lang/Object;
.source "TableStatements.java"


# instance fields
.field private final ech:Ldef/cid;

.field private volatile edA:Ljava/lang/String;

.field private volatile edB:Ljava/lang/String;

.field private volatile edC:Ljava/lang/String;

.field private volatile edD:Ljava/lang/String;

.field private final edj:Ljava/lang/String;

.field private final edl:[Ljava/lang/String;

.field private final edm:[Ljava/lang/String;

.field private edv:Ldef/cif;

.field private edw:Ldef/cif;

.field private edx:Ldef/cif;

.field private edy:Ldef/cif;

.field private edz:Ldef/cif;


# direct methods
.method public constructor <init>(Ldef/cid;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Ldef/cio;->ech:Ldef/cid;

    .line 44
    iput-object p2, p0, Ldef/cio;->edj:Ljava/lang/String;

    .line 45
    iput-object p3, p0, Ldef/cio;->edl:[Ljava/lang/String;

    .line 46
    iput-object p4, p0, Ldef/cio;->edm:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public aYA()Ljava/lang/String;
    .locals 3

    .line 139
    iget-object v0, p0, Ldef/cio;->edB:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ldef/cio;->aYy()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "WHERE "

    .line 141
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "T"

    .line 142
    iget-object v2, p0, Ldef/cio;->edm:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Ldef/cin;->b(Ljava/lang/StringBuilder;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/cio;->edB:Ljava/lang/String;

    .line 145
    :cond_0
    iget-object v0, p0, Ldef/cio;->edB:Ljava/lang/String;

    return-object v0
.end method

.method public aYB()Ljava/lang/String;
    .locals 2

    .line 149
    iget-object v0, p0, Ldef/cio;->edC:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ldef/cio;->aYy()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "WHERE ROWID=?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/cio;->edC:Ljava/lang/String;

    .line 152
    :cond_0
    iget-object v0, p0, Ldef/cio;->edC:Ljava/lang/String;

    return-object v0
.end method

.method public aYt()Ldef/cif;
    .locals 3

    .line 50
    iget-object v0, p0, Ldef/cio;->edv:Ldef/cif;

    if-nez v0, :cond_1

    const-string v0, "INSERT INTO "

    .line 51
    iget-object v1, p0, Ldef/cio;->edj:Ljava/lang/String;

    iget-object v2, p0, Ldef/cio;->edl:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Ldef/cin;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 52
    iget-object v1, p0, Ldef/cio;->ech:Ldef/cid;

    invoke-interface {v1, v0}, Ldef/cid;->py(Ljava/lang/String;)Ldef/cif;

    move-result-object v0

    .line 53
    monitor-enter p0

    .line 54
    :try_start_0
    iget-object v1, p0, Ldef/cio;->edv:Ldef/cif;

    if-nez v1, :cond_0

    .line 55
    iput-object v0, p0, Ldef/cio;->edv:Ldef/cif;

    .line 57
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    iget-object v1, p0, Ldef/cio;->edv:Ldef/cif;

    if-eq v1, v0, :cond_1

    .line 59
    invoke-interface {v0}, Ldef/cif;->close()V

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 57
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 62
    :cond_1
    :goto_0
    iget-object v0, p0, Ldef/cio;->edv:Ldef/cif;

    return-object v0
.end method

.method public aYu()Ldef/cif;
    .locals 3

    .line 66
    iget-object v0, p0, Ldef/cio;->edw:Ldef/cif;

    if-nez v0, :cond_1

    const-string v0, "INSERT OR REPLACE INTO "

    .line 67
    iget-object v1, p0, Ldef/cio;->edj:Ljava/lang/String;

    iget-object v2, p0, Ldef/cio;->edl:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Ldef/cin;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 68
    iget-object v1, p0, Ldef/cio;->ech:Ldef/cid;

    invoke-interface {v1, v0}, Ldef/cid;->py(Ljava/lang/String;)Ldef/cif;

    move-result-object v0

    .line 69
    monitor-enter p0

    .line 70
    :try_start_0
    iget-object v1, p0, Ldef/cio;->edw:Ldef/cif;

    if-nez v1, :cond_0

    .line 71
    iput-object v0, p0, Ldef/cio;->edw:Ldef/cif;

    .line 73
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    iget-object v1, p0, Ldef/cio;->edw:Ldef/cif;

    if-eq v1, v0, :cond_1

    .line 75
    invoke-interface {v0}, Ldef/cif;->close()V

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 73
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 78
    :cond_1
    :goto_0
    iget-object v0, p0, Ldef/cio;->edw:Ldef/cif;

    return-object v0
.end method

.method public aYv()Ldef/cif;
    .locals 2

    .line 82
    iget-object v0, p0, Ldef/cio;->edy:Ldef/cif;

    if-nez v0, :cond_1

    .line 83
    iget-object v0, p0, Ldef/cio;->edj:Ljava/lang/String;

    iget-object v1, p0, Ldef/cio;->edm:[Ljava/lang/String;

    invoke-static {v0, v1}, Ldef/cin;->f(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 84
    iget-object v1, p0, Ldef/cio;->ech:Ldef/cid;

    invoke-interface {v1, v0}, Ldef/cid;->py(Ljava/lang/String;)Ldef/cif;

    move-result-object v0

    .line 85
    monitor-enter p0

    .line 86
    :try_start_0
    iget-object v1, p0, Ldef/cio;->edy:Ldef/cif;

    if-nez v1, :cond_0

    .line 87
    iput-object v0, p0, Ldef/cio;->edy:Ldef/cif;

    .line 89
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 90
    iget-object v1, p0, Ldef/cio;->edy:Ldef/cif;

    if-eq v1, v0, :cond_1

    .line 91
    invoke-interface {v0}, Ldef/cif;->close()V

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 89
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 94
    :cond_1
    :goto_0
    iget-object v0, p0, Ldef/cio;->edy:Ldef/cif;

    return-object v0
.end method

.method public aYw()Ldef/cif;
    .locals 3

    .line 98
    iget-object v0, p0, Ldef/cio;->edx:Ldef/cif;

    if-nez v0, :cond_1

    .line 99
    iget-object v0, p0, Ldef/cio;->edj:Ljava/lang/String;

    iget-object v1, p0, Ldef/cio;->edl:[Ljava/lang/String;

    iget-object v2, p0, Ldef/cio;->edm:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Ldef/cin;->a(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 100
    iget-object v1, p0, Ldef/cio;->ech:Ldef/cid;

    invoke-interface {v1, v0}, Ldef/cid;->py(Ljava/lang/String;)Ldef/cif;

    move-result-object v0

    .line 101
    monitor-enter p0

    .line 102
    :try_start_0
    iget-object v1, p0, Ldef/cio;->edx:Ldef/cif;

    if-nez v1, :cond_0

    .line 103
    iput-object v0, p0, Ldef/cio;->edx:Ldef/cif;

    .line 105
    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    iget-object v1, p0, Ldef/cio;->edx:Ldef/cif;

    if-eq v1, v0, :cond_1

    .line 107
    invoke-interface {v0}, Ldef/cif;->close()V

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 105
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 110
    :cond_1
    :goto_0
    iget-object v0, p0, Ldef/cio;->edx:Ldef/cif;

    return-object v0
.end method

.method public aYx()Ldef/cif;
    .locals 2

    .line 114
    iget-object v0, p0, Ldef/cio;->edz:Ldef/cif;

    if-nez v0, :cond_0

    .line 115
    iget-object v0, p0, Ldef/cio;->edj:Ljava/lang/String;

    invoke-static {v0}, Ldef/cin;->pB(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 116
    iget-object v1, p0, Ldef/cio;->ech:Ldef/cid;

    invoke-interface {v1, v0}, Ldef/cid;->py(Ljava/lang/String;)Ldef/cif;

    move-result-object v0

    iput-object v0, p0, Ldef/cio;->edz:Ldef/cif;

    .line 118
    :cond_0
    iget-object v0, p0, Ldef/cio;->edz:Ldef/cif;

    return-object v0
.end method

.method public aYy()Ljava/lang/String;
    .locals 4

    .line 123
    iget-object v0, p0, Ldef/cio;->edA:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 124
    iget-object v0, p0, Ldef/cio;->edj:Ljava/lang/String;

    const-string v1, "T"

    iget-object v2, p0, Ldef/cio;->edl:[Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Ldef/cin;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/cio;->edA:Ljava/lang/String;

    .line 126
    :cond_0
    iget-object v0, p0, Ldef/cio;->edA:Ljava/lang/String;

    return-object v0
.end method

.method public aYz()Ljava/lang/String;
    .locals 4

    .line 131
    iget-object v0, p0, Ldef/cio;->edD:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 132
    iget-object v0, p0, Ldef/cio;->edj:Ljava/lang/String;

    const-string v1, "T"

    iget-object v2, p0, Ldef/cio;->edm:[Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Ldef/cin;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ldef/cio;->edD:Ljava/lang/String;

    .line 134
    :cond_0
    iget-object v0, p0, Ldef/cio;->edD:Ljava/lang/String;

    return-object v0
.end method
