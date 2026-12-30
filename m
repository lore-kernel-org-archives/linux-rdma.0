Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621622;
	b=TMwOWlEq8Ecqf+YGUz/pg73/TWhApZtSeaTxmJvJ7SZ708Zs50v9Ahvd0k/9w2BgJQp+
	 0z6qC2mMuPj67UH0h2alfDFNvV2l8Tvdsmv0Qzg5L+No6tyVZXhNMUM5A4dcsMOVYRUtY
	 Y2H7IR6y27kntm7gLYafmYUs74ar5G1AHkNZsywoqCujyq7jABRk0SOOr2SDZOtbvf164
	 LQt1Jur6R6Lc4y3py4eo1cI1O/2WjyGH/byYrO27/C/adbo3vdtg6yT5Ijrde5Z4Qasq9
	 b1Q5YR8wzDI+SG9dHoo+46ElcyqVddjE/zV1hBWSdgfIAjlIKfZFR9uIgU+bhYRXnxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QEpZi2EgY9dDFYvKqL0almeXYZBVT7ztVafEGMWEJzg=;
	b=EIZBUx2bklt/iTNUH7m/CcrZ4ESqc0q6AvpmcFIo/0v0Qo1XyZHDmtJQzd6SvRGqajgF
	 X9Yx59oL+I8xvmiLx/TNA7cEFELKWL4KlLqX3Qdekwz1Lf92wod6wk7oMpvWjTuF6mAVC
	 vkT6e5ywxQ4z1BPbaNYjW1wredKlMdDjyhyq8rqkY/0+C87I0kRv8QNjy3G70yKw5WbRG
	 NmYSpGnSXKmnxx/rz1arkPRNNTcK4fP6UFJhQ6Eww8nXo4ab6Qus2fZmYpay1FvtEHjsU
	 Gaeq9FlmAfjB5TX2sRms4HIlVQpES1TJH7chTiw8eFVZlPer8NRH7n7emhg0VzTZFYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKm2tMmD;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D44D6606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 09:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D44D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKm2tMmD
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d03109f4cso2686732eec.0
        for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 01:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621621; x=1799226421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QEpZi2EgY9dDFYvKqL0almeXYZBVT7ztVafEGMWEJzg=;
        b=CKm2tMmDGN/2sMe7DrqJPpkHm8mfvnPXBmgAlUKjq4LgaGvYOL6yU9+LcSKVhtz0Oh
         oceu4CFtJsecGN5hR0TCzIN0BOQKQj8b/Pv6Oydt0PJtddu6UOrot0d9YGkN+kS6ehRb
         r6bl/XaXVsrkWG908Srvb2w4hwYLDJi2gRix1GXeDq57s8WUJr3K3amVeBuv/M4gna+O
         9qsJQoLxxkDfysxAtM1dfi8m8R+sKcLdBD7b/xM7Zctv/Tj67gATtiCjkmePhfLC6uBB
         aLCekCIILoZFQ/6cUNTrlj0VcrJxWIb+k6oUuGlIomT4g4DYp5tltbl1DkybV5cCD5VU
         399g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621621; x=1799226421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QEpZi2EgY9dDFYvKqL0almeXYZBVT7ztVafEGMWEJzg=;
        b=Oe/s3dMWE0VXfmAeQwhKYckfg46g/bQhhBzzc0qvGrRcCbLIMDSRwIhJgTRvyVY9IB
         ojbE4UcPIWQNkP9LkZBwmGov83pQtzNEJUnN47wOCfvQZOubsp8yZLOtGiVIeC38CU90
         ogCrirEGE7KL0NIOVhQ4MQ2saQrRWE3FyVkb+ynhFqBqWFNreFwe8A+ts65LnVCf27Kz
         qr3LeuLqdeNbPLwpGwy73Qmh4/d87I6oH4twH2koeyd2X41QQDZDwUubKTbaQ0T0rN+A
         DXUgyBbc54K2MFWDMi3lalCOLArhglY8C7V4NXHmgG/EidiolPc33oZFNcHEEZgYH6xD
         n7aA==
