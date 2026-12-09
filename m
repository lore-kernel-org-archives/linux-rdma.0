Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856484;
	b=RRdLhBIzi+VjRgYvfUEJtFOn3NCXKKHOm+uGaY5cAZQW+DLq67dtz3Jn15584ahHKUIe
	 tFGuDqg6+bzv/6cMKcyC6sq+DRGM6A4TcprflpebaDP+6g+hRNNhfsTBAMQmZK1grKAQO
	 6UoOvA7q+3o6i0f4G+V+aOdgMJ79u4CCOtbl1Gw0Gxr41RTNGxW3p7bGxrBWyxj1ZxY2u
	 C3CNQnzNyHqN/aHdkN6DiEv0dvegtom9z83rTrz5Gazxovz4th41Ql/Uzq2ex51ppH1dD
	 pVJBZrxzdJuDxkKn+HGAzerVMXedVePIwtAPJ+BVbrPao3+3+NUp16IqBJWFgC54JQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856484;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a7aTkWDBuUisosbDYJ4gl3TVaYuy9wJrLZUL2/zN4EE=;
	b=BRoz0aRzmw5UcD7WSriFo3umfSO0zzWU0Lsyj7v9chDqqT+89U1915iqIw7kvda3pJuO
	 ZA17jWqxmWUdORNX/Inn4im05bUhZm/ONonIrNugCn0M7UMYLcyjLL2zZ0oMMoYmlIxL7
	 eXStigmKCOTaKz7OgP2XJ7Sq3Ao+oe7IsjatLPSM9v/uYlcuYbAQP6I82YmhFw6Unu1PL
	 BK3xDTqFd3BAk9seU7O0FqC2d5ucTSwN6vkKVBiMp7cRUJSvbbqqtLO4A7uBUY4dTRU02
	 hbUTgigFjyjLFSG5GK7IRoPyac/42VWfBkFR74KW3vkYmMFy622zrDPnyNei+O5ve+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBqT46en;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C28606A68D;
	Wed,  9 Dec 2026 22:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBqT46en
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824C51F00A18;
	Wed,  9 Dec 2026 22:48:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856484;
	bh=a7aTkWDBuUisosbDYJ4gl3TVaYuy9wJrLZUL2/zN4EE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KBqT46enTvhZ1g96/Ypt3Y8eV2VEmlucMntnNXBkYil+nHlzk3FFlUDZItUf/lRYH
	 Rh0l/O3H1iElswzJVkvOfU4iDgVQJeXZygNADShWOxNstVgGZlKAEl6QKZYu5wFlks
	 DSwVzNezFjzlLOQL7MZGRnx5A+bOywVxaqF2IzyvicpUTCSbMn720YoMBKCNXjS6LT
	 TrAyoOkX02hMgws+cZZ4W8g3UZGRxYzYWPMeqLSIt/PwdGNF6P2qoQMQXnDsyzKjwo
	 WvNg1ly70rT9xtMrV4lrM+/hGVwkdS569OieHWhaoD8fjwqo5A4t9BaxBW45M3wh52
	 PPQ/a0WisC3OA==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 23:47:29 +0100
Subject: [PATCH 2/6] Bluetooth: don't linger when no task waits for the
 close
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-work-net-linger-v1-2-d45eef1440b2@kernel.org>
References: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
In-Reply-To: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
 Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Al Viro <viro@zeniv.linux.org.uk>, 
 netdev@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4231; i=brauner@kernel.org;
 h=from:subject:message-id; bh=WWj5q1yhROMPHbdt1XZBwRNtxKiJO3j1IKgT7nahwZo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGdqO8pS1O7Jtpc30j9FBWgHPyYIbQHJz00yCP
 0zpmpJbXkqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnajgAKCRCOsFbVPuyx
 LYP+D/9kkPf/kHwzKHTMxQf3SZMg5k7WcLidUghTJ0YzYyhoy9Q4OFkWtAlljk3VIQLEZL6N0ni
 mRxDbAwTMQ8lixMHY6MBfNtt/WtvOQuNTI07VhbXvHeqC6b74vY0tidcFAePsp5YuaLWxtQU8gq
 4dxeDxprjH1A6/RciPAY4ohmbpzjlB486w7KTtwt+JZIE19msotpLBUGARwUVOjpIYAinSCt7rG
 vg0Tcwn4q3gnJpiwEuKI+/N9Z5Fa7g4b4kWhli1mdIWUrP2BIxYtkVwVeyoDBJW+A/Irfo1QC+b
 dk1cDCjTjujT7AWak/NvuEhzYE8GvFWXGuL9X7D20CgZhHW+bt1JKa+yXHkmYpdrD+hSdus0Pja
 kVmlGEDUe7KIF84G0KzaqsWFoxwFVKQFdRSro6qc4qYru2xyzYLLKulxjun2ypyA8Vnz3sEHw8T
 nkxgf8++6sOkypUckWiQd0KKUuh96UX6049yyEcjSOVSlcvffsD3adJsRpFO+SmjZuXSCCxR1Ie
 YDHFKDG25W4wC9xMtl6z8PkILfI8f+MqjCAZBBuD+rckakZ7BskJ6EBUS5oXNxmF6GsV/xul86K
 GhZDdzrEHRFrZlNheD72clzoTGAFNX+JJFx6qQ5NXhOYvk6kqSi1y1UMvGKc1qBobh1aoYSeJZZ
 DcKNsvc81duL2EA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

