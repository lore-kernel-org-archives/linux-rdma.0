Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856488;
	b=uc0yxkZzXAoY+4yy0E2aUB07NDGC379f0k7FwScwoNTt0pH9ctFb8lZyJlGva6xUIDf/
	 vB3Gt4DjtJdLrJmcP2IvtZ+RYUqvrbxYAkvpzQWpO/qotbxIkyXP+O+xuQdqXxg0AvR75
	 0oMTp3cCQnRmPI4pD+FNwTE1a2G3oRdDSjBetbiaxjw3auHz+SeQiqR07uVTJ7K+VIkeM
	 skE+1FKVnjWjxyBOKbI0PQ3g9cODaHp0ihwLJeQ0/Ri1lsp8jDViZlNEPWCdvdbTt8kM4
	 YrmGFUiIAqthGS16IKfQ5ausn4DcIEQE5D+5pq46gieou3K8sFCvQDDBxW2tHe0+QYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856488;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cXKHHEW/6QaKkek3HLvbBC5BjkO7EjHyx/EGRmD0JaE=;
	b=1CG+LYDAjP8MbmYARQSi42z1aVJHFbxQbCz1kD1AcCOTnJVQOjPCT8/lIgcvkL2bKKHt
	 bRV0L2qX/SLrj/YVaI5YlBu0roZjZnaNf9b2K8nnO0scy5Zdg8+RzIAjZ5jYeb9GAkKI9
	 vY13chzKRWMwOCP39JxvHk5SI5GnY3ckZNF0MtQu6hsJpXNv1rELrbXdcdA8AX/8kBHtL
	 KO/met7yfA4UjaL5zT36vNZB/2U5VCBbq8BDlB2suzVs7afm+KCq68eXDZpAji7oM8PuW
	 w/Tws3WQYC2DofwC0Oql+8/g7JAV0QoUq/Ssb+IiynbUZsEUWesCKbeU5CKTLxzcG0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apOzopqx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4423D606A33E;
	Wed,  9 Dec 2026 22:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apOzopqx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70BDB1F00A04;
	Wed,  9 Dec 2026 22:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856487;
	bh=cXKHHEW/6QaKkek3HLvbBC5BjkO7EjHyx/EGRmD0JaE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=apOzopqxN8pxf0ZrvsZvqBprkCssA9mJxPNJTWK7YQNrsy53wlqBGicufcq8qPqUF
	 Da0Caq3QWasmTxGaIJg+5+54oEWoMHVbihFmtSquCRVUoBn9QdQLl5obY9519MvYDa
	 4aXkKgHjr03VRpHmFdjl69sB4rle5CzBgAjcqxWP/TfX0vvnXkPtiJ+3NUcjE26OWx
	 iSqIaZoCXIiIega+g/T87GdI+RSfLix9mU2tdLWhQ2dmnEikcqtotgIkZ+U5MFd/MN
	 hw4j2VZcKKGJGowgz6BjpR/xrWNIJV8GmUlD+72q6LiDNzFBWqs/15rLgfDS/0pHlm
	 MqeDEVKZ4QGCw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 23:47:30 +0100
Subject: [PATCH 3/6] net/smc: don't wait when no task waits for the close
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
Message-Id: <20261209-work-net-linger-v1-3-d45eef1440b2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2221; i=brauner@kernel.org;
 h=from:subject:message-id; bh=MAE3f+fx0agXxlHLqj2WLpOoPsULxgHC6RmivFB/QrA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGdqQ7MfeEawIpoEQrBqBGz7J0SnDQ97xVOQtl
 CoIjMwsSfCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnakAAKCRCOsFbVPuyx
 LXBCD/4ol1ZBRxnw1suc6HbNcxzzOyCWQLaYhGtfCHe71qyKe3VJelH5slXT9DkvBvgD2XE2+9P
 mhhBDFhwD0l5BcsCNRbrpMyZWZHFAvAmD5n9yDtGgW6QGNinb6oIjR3ckJeYnk+DDrnGETEDbgL
 /nwBqaWBNrdU08YPQLRONtSnK6KEYUZB0hqLErGO8061OjAEJnMNp4SQ7tvBHf8N4YkRGslA3n/
 F/vjJww7yV/aYvDCnxnU3NHRc3NxG7jUKHVPFtC4rPRIwet4zrO/p6EN02roNf0IBK6g1Myyoly
 LA7bQEcr5SsDKLYnteUjCgHzzk7ZQnZrC1aVBXRs+Sae9/DFB+GDlAiCKc3K+5Z96HlrMSF4HdN
 2d0ersx9EfxCJeBkpjSw/5gUX2tm1ogrsfsgeuZDYPZxNtWhs3evBFnGCjllCTiM7XoIahkjUO0
 89ATqXthR9y3sdAsqovZ2Gukrfou7bjg8TGWZShFjUhmsSBmHc9gMtRgPQL7mle7gsMBsRC1W+K
 /q2Tu249e1TipuX+9J4W+mgeXYUGFB8V8bnr1tDM+1H0/NuuVaEX9EVaUFA2dGSqjJq4/3nXIrk
 iSIhTRo20b+8xQ+ntifkZqkyjzNcfyo3hMyh5ce8QlrQimu1whjlL5qz8TLDTtzuijZPOpmzNz9
 PAaa72d6IyBaEaQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

smc_close_active() and smc_close_shutdown_write() wait until the data in
the send buffer has been transmitted. They wait for the linger time if
SO_LINGER is set and for SMC_MAX_STREAM_WAIT_TIMEOUT otherwise. An
exiting task doesn't wait at all.

The last reference to a socket can also be dropped by a kernel thread,
e.g., by the delayed_fput() work. Nobody waits for that close either and
no signal ends the wait there. The delayed_fput() work can't release any
other file meanwhile.

Use sock_close_has_waiter() so that a kernel thread closes the socket
like an exiting task does. Note that the data that is still in the send
buffer may be lost then, as for an exiting task today.

smc_close_shutdown_write() is only reached from shutdown(). It has the
same test and is converted as well. So a kernel thread doesn't wait in
shutdown anymore either.

Found by looking for other users of the test that inet_release() had.
Triggered on an unmodified kernel with SMC-R over soft RoCE between two
network namespaces and a peer that doesn't read. The delayed_fput() work
waits for two seconds per socket without SO_LINGER and for the linger
time with it. With this patch it doesn't wait. close() and shutdown()
from a task wait as before.

Fixes: b38d732477e4 ("smc: socket closing and linkgroup cleanup")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/smc/smc_close.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/smc/smc_close.c b/net/smc/smc_close.c
index 736abfbd2aaf..807625479e95 100644
--- a/net/smc/smc_close.c
+++ b/net/smc/smc_close.c
@@ -204,7 +204,7 @@ int smc_close_active(struct smc_sock *smc)
 	int rc = 0;
 	int rc1 = 0;
 
-	timeout = current->flags & PF_EXITING ?
+	timeout = !sock_close_has_waiter() ?
 		  0 : sock_flag(sk, SOCK_LINGER) ?
 		      sk->sk_lingertime : SMC_MAX_STREAM_WAIT_TIMEOUT;
 
@@ -470,7 +470,7 @@ int smc_close_shutdown_write(struct smc_sock *smc)
 	long timeout;
 	int rc = 0;
 
-	timeout = current->flags & PF_EXITING ?
+	timeout = !sock_close_has_waiter() ?
 		  0 : sock_flag(sk, SOCK_LINGER) ?
 		      sk->sk_lingertime : SMC_MAX_STREAM_WAIT_TIMEOUT;
 

-- 
2.53.0

