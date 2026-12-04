Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363530;
	b=i0sPX5hdF/rODIpE/dxkeDPFwAU0i2BE1C9veJv5gs8fHQIU+XscjMuD/9o4D+reQrux
	 aVlxBIbJuzC3mSZEtUzGOtdn/O3xxTSissLwpCScVvUrDCIld0IsFnOsvQH5lYoAE2Au9
	 tgpnQ+PcV3ZqI7x5leYl8u2CTlf/sVwXASMhXqSygnGtaW1/rp2OfMe7feBpa5SbIymIB
	 qX+5OzHBjuquMo9/kmM3gwAQPSpkGcTlnIZBm/P0fUU8zSbsJBhwvAj5LvbpF2WdMt0LT
	 ZV6nAAh9Z2r7tI3cWVoLsEtW8IGkqiEX/H7atuB9ON8BG1ZMzEIseLU+uxoEcIr4VCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aIFVGm6gLy3z2oFlin6aT/5lSnhK6n3May9RAynEL7I=;
	b=d1hos+Rm0PvWryNcY763TEKglVijjDi+BwIUQ2TG/7ehjNJT0iFBwFEz77PZj7Bjv5P7
	 hse9hxb1xJdpmBdn1X+m35Oh4d2wICesL3NwoWFX6ZUNIoK0oASTe5bPDRg4j3hfsrAsC
	 yO2icEVxVnCoQMXfwGijFXbE/G6Y+SmvX1sP6t2zP5aALP3L9U7f7hi+Qizd/fuFd0OGX
	 /6toai10agoXmbdKb/7MLPqoQJTVKS555DRRVcu4InNt7gGqciP1nQMtenDKw8bQifiZH
	 fFaaR6FUjKNDCgvI3rvQyPInnmS9rIR+R3wF6h4Q0GV8G4MBcySD1eKvCyXj0x9XEcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLGtdy9I;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0DC606A330
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 05:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0DC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WLGtdy9I
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-33e48934fa8so84216eec.0
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 21:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363529; x=1796968329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIFVGm6gLy3z2oFlin6aT/5lSnhK6n3May9RAynEL7I=;
        b=WLGtdy9II6XHcaiXTiFaqNmB7SKlQEekvMGpRzejk23nW+WE4xHfv2P0EBMwZD2Gni
         6Q6m6nHre6WKiyWLQ9uG6OoC9NuJCPi6Y8ZvHvs3D8X+D4C4kiA9FEedYqnDOptqvuem
         EBXeiMpesohgQtywEBXBvC6oU+0jroa51wGyXjaUmK/ddaLHPK4xvBCjkD9rdJwr5w6T
         6dzZTHQCw0ZiXqF++Iq5zf0J5DQE21V1djcnN52zUC46JFgZlvxDY+Jxi//1+/bAbxfx
         G1DpS1qVVp6nhpV5LL2jfrXttZb/ia9hjOOjN14kIrgy4I+TaLNAsUxbGZZdpcPcR9VT
         dmRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363529; x=1796968329;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIFVGm6gLy3z2oFlin6aT/5lSnhK6n3May9RAynEL7I=;
        b=JZQjEJd0xIzcqWhUjndy3TIKOwxN/Z1sohaXQLfuFXdFybTM4+kpqtjpgt9TAhWrUS
         LUlPGPgrmh8kvU4pGQU0S9BsEbkSA9tHyg3RnjSxsGc0eQoMdvvuCrv4U5umDw0kfz4+
         3Ah0gQXZq/dyEWgClb3k3G4n7n5MTdfrwKEUO2h3u+3R9WcY4chxqS9yAC9ehHlmYUAj
         DfaL/uofzHVYGoH9SCN2ypLBB1Y5V1CJKaTqXjW6C8SbABKfXivQ7D4IKvxOVmMqbvUs
         VFQ8fUa1pgKjlaQxhwI/MK9UWal+ybFid97fHeeIKm5Lls0OKtBdBr9DAs6O9ssxtL6G
         Tn+w==
X-Forwarded-Encrypted: i=1; AL+hErFcx5qxKZdgYLcAmGUbBzRBljd+zOW7iyYaSk8IdFnQJIyrNZcvqIKGLjLeu1ahOv09yBMW5A9VO3y2@vger.kernel.org
X-Gm-Message-State: APuU4Z8004T90//2xFK9hTeDdCoFLQJMgelgqS5QiFjaiYxCK0G1HfwF
	SbPl7yHi6BMGK4DlSbMmQxJt4y/yWPy/Ui7fjeNcnDbLpkMYnCVeGdfy
X-Gm-Gg: AZFdTZfLiVr85ABxFvJ+DVwPbwAvQcAdTzn+0OkhnsGZ5DQCGPB6ore9K9rLXoFzk0q
	Lb2+4mfquSyWik3IczuE9Iz0h6hTJJHIl3byP/s5OW974+/jqQ9J4AEn39CbbeOyEJpC9RzCHqI
	3JXyAwHCRyCUHpPzaWXl+2puCAEQVqGMe67VOfPgAy+xICx0rKLjPaBDR+kA4KCG7e7GgtZdW/3
	UI+tnSkDFGYRA8cDXbwS9ml4HuWKUciT2jHHU+hs19jIm7w4B/f54jIKZBo8ubcMvVHPgFZI9bF
	lVCM0OLhWmK2zMTF/9sA1qaftQNsIuNp9Y/euzIsl7gYFgG+7El88YMDMoWXhz5J67qiAlAxcdn
	8my95Wy18LtUqzIXMe4zFo2x7HSsmA4fylANBZUzFZTF7b1E+N3PYqr5dXz1pK6EXayNKr8EHJr
	jMh5TywPEHA2xBTIfiKHwncyRLcs2/XTBbTkHj3duJ/jfS94hdsqlL9Yw4DaGj90gqwy4wpmVJ5
	F7Qqs6APtpvUjJuRNBQ9UKWFxaxya7Hf7MseDm56EsIITpEs1oa8QL0Mwlrx3yWiCH+0hpAONWk
	FRXhkCSkIMv3rI3qPsmQ9DlYVMPEyPGFhpMlcsSizCZwn3gpwdmMDnNR1Q==
X-Received: by 2002:a05:693c:60c6:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-387521e2745mr1194265eec.31.1796363528655;
        Thu, 03 Dec 2026 21:52:08 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm3716077eec.1.2026.12.03.21.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:52:08 -0800 (PST)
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
Subject: [PATCH net v2] net/smc: close non-accepted sockets without holding the listen lock
Date: Fri,  4 Dec 2026 05:51:58 +0000
Message-ID: <20261204055158.1897592-1-zhangjiayi1014@gmail.com>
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
for pending work before clcsock release_sock") added the
cancel_work_sync(). Because smc_listen_work() holds the lock of the new
socket, that commit made __smc_release() drop the socket's own lock
before smc_clcsock_release(). smc_close_cleanup_listen() still calls it
with the lock of the listening socket held.

A socket on the accept queue has already passed that point:
smc_listen_out() puts it on the queue under the listen lock and does not
take that lock again. So this does not deadlock today, but lockdep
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

Fixes: fd57770dd198 ("net/smc: wait for pending work before clcsock release_sock")
Reported-by: syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=621fd56ba002faba6392
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
v2:
- changelog only, the code is unchanged: say why the accept queue
  and sk_ack_backlog can be emptied without the listen lock, why
  shutdown() cannot reach this path, and that a backport needs
  185a4caeecab (Mahanta Jambigi)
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

