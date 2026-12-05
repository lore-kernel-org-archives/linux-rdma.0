Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796459222;
	b=PxVUVF+z3catsCbLr3xVxxrNRxNSFz3EhNepyFwBo+RuvKH872UWt1xzA4EMNy7Hy6MZ
	 z/w2Lm9LsaY1xCK2U9lFjIGReArpaQuUlviVYw37MwxYp0vAUBuhv+2RJAV2zIG8BKn/P
	 m6xVAlfG87K5IS6Fkv9fgPqkRFMv4/uB10aOCdRRxXHIBgilUykUx0EL78Hvd+mbyvr+G
	 M6uJbZDMTm+krWudsCgAPepnwim4+WhkkAAElR2oqq/Y1F5iUPF0AXuftcIidCZzFopSE
	 AceDdy/J/Dj5X4AAn3Il0NnUZY6d9x/arSpAYVfX+BH7QLcYhZWZiWOCr2rB5y8Jfkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796459222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vM9qxd3UnHmgbOLagJ0eyyweUYVPDPOwzUGUu/+kxYg=;
	b=c+wT2fzD/UGMvi2nEPhKNys+42qiM1qH03qM5SeScvth+uSyD1sOc4O3w7yRhx4lNYHQ
	 CpYH1+k6uRNGQ8Jv14nxB08Q+r8I7sl70O/Zm4pGaimGwA+YXreuxlIVT4evl99iFy2zT
	 b+ch1z8e0CjD5ORwQpCLO3Tn6WM0vrgW+DPWXHPL00k8hxdXSMDnIox+xJEVStxBJ65uV
	 OR8hI3fk7jAHr6IxwOfDgrGMtlITuiQhhzdQJ3z3AUvV6yVSa/vczGD4/SuDi/6O9Sz0t
	 9odrKbR5SURqG7jutPn+fKOxyAB0l/fHemav07bnvBU84mUPqJ6tzhxhixUg98zeeGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLNIi2pR;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F41A606A32F
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 08:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F41A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XLNIi2pR
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-36a6ce64b95so801316eec.1
        for <linux-rdma@vger.kernel.org>; Sat, 05 Dec 2026 00:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796459221; x=1797064021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vM9qxd3UnHmgbOLagJ0eyyweUYVPDPOwzUGUu/+kxYg=;
        b=XLNIi2pRypYluK5wUtfYdsNtQf7bqpAXJ4h2n6zJgdb3PujnFCBlJ1lV0uLsaX+qnw
         65chaOtFh0apxSf/YrJUzIiiZxSEQq3faiooGOEKoBlR9/ol7SwaqAeaOoyoUfCUTfX3
         k2FPldP336+VTLZqIoXK3qBwiitkF6jEzEyzIqsqiMv1Q7OhuK88CG7Doij08vcTqjXL
         0zSx2qXhtQlGeci/I6zmWT9pf6+JJ0Yyn2UiWCZ7S5FG5/LZeQMUW6EtM7jOLEwG2IHs
         mspCr+nRtErGF9WQ2+fZoUIeas2ZldVBhQbt8kXMvybOjyuUmjR4KtwF48aW4/Q+g4pZ
         Syew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796459221; x=1797064021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vM9qxd3UnHmgbOLagJ0eyyweUYVPDPOwzUGUu/+kxYg=;
        b=nsX5PExJolrybPGQYrSg1z5Fsxgc2RcaM56O0bzbw8JnoKph6wG5DIPCaOGQT+GYwQ
         3xapGRUDBdMmlhy03qO4FiN1Gk/uQU6iuWdGVMJp/cSSGP4dSqGqBjoE6fjt5DgISInQ
         1uW15MoNfqrgdhtV1IdtGI4QozdsPnme5hr8nqsbLR132qn1B16B09LmKkTfpO+bym39
         4/JUUNEq2UqYldbXyXBXhFs2tlX5ulo8Rhk06OI7odQBPecXNiQAjzeYbJ14JaVQ2Cr0
         nPXP2xh9ufKmGZbGAQFT/jpDSTo5obBGG9ixZ9PMO4guM46mYpi17p/YdjxigkROj7PN
         WOMw==