X-Gm-Message-State: AB4q+uEhlUJh/U0yjq49X9bCNhQr7YDTLrrFmBMIwDKVNq7qNcfqEJ6t
	DvuVot3y+C6RhPKvBcpYyxeEgvya+nTzdIfalVwOzckimO/xSLZ+66RE
X-Gm-Gg: AZFdTZcDfS5DEFqYIjV9k1BcknL98J2GBRqYSUjfYQyY6awrfYKJLHauA2LxHWsLvib
	D31k85Al+IO/6AOHAS6TZFSnTYfb9O57GC2tfJteizypOlzeYbrg73Shv+z5AUu35Cm8ziMHm1o
	/1d6QxGvta67DJqk5+DhvKUm1zOClLFBQblq10WAJsbEd+mq/P2UgvqyBdtXgmwwPsiMv57IqHW
	N+3C/AR+D6UHVI3zfLBjAwiCRenAQpULZb6ezXP3L5Ec3zvAUX/eMANqJ3FHRX8lsVo8CBiV9vs
	bpaPG8Ia0mSF2imDpVXRgMEYE192nLDdqU/EZ2N2CqvTrD9+W2XZXBjMgdn/NNxb+N1AzdZY8vU
	hdlVy5pAZSYxP4rulWDwcZHs0cqBnVtQtDb9CqTaG5WaUZHEvCagmcMW5h7hx4EvNXAo0Xa3Xqy
	ToPaiQKTAMnelpmv8Ly6ExVN7qkljW9/jTBLJnXf0OfZPcqcVxqqJOC4GcYO/9izOPhJWXx02ws
	MsVMaLZkm71V0/mUyYJWVD4IVADjDJ/UQiIVNhhtfhYaMsNgVxjkx5u0IB/rBM1HBUS8YiJwNLV
	zJ276KnVMYrr115G+bZPT46HJrdbXzHM5WVJcciIVhwDWvJvWsPpHY08fQunLz6RMZq0rJRDObx
	IXR/9Kbsz2ECB1pQy9/8OJusto4Q8lSbS3nA2lsqec1oM
X-Received: by 2002:a05:7300:7b8f:b0:38d:6912:4c01 with SMTP id 5a478bee46e88-38d691253acmr7789998eec.3.1798621620676;
        Wed, 30 Dec 2026 01:07:00 -0800 (PST)
