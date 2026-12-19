.class final Ldev/verlari/relapse/Mdns;
.super Ljava/lang/Object;
.source "Mdns.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/verlari/relapse/Mdns$Listener;,
        Ldev/verlari/relapse/Mdns$Svc;,
        Ldev/verlari/relapse/Mdns$Discovery;,
        Ldev/verlari/relapse/Mdns$Req;
    }
.end annotation


# static fields
.field static final CONNECT:Ljava/lang/String; = "_adb-tls-connect._tcp"

.field static final PAIRING:Ljava/lang/String; = "_adb-tls-pairing._tcp"


# instance fields
.field private final cb:Ldev/verlari/relapse/Mdns$Listener;

.field private final connect:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/verlari/relapse/Mdns$Svc;",
            ">;"
        }
    .end annotation
.end field

.field private connectListener:Ldev/verlari/relapse/Mdns$Discovery;

.field private final nsd:Landroid/net/nsd/NsdManager;

.field private final pairing:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/verlari/relapse/Mdns$Svc;",
            ">;"
        }
    .end annotation
.end field

.field private pairingListener:Ldev/verlari/relapse/Mdns$Discovery;

.field private final queue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldev/verlari/relapse/Mdns$Req;",
            ">;"
        }
    .end annotation
.end field

.field private resolving:Z

.field private started:Z

.field private final ui:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$hlauQK9SplBsw-RALEQ83Q747wc(Ldev/verlari/relapse/Mdns;)V
    .locals 0

    invoke-direct {p0}, Ldev/verlari/relapse/Mdns;->resolveNext()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Ldev/verlari/relapse/Mdns$Listener;)V
    .locals 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Ldev/verlari/relapse/Mdns;->pairing:Ljava/util/Map;

    .line 62
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Ldev/verlari/relapse/Mdns;->connect:Ljava/util/Map;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/verlari/relapse/Mdns;->queue:Ljava/util/List;

    .line 72
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "servicediscovery"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/nsd/NsdManager;

    iput-object p1, p0, Ldev/verlari/relapse/Mdns;->nsd:Landroid/net/nsd/NsdManager;

    .line 73
    iput-object p2, p0, Ldev/verlari/relapse/Mdns;->ui:Landroid/os/Handler;

    .line 74
    iput-object p3, p0, Ldev/verlari/relapse/Mdns;->cb:Ldev/verlari/relapse/Mdns$Listener;

    .line 75
    return-void
.end method

.method static synthetic access$000(Ldev/verlari/relapse/Mdns;)Ljava/util/List;
    .locals 0

    .line 24
    iget-object p0, p0, Ldev/verlari/relapse/Mdns;->queue:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Ldev/verlari/relapse/Mdns;)Landroid/os/Handler;
    .locals 0

    .line 24
    iget-object p0, p0, Ldev/verlari/relapse/Mdns;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Ldev/verlari/relapse/Mdns;)Ldev/verlari/relapse/Mdns$Listener;
    .locals 0

    .line 24
    iget-object p0, p0, Ldev/verlari/relapse/Mdns;->cb:Ldev/verlari/relapse/Mdns$Listener;

    return-object p0
.end method

.method static synthetic access$302(Ldev/verlari/relapse/Mdns;Z)Z
    .locals 0

    .line 24
    iput-boolean p1, p0, Ldev/verlari/relapse/Mdns;->resolving:Z

    return p1
.end method

