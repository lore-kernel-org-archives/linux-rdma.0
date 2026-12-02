Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234360;
	b=QgcZX/DlKgHwfzgv1R8SYoYCJkCLfEgmK7UMog9G3AfSJYXy5coeZ2G8e6370WseWnR1
	 TmLmqSnI2IyDq0u9sxugb3XIlCqMg6SZb7FS6OyI+o8V1DQxFtvPMF6/k5+nQ319uFQna
	 +CFvPpDvUfwbLYc6dWPxXn3YkkGN82p+xeUy+Flh1EKNSuShLqtcQIyVUjZaBFWOiXMJh
	 i9vJZ7LMTd5WxZNDQz2BUiiDEHbXsuPMJBJS0ud2FkNyoqgCIIuI6PcjGABSNi3p6S6Ka
	 iEgsZXXGdVHUxUn7PJmQs3V6NoNGWyCXkGnMXK3D824+aErrPVn5esV/oQTtvunVUlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cUQSNTA9tzrCZyUbZNDRfJBy2drVzp2dkawB8wYlexw=;
	b=XYY9Ykl0zuJ9KMk7tbrAulw+yldGxbNT87b5+doeqfKVKnEyo55nVHgeMp0gcGQwLs7d
	 Ke1kPfqWhI2FfhLVZWPtKO7qwgRPJEK69J1wz73bVDnAvClgw8HOWmuXomNk2MvTZIQoU
	 Q4CwzyIdlY7Dcoy4vFOtqRQA/FXmwTXfYgwRB4vdQzf2RpUsxzJmjp2/EKmHxQDxwwAeb
	 /hShkxthQG9033lZXFzxISl96lK44Sllac4FeMStV/b1Um86GKKBPXgKZimz02Mx8MXOt
	 lBmYPhc3wGrvf0XVHfYaOIUVtSHEokO2iQAn0jutqpzubYKM79tEQYhT97/Coue3vTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODFzHYhw;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0D9606A339
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 17:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0D9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODFzHYhw
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-19305bcb6d5so1845293c88.0
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 09:59:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234359; x=1796839159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cUQSNTA9tzrCZyUbZNDRfJBy2drVzp2dkawB8wYlexw=;
        b=ODFzHYhwWRbUFjlqb3sjP1vgE0BK14CPGhx+HxaL0B8KbDksSxzMkGZvrgUEZKzrS+
         BhJ0tzAjtIUce30U6NhebbElxWYiHjlaqTuY2mtptXiLoCxozb4LyYUhmvVRXcJqXuP7
         quuMTIT3rH/zfhrwWN+65SJphBW9iroAnyEeMS8N1lSQEB06gGkEGVQHu/UIMxUTcK8d
         w75Gq2KSUq2PC610O7YAn/RO7VdUxKssJFQQLEAthbrZ5tok4UaZf16mCYDZ7a7Y1W6d
         57eU9MWeCDhZVY2zWGz0pw/7fQ0PXF93ftFKbZYzE7h1EmnObaR6hlZUJlCN4IAjMr8b
         wPnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234359; x=1796839159;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cUQSNTA9tzrCZyUbZNDRfJBy2drVzp2dkawB8wYlexw=;
        b=zwdglwUcladwBHmTIB4Ht8q7zs70AlkA/axLUlJ+ukeQ1S5nUqTu0kN1Vle4JmH2qP
         4z28NRJ8Ibl9muhpYSw+WfGmAkXbup+sNCqP8jcPPsC/6aiEYkPuydMhe96x1QD0a5UD
         IN7sUYuJdPlK8SKRCFR4NT+3ufShkr8uFT8UmBFpXlAnZakaoibNqy4pNctdoEXCZPHw
         z04p3+JjZYnn1o4uEi3QW6FQA0bTlX6nKRaai0dpQhsXf7zkZ3Fv+adtaIkWe0ncdVv9
         VEy2OBPZ2f6UiP/ae8tfb/+Z2p2IZrBt8oBpV11UeMfUzUdkS+OIq1qoapyBqckosdPa
         GdJA==