X-Forwarded-Encrypted: i=1; AL+hErHpMhWKq5ZZ6/2yNBRwQFLV4tay1xpGMlWKEjhwAuzR7HY3DZ7stvEf3RmwMpxOPZ2ZdGMBM2aypBT4@vger.kernel.org
X-Gm-Message-State: AB4q+uEqBzWQBrlo6VMbScpnHvSTa5Uh6aZ8ApFNU+bChOt/Jn6Gw8EQ
	w2BUxxQWRQ1utCINIyRqceFDj1LqFghHEYa7Tj9RCbkAavhNC+Mk1QpK
X-Gm-Gg: AZFdTZfecvgHJdsP0BkfejoqgYk5V8mMAxxOLaq8zFfhRYFeqM8ElujOupUzW3QKpFH
	YB4Sab4uswKyOa4woRFyMUXP07s6wNzpQ3bbmgjbOCgC5hjtX3Aj7vhR9H4uQK5HRODIB/jAb2e
	bMduDXj1d4B8uhxrWsiWvhPXpd4+tv1wctS2z7Jicwo6Pmd3qpgm/tYZ6c9C34ZepU4c9jxuzte
	GftlUv9wHZX1unK9qlhdwHxAFCyEKLRm4OqclI4V5PYOSutpqym4HJbPDFuZoieCfRyVMBTfRka
	ZpJA9NBOV3yg+39W95YKepwNGuIcCd8HNODAmxD2wfad9GzIZnBs2mO7RDk8xwdbh5rMmx7NwuN
	to1iPPKYL8Jvv58Idpye5Z6N+hFjkg+MvsYcxoJ1C3oPOQZqV5gqKK3adKqRBtiEU22IlBYOLyf
	qUq0d8h71Exf18vhgEXD1WqH9ztW2wjw/eaN13E06XhTdHq4q6U+OYOwUCx4tclmhx6Q0Wo57fV
	O/iK+yTPAOTqTDArGfZHx+KsARGq2fy19/rsTFcjPXxny/42Ic+CjD9oj/b65fpxiU1TK213aOy
	D1BfFVbohiDz4hKgcdP3TAh/hS9AjkNRFFysxpWw8Go7OPjcAYyY4vCbic9XAs7v3u670yVFrjM
	X8A==
X-Received: by 2002:a05:693c:885c:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-387521659femr4238638eec.20.1796459220465;
        Sat, 05 Dec 2026 00:27:00 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm16212496eec.12.2026.12.05.00.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:27:00 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH net v3] net/smc: close non-accepted sockets without holding the listen lock
Date: Sat,  5 Dec 2026 08:26:48 +0000
Message-ID: <20261205082648.3076069-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

syzbot reports a possible deadlock when a listening SMC socket is
closed:

  WARNING: possible circular locking dependency detected
  ...
  is trying to acquire lock:
  ((work_completion)(&new_smc->smc_listen_work)), at: __flush_work
  but task is already holding lock:
  (sk_lock-AF_SMC/1), at: smc_release+0x3a5/0x620 net/smc/af_smc.c:353
  ...
  -> #1 (sk_lock-AF_SMC/1):
         lock_sock_nested+0x41/0xf0 net/core/sock.c:3909
         smc_listen_out+0xf2/0x4b0 net/smc/af_smc.c:1941
         ...
         smc_listen_work+0x445/0x5040 net/smc/af_smc.c:2595
  -> #0 ((work_completion)(&new_smc->smc_listen_work)):
         ...
         cancel_work_sync+0xcc/0xf0 kernel/workqueue.c:4795
         smc_clcsock_release+0x5f/0xe0 net/smc/smc_close.c:29
         __smc_release+0x5c2/0x880 net/smc/af_smc.c:318
         smc_close_non_accepted+0xda/0x200 net/smc/af_smc.c:1871
         smc_close_cleanup_listen net/smc/smc_close.c:45 [inline]
         smc_close_active+0x4ff/0x11a0 net/smc/smc_close.c:228
         __smc_release+0x634/0x880 net/smc/af_smc.c:294
         smc_release+0x1fc/0x620 net/smc/af_smc.c:361

