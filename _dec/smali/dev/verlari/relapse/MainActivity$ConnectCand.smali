.class final Ldev/verlari/relapse/MainActivity$ConnectCand;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/verlari/relapse/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ConnectCand"
.end annotation


# instance fields
.field final name:Ljava/lang/String;

.field final port:I

.field final svc:Ldev/verlari/relapse/Mdns$Svc;


# direct methods
.method constructor <init>(Ljava/lang/String;ILdev/verlari/relapse/Mdns$Svc;)V
    .locals 0

    .line 3620
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3621
    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$ConnectCand;->name:Ljava/lang/String;

    .line 3622
    iput p2, p0, Ldev/verlari/relapse/MainActivity$ConnectCand;->port:I

    .line 3623
    iput-object p3, p0, Ldev/verlari/relapse/MainActivity$ConnectCand;->svc:Ldev/verlari/relapse/Mdns$Svc;

    .line 3624
    return-void
.end method