X-Forwarded-Encrypted: i=1; AL+hErF1y8bLdRCU6CO171m1bLt+jfC4G/dc2az51xGM3HV0SaT7oBD+DZfGJj1SmgrBJGW31TujmJ4aaEMj@vger.kernel.org
X-Gm-Message-State: APuU4Z+hhKNDYVwFhlwupXZm8bg+rR0XNw2gHd42ZrXUEqA1blerTqKp
	SS9MOF81B2A007X6/SsQ5+TZ9eZJvhKxs7FebpvkD8Td6FfYfiRsg9Uy
X-Gm-Gg: AZFdTZfPfuEkRgB6CC4o/sHErBg7rvkCmlWgjV2Ep3zJziXot71s5yEAAdmu0K6aRxR
	3D0C+RQjCU2m+rt5mHLd6mAfz2IKoNvxJRmoRZ3zkh7nuuqpWqm3Iy1Be6X9a4j8GS0dZv0N01C
	UE3zZnljxMYV1TfgsLVaPJlNCt4CStTcBDnJBQ8ldhSD+0v9e6GcSnImuLXRbE6Wb0Kxf44xHME
	dbJ830ZYEmpDIFBp1XAgJnRQsmcPyaO1X3sUIVQ3foO8ERcbafa75mmVfW0Z3w62vc3O0i2TV6h
	ZbYGgbI6MX3K4MLeNS2wFp7rmviqFZhKDDobnPJDTHods2N0JMmAxFa2vwbkhU6fks+/s9Nb9Aj
	5stqLnCgJbx4FvgLfPfpJsGHEI9BvqSP9uCAATkkH/3s0oi3eJY5bs5966rzLz4OZBs6GdZwBgi
	yCDU+x3XezeU3P8M8dZugTIJkpinbJeAGK/h0j42WHOOUepPG9RFXf+UR5cJjY3D8BrdWOt1xNC
	nKycN9R0hcYPUBIS82HpN3Ej1gCHu8eL6NOJxBahDU72KUvh+yVJbM7P1cbiZ0Jw8KB4JpuUViP
	uUH+viEQFjD89ZowjJsFUVrQi7NPv9qjLD02MQp3ZVvprFiTbG7+KBtW
X-Received: by 2002:a05:7301:6188:10b0:386:9ba8:2864 with SMTP id 5a478bee46e88-3869ba82acfmr33514669eec.0.1796234358897;
        Wed, 02 Dec 2026 09:59:18 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm152475446eec.11.2026.12.02.09.59.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:59:18 -0800 (PST)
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
Subject: [PATCH net] net/smc: close non-accepted sockets without holding the listen lock
Date: Wed,  2 Dec 2026 17:59:08 +0000
Message-ID: <20261202175908.4136866-1-zhangjiayi1014@gmail.com>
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
and take the lock again afterwards. The listening socket is already in
SMC_CLOSED at this point. Since commit 185a4caeecab ("net/smc: fix
TOCTOU race between smc_listen_out() and listener close"),
smc_listen_out() checks the state under the listen lock and closes a
new socket itself instead of queueing it, so the accept queue no longer
grows. This patch depends on that commit. accept() and poll() cannot run on the
socket any more because the last file reference is gone, so nothing
else walks the accept queue while smc_close_cleanup_listen() empties it.

Fixes: fd57770dd198 ("net/smc: wait for pending work before clcsock release_sock")
Reported-by: syzbot+621fd56ba002faba6392@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=621fd56ba002faba6392
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Tested with the syzbot C reproducer and the kernel config of the
report, 5 QEMU instances of 10 minutes each: without the patch all 5
report the lockdep splat; with the patch none of the 5 reports anything.
The net selftests were not run.

Mahanta Jambigi's series "net/smc: keep clcsock until socket release"
(net-next v3, posted 2026-12-01) adds a comment to
smc_accept_dequeue() saying that the child and listener locks are held.
With this patch that is no longer true on the cleanup path from
smc_close_active(). The two do not conflict textually.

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