.method static synthetic access$400(Ldev/verlari/relapse/Mdns;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ldev/verlari/relapse/Mdns;->resolveNext()V

    return-void
.end method

.method static synthetic access$500(Ldev/verlari/relapse/Mdns;Landroid/net/nsd/NsdServiceInfo;Ljava/util/Map;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Ldev/verlari/relapse/Mdns;->found(Landroid/net/nsd/NsdServiceInfo;Ljava/util/Map;)V

    return-void
.end method

.method static synthetic access$600(Ldev/verlari/relapse/Mdns;)Landroid/net/nsd/NsdManager;
    .locals 0

    .line 24
    iget-object p0, p0, Ldev/verlari/relapse/Mdns;->nsd:Landroid/net/nsd/NsdManager;

    return-object p0
.end method

.method private found(Landroid/net/nsd/NsdServiceInfo;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/nsd/NsdServiceInfo;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/verlari/relapse/Mdns$Svc;",
            ">;)V"
        }
    .end annotation

    .line 159
    if-nez p1, :cond_0

    .line 160
    return-void

    .line 162
    :cond_0
    iget-object v0, p0, Ldev/verlari/relapse/Mdns;->queue:Ljava/util/List;

    monitor-enter v0

    .line 163
    :try_start_0
    iget-object v1, p0, Ldev/verlari/relapse/Mdns;->queue:Ljava/util/List;

    new-instance v2, Ldev/verlari/relapse/Mdns$Req;

    invoke-direct {v2, p1, p2}, Ldev/verlari/relapse/Mdns$Req;-><init>(Landroid/net/nsd/NsdServiceInfo;Ljava/util/Map;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 165
    iget-object p1, p0, Ldev/verlari/relapse/Mdns;->ui:Landroid/os/Handler;

    new-instance p2, Ldev/verlari/relapse/Mdns$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Ldev/verlari/relapse/Mdns$$ExternalSyntheticLambda0;-><init>(Ldev/verlari/relapse/Mdns;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 166
    return-void

    .line 164
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method static synthetic lambda$connectAll$0(Ldev/verlari/relapse/Mdns$Svc;Ldev/verlari/relapse/Mdns$Svc;)I
    .locals 2

    .line 87
    iget-wide v0, p1, Ldev/verlari/relapse/Mdns$Svc;->at:J

    iget-wide p0, p0, Ldev/verlari/relapse/Mdns$Svc;->at:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private static newest(Ljava/util/Map;)Ldev/verlari/relapse/Mdns$Svc;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ldev/verlari/relapse/Mdns$Svc;",
            ">;)",
            "Ldev/verlari/relapse/Mdns$Svc;"
        }
    .end annotation

    .line 100
    nop

    .line 101
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/verlari/relapse/Mdns$Svc;

    .line 102
    if-eqz v0, :cond_0

    iget-wide v2, v1, Ldev/verlari/relapse/Mdns$Svc;->at:J

    iget-wide v4, v0, Ldev/verlari/relapse/Mdns$Svc;->at:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    .line 103
    :cond_0
    move-object v0, v1

    .line 105
    :cond_1
    goto :goto_0

    .line 106
    :cond_2
    return-object v0
.end method

.method private resolveNext()V
    .locals 5

    .line 170
    iget-object v0, p0, Ldev/verlari/relapse/Mdns;->queue:Ljava/util/List;

    monitor-enter v0

    .line 171
    :try_start_0
    iget-boolean v1, p0, Ldev/verlari/relapse/Mdns;->resolving:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Ldev/verlari/relapse/Mdns;->queue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 174
    :cond_0
    iget-object v1, p0, Ldev/verlari/relapse/Mdns;->queue:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/verlari/relapse/Mdns$Req;

    .line 175
    const/4 v3, 0x1

    iput-boolean v3, p0, Ldev/verlari/relapse/Mdns;->resolving:Z

    .line 176
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 178
    :try_start_1
    iget-object v0, p0, Ldev/verlari/relapse/Mdns;->nsd:Landroid/net/nsd/NsdManager;

    iget-object v3, v1, Ldev/verlari/relapse/Mdns$Req;->info:Landroid/net/nsd/NsdServiceInfo;

    new-instance v4, Ldev/verlari/relapse/Mdns$1;

    invoke-direct {v4, p0, v1}, Ldev/verlari/relapse/Mdns$1;-><init>(Ldev/verlari/relapse/Mdns;Ldev/verlari/relapse/Mdns$Req;)V

    invoke-virtual {v0, v3, v4}, Landroid/net/nsd/NsdManager;->resolveService(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 213
    goto :goto_0

    .line 208
    :catchall_0
    move-exception v0

    .line 209
    iget-object v1, p0, Ldev/verlari/relapse/Mdns;->queue:Ljava/util/List;

    monitor-enter v1

    .line 210
    :try_start_2
    iput-boolean v2, p0, Ldev/verlari/relapse/Mdns;->resolving:Z

    .line 211
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 212
    iget-object v0, p0, Ldev/verlari/relapse/Mdns;->ui:Landroid/os/Handler;

    new-instance v1, Ldev/verlari/relapse/Mdns$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Ldev/verlari/relapse/Mdns$$ExternalSyntheticLambda0;-><init>(Ldev/verlari/relapse/Mdns;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 214
    :goto_0
    return-void

    .line 211
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    .line 172
    :cond_1
    :goto_1
    :try_start_4
    monitor-exit v0

    return-void

    .line 176
    :catchall_2
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw v1
.end method


# virtual methods
.method connect()Ldev/verlari/relapse/Mdns$Svc;
    .locals 1

    .line 82
    iget-object v0, p0, Ldev/verlari/relapse/Mdns;->connect:Ljava/util/Map;

    invoke-static {v0}, Ldev/verlari/relapse/Mdns;->newest(Ljava/util/Map;)Ldev/verlari/relapse/Mdns$Svc;

    move-result-object v0

    return-object v0
.end method

.method connectAll()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ldev/verlari/relapse/Mdns$Svc;",
            ">;"
        }
    .end annotation

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ldev/verlari/relapse/Mdns;->connect:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 87
    new-instance v1, Ldev/verlari/relapse/Mdns$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Ldev/verlari/relapse/Mdns$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 88
    return-object v0
.end method

.method drop(Ldev/verlari/relapse/Mdns$Svc;)V
    .locals 2

    .line 92
    if-nez p1, :cond_0

    .line 93
    return-void

    .line 95
    :cond_0
    iget-object v0, p0, Ldev/verlari/relapse/Mdns;->pairing:Ljava/util/Map;

    iget-object v1, p1, Ldev/verlari/relapse/Mdns$Svc;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    iget-object v0, p0, Ldev/verlari/relapse/Mdns;->connect:Ljava/util/Map;

    iget-object p1, p1, Ldev/verlari/relapse/Mdns$Svc;->name:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    return-void
.end method

.method pairing()Ldev/verlari/relapse/Mdns$Svc;
    .locals 1

    .line 78
    iget-object v0, p0, Ldev/verlari/relapse/Mdns;->pairing:Ljava/util/Map;

    invoke-static {v0}, Ldev/verlari/relapse/Mdns;->newest(Ljava/util/Map;)Ldev/verlari/relapse/Mdns$Svc;

    move-result-object v0

    return-object v0
.end method

.method restart()V
    .locals 0

    .line 127
    invoke-virtual {p0}, Ldev/verlari/relapse/Mdns;->stop()V

    .line 128
    invoke-virtual {p0}, Ldev/verlari/relapse/Mdns;->start()V

    .line 129
    return-void
.end method

.method start()V
    .locals 4

    .line 110
    iget-boolean v0, p0, Ldev/verlari/relapse/Mdns;->started:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Ldev/verlari/relapse/Mdns;->nsd:Landroid/net/nsd/NsdManager;

    if-nez v0, :cond_0

    goto :goto_2

    .line 113
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/verlari/relapse/Mdns;->started:Z

    .line 114
    new-instance v1, Ldev/verlari/relapse/Mdns$Discovery;

    iget-object v2, p0, Ldev/verlari/relapse/Mdns;->pairing:Ljava/util/Map;

    invoke-direct {v1, p0, v2}, Ldev/verlari/relapse/Mdns$Discovery;-><init>(Ldev/verlari/relapse/Mdns;Ljava/util/Map;)V

    iput-object v1, p0, Ldev/verlari/relapse/Mdns;->pairingListener:Ldev/verlari/relapse/Mdns$Discovery;

    .line 115
    new-instance v1, Ldev/verlari/relapse/Mdns$Discovery;

    iget-object v2, p0, Ldev/verlari/relapse/Mdns;->connect:Ljava/util/Map;

    invoke-direct {v1, p0, v2}, Ldev/verlari/relapse/Mdns$Discovery;-><init>(Ldev/verlari/relapse/Mdns;Ljava/util/Map;)V

    iput-object v1, p0, Ldev/verlari/relapse/Mdns;->connectListener:Ldev/verlari/relapse/Mdns$Discovery;

    .line 117
    :try_start_0
    iget-object v1, p0, Ldev/verlari/relapse/Mdns;->nsd:Landroid/net/nsd/NsdManager;

    const-string v2, "_adb-tls-pairing._tcp"

    iget-object v3, p0, Ldev/verlari/relapse/Mdns;->pairingListener:Ldev/verlari/relapse/Mdns$Discovery;

    invoke-virtual {v1, v2, v0, v3}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    goto :goto_0

    .line 118
    :catchall_0
    move-exception v1

    .line 121
    :goto_0
    :try_start_1
    iget-object v1, p0, Ldev/verlari/relapse/Mdns;->nsd:Landroid/net/nsd/NsdManager;

    const-string v2, "_adb-tls-connect._tcp"

    iget-object v3, p0, Ldev/verlari/relapse/Mdns;->connectListener:Ldev/verlari/relapse/Mdns$Discovery;

    invoke-virtual {v1, v2, v0, v3}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 123
    goto :goto_1

    .line 122
    :catchall_1
    move-exception v0

    .line 124
    :goto_1
    return-void

    .line 111
    :cond_1
    :goto_2
    return-void
.end method

.method stop()V
    .locals 3

    .line 132
    iget-boolean v0, p0, Ldev/verlari/relapse/Mdns;->started:Z

    if-nez v0, :cond_0

    .line 133
    return-void

    .line 135
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/verlari/relapse/Mdns;->started:Z

    .line 136
    iget-object v1, p0, Ldev/verlari/relapse/Mdns;->pairingListener:Ldev/verlari/relapse/Mdns$Discovery;

    if-eqz v1, :cond_1

    .line 138
    :try_start_0
    iget-object v2, p0, Ldev/verlari/relapse/Mdns;->nsd:Landroid/net/nsd/NsdManager;

    invoke-virtual {v2, v1}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    goto :goto_0

    .line 139
    :catchall_0
    move-exception v1

    .line 142
    :cond_1
    :goto_0
    iget-object v1, p0, Ldev/verlari/relapse/Mdns;->connectListener:Ldev/verlari/relapse/Mdns$Discovery;

    if-eqz v1, :cond_2

    .line 144
    :try_start_1
    iget-object v2, p0, Ldev/verlari/relapse/Mdns;->nsd:Landroid/net/nsd/NsdManager;

    invoke-virtual {v2, v1}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 146
    goto :goto_1

    .line 145
    :catchall_1
    move-exception v1

    .line 148
    :cond_2
    :goto_1
    const/4 v1, 0x0

    iput-object v1, p0, Ldev/verlari/relapse/Mdns;->pairingListener:Ldev/verlari/relapse/Mdns$Discovery;

    .line 149
    iput-object v1, p0, Ldev/verlari/relapse/Mdns;->connectListener:Ldev/verlari/relapse/Mdns$Discovery;

    .line 150
    iget-object v1, p0, Ldev/verlari/relapse/Mdns;->queue:Ljava/util/List;

    monitor-enter v1

    .line 151
    :try_start_2
    iget-object v2, p0, Ldev/verlari/relapse/Mdns;->queue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 152
    iput-boolean v0, p0, Ldev/verlari/relapse/Mdns;->resolving:Z

    .line 153
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 154
    iget-object v0, p0, Ldev/verlari/relapse/Mdns;->pairing:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 155
    iget-object v0, p0, Ldev/verlari/relapse/Mdns;->connect:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 156
    return-void

    .line 153
    :catchall_2
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw v0
.end method