Received: from DESKTOP-TQQQPP3 ([211.226.111.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm42270071eec.10.2026.12.30.01.06.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:07:00 -0800 (PST)
From: GeunSoo Son <soovwv@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
Subject: [PATCH rdma-rc v2] RDMA/cma: Fix a use-after-free in cma_ib_req_handler()
Date: Wed, 30 Dec 2026 18:06:38 +0900
Message-ID: <20261230090638.1013245-1-soovwv@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

cma_ib_req_handler() can use an rdma_cm_id that is already freed.

cma_ib_id_from_event() finds the rdma_cm_id for a connection request under
the global lock, but returns it without a reference. The handler uses it
after the lock is dropped. This is safe only if destroying the rdma_cm_id
waits for the handler. In two cases it does not wait:

- It is a listener that shares its IB CM ID. Listeners on the same device,
  port space and port number share one, for example when they listen on
  different addresses. When one of them is destroyed, ib_destroy_cm_id()
  only lowers the share count and returns.

- It is bound to the port but not listening. The lookup can return it too,
  and it has no IB CM ID. Such a request is still rejected; this patch
  only fixes the lifetime.

rdma_destroy_id() can then free it while the handler still uses it:

  BUG: KASAN: slab-use-after-free in cma_ib_req_handler+0xf3f/0x1f48
  Read of size 4 at addr ffff8881055201d4 by task kworker/1:0/25

  CPU: 1 UID: 0 PID: 25 Comm: kworker/1:0 Not tainted 7.4.0-ucma-stocksiw #11 PREEMPTLAZY
  Workqueue: ib_cm cm_work_handler
  Call Trace:
   <TASK>
   dump_stack_lvl+0x69/0x90
   print_report+0x180/0x4c3
   ? rcu_read_unlock_sched+0x77/0x8b
   ? __virt_addr_valid+0x29d/0x2a8
   ? cma_ib_req_handler+0xf3f/0x1f48
   kasan_report+0x9d/0xbf
   ? cma_ib_req_handler+0xf3f/0x1f48
   cma_ib_req_handler+0xf3f/0x1f48
   ? mark_lock+0x82/0x3a2
   ? cma_work_handler+0x169/0x169
   ? lock_is_held_type+0xbe/0xfc
   ? mark_held_locks+0x49/0x5b
   cm_process_work+0x39/0x136
   cm_work_handler+0x3516/0x8235
   ? process_scheduled_works+0x747/0xcf6
   ? lock_acquire+0x18a/0x2ad
   ? lock_acquire+0x19a/0x2ad
   ? cm_lap_handler+0x10b8/0x10b8
   ? lock_release+0x1f1/0x22d
   ? process_scheduled_works+0x809/0xcf6
   process_scheduled_works+0x843/0xcf6
   ? pwq_dec_nr_in_flight+0x597/0x597
   ? list_add_tail+0x40/0xd7
   worker_thread+0x376/0x493
   ? drain_dead_softirq_workfn+0x16c/0x16c
   kthread+0x37f/0x38e
   ? kthread_affine_node+0x107/0x107
   ret_from_fork+0x69/0x47a
   ? exit_thread+0x23/0x23
   ? kthread_affine_node+0x107/0x107
   ? kthread_affine_node+0x107/0x107
   ret_from_fork_asm+0x11/0x20
   </TASK>

  Allocated by task 86:
   kasan_save_stack+0x32/0x4d
   kasan_save_track+0x14/0x1c
   __kasan_kmalloc+0x3e/0x47
   __kmalloc_noprof+0x304/0x333
   __rdma_create_id+0x37/0x659
   rdma_create_user_id+0x82/0xaa
   ucma_create_id+0x151/0x260
   ucma_write+0x212/0x237
   vfs_write+0x172/0x353
   ksys_write+0xee/0x153
   do_syscall_64+0x99/0x27f
   entry_SYSCALL_64_after_hwframe+0x4b/0x53

  Freed by task 86:
   kasan_save_stack+0x32/0x4d
   kasan_save_track+0x14/0x1c
   kasan_save_free_info+0x3f/0x45
   __kasan_slab_free+0x22/0x47
   kfree+0x25d/0x3d7
   ucma_close_id+0x52/0x7c
   ucma_destroy_private_ctx+0xa7/0x50a
   ucma_destroy_id+0x132/0x17e
   ucma_write+0x212/0x237
   vfs_write+0x172/0x353
   ksys_write+0xee/0x153
   do_syscall_64+0x99/0x27f
   entry_SYSCALL_64_after_hwframe+0x4b/0x53

  The buggy address belongs to the object at ffff888105520000
   which belongs to the cache kmalloc-2k of size 2048
  The buggy address is located 468 bytes inside of
   freed 2048-byte region [ffff888105520000, ffff888105520800)

  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x105520
  head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
  flags: 0x4000000000000040(head|zone=1)
  page_type: f5(slab)
  raw: 4000000000000040 ffff888100042f00 dead000000000100 dead000000000122
  raw: 0000000000000000 0000000000080008 00000000f5000000 0000000000000000
  head: 4000000000000040 ffff888100042f00 dead000000000100 dead000000000122
  head: 0000000000000000 0000000000080008 00000000f5000000 0000000000000000
  head: 4000000000000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
  head: 0000000000000000 0000000000000000 00000000ffffffff 0000000000000008
  page dumped because: kasan: bad access detected

  Memory state around the buggy address:
   ffff888105520080: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
   ffff888105520100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
  >ffff888105520180: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                                   ^
   ffff888105520200: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
   ffff888105520280: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb

KASAN also reported writes, when the handler locks and unlocks the
handler_mutex of the freed rdma_cm_id.

An ordinary user with access to /dev/infiniband/rdma_cm, which is 0666 by
default, can cause this with rdma_cm_ids of their own.

To fix it, take a reference while the lock is held, and drop it when the
handler is done with it. rdma_destroy_id() already waits for the last
reference. If the event handler refuses the connection, drop it before
destroying conn_id. Destroying conn_id can wait for its work on cma_wq, and
the work ahead of it there can be destroying the listener and waiting for
this reference.

I led this work and used an AI coding assistant as a tool for research,
code, tests and text.

Fixes: 4c21b5bcef73 ("IB/cma: Add net_dev and private data checks to RDMA CM")
Fixes: 51efe394bcab ("IB/cma: Share ib_cm_ids between rdma_cm_ids")
Cc: stable@vger.kernel.org
Signed-off-by: GeunSoo Son <soovwv@gmail.com>
---
v2: Put the full KASAN report in the commit message, as Leon asked. No code
change.
v1: https://lore.kernel.org/r/20261227040310.891478-1-soovwv@gmail.com

I tested on 204d9a62039b in a virtual machine with rxe, as an ordinary
user, with KASAN and PROVE_LOCKING on. I have no RDMA hardware.

The test destroys and creates one rdma_cm_id in a loop while requests
arrive, and a second one listens on the same port. KASAN reports a
use-after-free without the patch, and nothing with it. Runs with a report:

  port space    without patch    with patch (60 s each)
  TCP           9 of 9           0 of 3, 925221 listeners destroyed
  UDP           6 of 6           0 of 2, 682447 listeners destroyed
  TCP, bound    3 of 3           0 of 1, 436468 rdma_cm_ids destroyed

In the last row the destroyed one is only bound, not listening.

Requests are still handled with the patch: 358375 of the destroyed
listeners had received one, and in a run with two UDP listeners left open
all 37632 connections were established. In two more runs the event handler
refused more than 30000 requests, also with no report.

With only one rdma_cm_id on the port there was no report on either kernel.

The patch also applies on top of Yoav Cohen's pending patch to
cma_ib_id_from_event() [1], which does not change this problem.

A reproducer is available and can be sent privately to the maintainers.

[1] https://lore.kernel.org/r/20261213181107.37439-2-yoav@nvidia.com

 drivers/infiniband/core/cma.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a872384..49fba7f 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -1904,6 +1904,9 @@ cma_ib_id_from_event(struct ib_cm_id *cm_id,
 				rdma_ps_from_service_id(req->service_id),
 				cma_port_from_service_id(req->service_id));
 	id_priv = cma_find_listener(bind_list, cm_id, ib_event, req, *net_dev);
+	/* The IB CM ID does not keep this rdma_cm_id alive */
+	if (!IS_ERR(id_priv))
+		cma_id_get(id_priv);
 err:
 	rcu_read_unlock();
 	mutex_unlock(&lock);
@@ -2419,7 +2422,7 @@ static int cma_ib_req_handler(struct ib_cm_id *cm_id,
 	trace_cm_req_handler(listen_id, ib_event->event);
 	if (!cma_ib_check_req_qp_type(&listen_id->id, ib_event)) {
 		ret = -EINVAL;
-		goto net_dev_put;
+		goto put_listen_id;
 	}
 
 	mutex_lock(&listen_id->handler_mutex);
@@ -2461,6 +2464,8 @@ static int cma_ib_req_handler(struct ib_cm_id *cm_id,
 		/* Destroy the CM ID by returning a non-zero value. */
 		conn_id->cm_id.ib = NULL;
 		mutex_unlock(&listen_id->handler_mutex);
+		/* Destroying conn_id can wait, so do not hold listen_id here */
+		cma_id_put(listen_id);
 		destroy_id_handler_unlock(conn_id);
 		goto net_dev_put;
 	}
@@ -2475,6 +2480,9 @@ static int cma_ib_req_handler(struct ib_cm_id *cm_id,
 err_unlock:
 	mutex_unlock(&listen_id->handler_mutex);
 
+put_listen_id:
+	cma_id_put(listen_id);
+
 net_dev_put:
 	dev_put(net_dev);
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