L2CAP, RFCOMM, SCO and ISO sockets with SO_LINGER wait until the
connection is closed unless the task is exiting. A socket that was never
connected waits for the whole linger time.

The last reference to a socket can also be dropped by a kernel thread,
e.g., by the delayed_fput() work. Nobody waits for that close either and
no signal ends the wait there. So the work is held up for the linger
time that the user picked and can't release any other file meanwhile.

Use sock_close_has_waiter() so that a kernel thread doesn't linger
either. The shutdown paths have the same test and are converted as well.
So a kernel thread doesn't linger in shutdown anymore either.

Found by looking for other users of the test that inet_release() had.
Triggered on an unmodified kernel without a controller: an L2CAP, an
RFCOMM, a SCO and an ISO socket that was never connected, each with a
linger time of four seconds and left in a cycle of SCM_RIGHTS references
for the AF_UNIX garbage collector to purge. The delayed_fput() work sits
in bt_sock_wait_state() for four seconds per socket. With this patch it
doesn't. close() and shutdown() from a task wait as before.

Fixes: 093facf3634d ("Bluetooth: never linger on process exit")
Fixes: ccf74f2390d6 ("Bluetooth: Add BTPROTO_ISO socket type")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/bluetooth/iso.c         | 4 ++--
 net/bluetooth/l2cap_sock.c  | 2 +-
 net/bluetooth/rfcomm/sock.c | 2 +-
 net/bluetooth/sco.c         | 4 ++--
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index 06f1e7ba2cb1..9010d6baa06b 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -2150,7 +2150,7 @@ static int iso_sock_shutdown(struct socket *sock, int how)
 	__iso_sock_close(sk);
 
 	if (sock_flag(sk, SOCK_LINGER) && sk->sk_lingertime &&
-	    !(current->flags & PF_EXITING))
+	    sock_close_has_waiter())
 		err = bt_sock_wait_state(sk, BT_CLOSED, sk->sk_lingertime);
 
 unlock:
@@ -2173,7 +2173,7 @@ static int iso_sock_release(struct socket *sock)
 	iso_sock_close(sk);
 
 	if (sock_flag(sk, SOCK_LINGER) && READ_ONCE(sk->sk_lingertime) &&
-	    !(current->flags & PF_EXITING)) {
+	    sock_close_has_waiter()) {
 		lock_sock(sk);
 		err = bt_sock_wait_state(sk, BT_CLOSED, sk->sk_lingertime);
 		release_sock(sk);
diff --git a/net/bluetooth/l2cap_sock.c b/net/bluetooth/l2cap_sock.c
index 6b65710845dc..f71a068eceda 100644
--- a/net/bluetooth/l2cap_sock.c
+++ b/net/bluetooth/l2cap_sock.c
@@ -1496,7 +1496,7 @@ static int l2cap_sock_shutdown(struct socket *sock, int how)
 	lock_sock(sk);
 
 	if (sock_flag(sk, SOCK_LINGER) && sk->sk_lingertime &&
-	    !(current->flags & PF_EXITING))
+	    sock_close_has_waiter())
 		err = bt_sock_wait_state(sk, BT_CLOSED,
 					 sk->sk_lingertime);
 
diff --git a/net/bluetooth/rfcomm/sock.c b/net/bluetooth/rfcomm/sock.c
index 2f43c7535035..1df6d63fedee 100644
--- a/net/bluetooth/rfcomm/sock.c
+++ b/net/bluetooth/rfcomm/sock.c
@@ -937,7 +937,7 @@ static int rfcomm_sock_shutdown(struct socket *sock, int how)
 		lock_sock(sk);
 
 		if (sock_flag(sk, SOCK_LINGER) && sk->sk_lingertime &&
-		    !(current->flags & PF_EXITING))
+		    sock_close_has_waiter())
 			err = bt_sock_wait_state(sk, BT_CLOSED, sk->sk_lingertime);
 	}
 	release_sock(sk);
diff --git a/net/bluetooth/sco.c b/net/bluetooth/sco.c
index 8be48ca9f4c5..f6b383cfea89 100644
--- a/net/bluetooth/sco.c
+++ b/net/bluetooth/sco.c
@@ -1407,7 +1407,7 @@ static int sco_sock_shutdown(struct socket *sock, int how)
 		__sco_sock_close(sk);
 
 		if (sock_flag(sk, SOCK_LINGER) && sk->sk_lingertime &&
-		    !(current->flags & PF_EXITING))
+		    sock_close_has_waiter())
 			err = bt_sock_wait_state(sk, BT_CLOSED,
 						 sk->sk_lingertime);
 	}
@@ -1431,7 +1431,7 @@ static int sco_sock_release(struct socket *sock)
 	sco_sock_close(sk);
 
 	if (sock_flag(sk, SOCK_LINGER) && READ_ONCE(sk->sk_lingertime) &&
-	    !(current->flags & PF_EXITING)) {
+	    sock_close_has_waiter()) {
 		lock_sock(sk);
 		err = bt_sock_wait_state(sk, BT_CLOSED, sk->sk_lingertime);
 		release_sock(sk);

-- 
2.53.0