smc_close_active() closes the sockets left on the accept queue of a
listening socket with smc_close_cleanup_listen() while it holds the lock
of the listening socket. Closing such a socket ends in
smc_clcsock_release(), which waits for the socket's smc_listen_work
with cancel_work_sync(). smc_listen_work() takes the lock of the
listening socket in smc_listen_out(). Commit fd57770dd198 ("net/smc: wait
for pending work before clcsock release_sock") added
smc_clcsock_release() and made smc_release() drop the socket's own lock
before calling it. Commit 39f41f367b08 ("net/smc: common release code
for non-accepted sockets") moved these release steps of smc_release()
into the new __smc_release() and made smc_close_non_accepted() call
__smc_release(). Since then smc_close_cleanup_listen() reaches the
cancel_work_sync() with the lock of the listening socket held.

The smc_listen_work of a socket on the accept queue has already taken
and released the listen lock: smc_listen_out() puts the socket on the
queue under that lock and does not take it again. So this does not
deadlock today, but lockdep
cannot tell the listen works apart and reports the dependency on every
such close.

Close the non-accepted sockets after the listen lock is released,
together with the flush of tcp_listen_work that is already done there,
and take the lock again afterwards.

smc_close_cleanup_listen() then walks the accept queue and updates
sk_ack_backlog of the listening socket without the listen lock. The
list is protected by accept_q_lock in smc_accept_enqueue() and
smc_accept_unlink(), but sk_acceptq_added() and sk_acceptq_removed()
rely on the listen lock, and smc_accept_dequeue() walks the list
without accept_q_lock. This is safe because nothing else adds to or
removes from the queue at this point:

- Nothing is added. smc_close_active() has set the listening socket to
  SMC_CLOSED under the listen lock, and smc_listen_out() checks the
  state under the listen lock and closes a new socket itself instead
  of queueing it.

- Nothing is removed by accept(). The SMC_LISTEN case of
  smc_close_active() is only reached from smc_release(), after the
  last file reference is gone: smc_shutdown() returns -ENOTCONN for a
  socket in SMC_LISTEN, and the other caller of __smc_release(),
  smc_close_non_accepted(), only closes sockets created for incoming
  connections, which are never in SMC_LISTEN. So accept() and poll()
  cannot run on the listening socket any more.

smc_listen_out() has checked the state under the lock since
commit 185a4caeecab ("net/smc: fix TOCTOU race between
smc_listen_out() and listener close"). A backport needs that commit
as well: without it, smc_listen_out() can queue a new socket after
the listening socket is closed, and that would race with the
unlocked walk.

Fixes: 39f41f367b08 ("net/smc: common release code for non-accepted sockets")
Reported-by: syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=621fd56ba002faba6392
Reviewed-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
v3:
- changelog only, the code is unchanged: Fixes: now names
  39f41f367b08, which made smc_close_non_accepted() reach
  smc_clcsock_release(); fd57770dd198 added the cancel_work_sync(),
  but smc_close_non_accepted() did not call it then. The history
  paragraph is corrected to match (Sashiko)
- the lock_sock_nested() in smc_release() and its comment stay as
  they are; as discussed with Mahanta on v1, that cleanup is
  separate from this fix (second Sashiko item)
- add Mahanta's Reviewed-by from v2
v2: https://lore.kernel.org/all/20261204055158.1897592-1-zhangjiayi1014@gmail.com/
- changelog only: say why the accept queue and sk_ack_backlog can be
  emptied without the listen lock, why shutdown() cannot reach this
  path, and that a backport needs 185a4caeecab (Mahanta Jambigi)
v1: https://lore.kernel.org/all/20261202175908.4136866-1-zhangjiayi1014@gmail.com/

Tested with the syzbot C reproducer and the kernel config of the
report, 5 QEMU instances of 10 minutes each: without the patch all 5
report the lockdep splat; with the patch none of the 5 reports anything.
The net selftests were not run.

Mahanta Jambigi's series "net/smc: keep clcsock until socket release"
(net-next v3, posted 2026-12-01) adds a comment to
smc_accept_dequeue() saying that the child and listener locks are held.
With this patch that is no longer true on the cleanup path from
smc_close_active(); Mahanta will adjust that comment in the series.
The two do not conflict textually.

AI tools assisted with the analysis, the code and the changelog.

 net/smc/smc_close.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/smc/smc_close.c b/net/smc/smc_close.c
index 736abfb..2c98b77 100644
--- a/net/smc/smc_close.c
+++ b/net/smc/smc_close.c
@@ -225,9 +225,9 @@ again:
 			write_unlock_bh(&smc->clcsock->sk->sk_callback_lock);
 			rc = kernel_sock_shutdown(smc->clcsock, SHUT_RDWR);
 		}
-		smc_close_cleanup_listen(sk);
 		release_sock(sk);
 		flush_work(&smc->tcp_listen_work);
+		smc_close_cleanup_listen(sk);
 		lock_sock(sk);
 		break;
 	case SMC_ACTIVE:
-- 
2.53.0

