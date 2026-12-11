Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959815;
	b=XeFErh2yPbjxinpDwl/MzVNeNAe0Qfp9ycbn64Qq/pnh5PPZoiO1RIUpvvohh007z74A
	 Fb1YFG9J8tjJ/b0lzMyBKci2n4Oa/4zv/kbPCkyQ/IsQvdE+NHVXtX1lB+ofAQPDVCmdF
	 YuT/Yuf89xei/ag+FHK44EkcjrN7pw6yDWbHvjpk8tTDLzm2eGqRmTWVRriXVfp45zSOG
	 pJAhknDItBmaAgWwtVSEeZtfUD82d27Zn+Rw2EmvKZJN5enZWBdbbFWn3TjIp3lQLiaKE
	 f14wU0W7Ew9x66uZS3O8XiOSY5wy6F4A9xAlida91tM0zYDLMCaBb2YI9JKUH172PaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yEk9gYCSQMk7MhCcEKERrDMxvCY9l7MEU3gCrm5sKx0=;
	b=WffF/026BI8k49Z+dsbQjna54rIDWYpjdJSxwoLk8WWN4IluxXHGmtZCTA4bLjrWPtyy
	 AXJ3xr7X9CmXlIr13Ouo2Wrnp9+wyQA9wzhm9T8oNGW/yQLCsoutqy8ekuRZyXkkkAQZT
	 U8Kdp586x5TReFwCMUA5H45LcsXZGAKuSEdWQaiTk7xXTzePlFqFMrI9SnW49XmkYv8KU
	 GhorAxf1RK70nsXYuDid7IeuZaFN9ddfL4BtdtuiWvqUJf7MMXp+KReP+lZGivpiDHIy9
	 LWHi2zYZ1YBjd5gr5tbKhZsU33X5SEnr+p0yTCEhvLuoVQf+uRAbtPpNt71v6E/pPkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvbF1TAU;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CABE606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 03:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CABE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dvbF1TAU
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so98913eec.0
        for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 19:30:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796959814; x=1797564614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yEk9gYCSQMk7MhCcEKERrDMxvCY9l7MEU3gCrm5sKx0=;
        b=dvbF1TAULp6M90XmU336OU3eBVeuUhudrD7i4VO2Rp5ufhff+Js6+s05NiVD6/J8L3
         La9aW9uE7XZ7K89FEc74TsABQNr8K2aPhaxEb7BltI5DsmJuw0A+WP5qM3Kya/A1a6HT
         auy8KwomGvNJQ4shq2zMCTwH21VekvQOE5b2EzxNBYr+ChHbruHUTyaSCGjyr3yqNr+9
         jkF6eZq/D9SumWBHBQCsLTmYAjN57XN1JW0PF6hR8CfQX3EuhHKd4GCp9N63MO/7vXMq
         Kbx1khGSuNVouvYQ02+Izf04+hAVJxG4ts4CaD/EZ5mfZCNla/SKWTlwyyr9z3SSRYrT
         g7wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796959814; x=1797564614;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yEk9gYCSQMk7MhCcEKERrDMxvCY9l7MEU3gCrm5sKx0=;
        b=1k05XfIX/mJ/n6v7XZHb78QAOjjUfAXhcdeTJW3NIZUlquokHq91VsWMI04byNo5zI
         FCzoTNK4R5sSqP92hEs98rSvlorwbKwhQrgI2sUf7eFXYzjMUeTq70r1dawFLGQymiCE
         ORi7XWmROCmsCNcZLenQpFR/zNE2FNA6qzr6H6AbYXvWM5wujoaxvb4QEgwkJwdyMSmH
         4ZtyCwvi8MvfTJt/Q94MPMWmAu8f4qCiJ4uI3sHTZ/fgMW+kzEr2Iylhb1nwtIS780I/
         s4Zq6GnYRwuxuazvDtwHBAhtVA5HEV2+QMbbdv8BjsIN2PlutRxIleaIEmOMnWC6ya2B
         LwIQ==
X-Forwarded-Encrypted: i=1; AL+hErGpXwaTZpshP+IU5MN0iVmeOeN1hdb5CH0WbLQpijRb9r+cFIwJs38ev0nN6yw+FDfpCpZysZcoegiL@vger.kernel.org
X-Gm-Message-State: APuU4Z8B3NVhg+OUUXBiDBx9CoWlhNJ6TUFrQqbFtiYBf7AVcoWqMXd+
	2P4ZDmP20JqNi5tLS+fBjM3Xu0MqX77ZL9c7yop4haxMNKOQEu18FFB3
X-Gm-Gg: AZFdTZfeoMUlSgUGOGB8Yyb4AEmGoP5Z41JpkvXt+tRBZYErZynOFw6XhREMWjCljPB
	2rGyOOA0ZStaqzvrEpGC5YqpNlcm/B3HgHsi33WQguAAmnhda3ovBfgUpc7XKqyt7mLjyChQtVO
	jjcQzQjg9WYjklWaZ0XFmsLcIKiG5ZjFrFKmGqN7RvZPYM+yY/AoFmVeTNNRcDsK9Zd2r9CPFu3
	ZKVvztmKJNL14WqgZuakBYw8eXgSlUHKx2xFxpRTwBFF+V+ebcZnAwzoTf9tE/dIgDoUHjzmv+q
	EPTZc2VRVNAgTF88XzjztF888y65TjBUuNlch52FFzRYfOanqtFT1SzTeQTySM0/49A6gbgK7/q
	4ckHCZTWPI3adS6QHMmMXcoH8Sy65UYsDgosyF+LhaJjdyr7ISkEvHPuaszSKU7Q0Z9d693YzNW
	rBS/P7splcgn6rG+qWkri4zw+7ekMHPz8wOUFn3WCyOD2Ai0Wa5+QErjz7c7ST4SOCeitefjA1/
	2e124CGP1Jydiku9Ep8gkYU+TJgNzaf/DElcpWelLpTyVoCUzWZQqu1BzXNrBDDLAZBoUUqWY16
	X42sXwgKPkG+K5ZPD+iwbf0Qw4eyw+QkOHAKuYIp2i/WQ4PdU2k0vP6jeg==
X-Received: by 2002:a05:7022:b182:10b0:1b5:5a81:d388 with SMTP id a92af1059eb24-1b614d5315emr1238506c88.4.1796959813813;
        Thu, 10 Dec 2026 19:30:13 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c276c1sm1059484c88.9.2026.12.10.19.30.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:30:13 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Thomas Gleixner <tglx@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-rt-devel@lists.linux.dev,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] lib/irq_poll: Fix list corruption with preemptible softirqs on PREEMPT_RT
Date: Fri, 11 Dec 2026 03:29:56 +0000
Message-ID: <20261211032956.1256337-1-zhangjiayi1014@gmail.com>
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

Since commit 3253cb49cbad ("softirq: Allow to drop the softirq-BKL lock
on PREEMPT_RT"), PREEMPT_RT kernels without
CONFIG_PREEMPT_RT_NEEDS_BH_LOCK no longer serialize softirq processing
on a CPU. irq_poll_softirq() runs with interrupts enabled while it reads
the head of the per-CPU list and calls ->poll(), and it can be preempted
there. If IRQ_POLL_SOFTIRQ is raised again in the meantime, for example
by irq_poll_sched() from a completion handler, another task on the same
CPU can run irq_poll_softirq() from local_bh_enable().

irq_poll_softirq() assumes that nothing else works on the head of the
list in that window. The second run finds the same irq_poll at the head
with IRQ_POLL_F_SCHED still set and calls ->poll() on it as well. When
both ->poll() calls finish below their weight, both call
irq_poll_complete(), and the second list_del() finds the entry already
deleted. With NVMe over RDMA on rxe this happens right after the first
connection:

  list_del corruption, ...->next is LIST_POISON1 (dead000000000100)
  kernel BUG at lib/list_debug.c:58!
  Call Trace:
   __irq_poll_complete lib/irq_poll.c:53 [inline]
   irq_poll_complete+0x57/0x190 lib/irq_poll.c:73
   ib_poll_handler+0x90/0x310 drivers/infiniband/core/cq.c:159
   irq_poll_softirq+0x21b/0x580 lib/irq_poll.c:110
   handle_softirqs+0x1d9/0x6c0 kernel/softirq.c:669
   __local_bh_enable_ip+0x16f/0x2b0 kernel/softirq.c:325
   __alloc_skb+0x1ae/0x7d0 net/core/skbuff.c:700
   rxe_init_packet+0x235/0x7c0 drivers/infiniband/sw/rxe/rxe_net.c:599
   rxe_requester+0x1109/0x42d0 drivers/infiniband/sw/rxe/rxe_req.c:805
   ...

For an RDMA CQ the list is not the only casualty: the two ->poll() calls
share cq->wc in ib_poll_handler(), so the second __ib_process_cq() can
overwrite work completions that the first one has not handled yet.

Serialize irq_poll_softirq() on a CPU with a per-CPU local_lock_t, taken
with local_lock_nested_bh() around the whole function. The head entry
stays on the per-CPU list while ->poll() runs, so the lock has to cover
->poll() as well; on PREEMPT_RT, tasklet_action_common() also holds a
per-CPU lock across the tasklet callbacks. A second run on the same CPU
then waits until the first one leaves irq_poll_softirq(), and the first
run is boosted to the waiter's priority if that is higher. The time
window of a run starts after the lock is taken, so a run that waited
for the lock still gets its full time. Without PREEMPT_RT the lock only
adds lockdep annotations, and with CONFIG_PREEMPT_RT_NEEDS_BH_LOCK it is
never contended.

Fixes: 3253cb49cbad ("softirq: Allow to drop the softirq-BKL lock on PREEMPT_RT")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Found with a test that runs NVMe over RDMA on rxe in one guest (nvmet
with an rdma port, the host connected to it, four I/O threads, and a
thread that deletes and reconnects the controller every 7 s), on
syzbot's PREEMPT_RT config with KASAN and lockdep. Unpatched mainline
(292ac9b693fa), QEMU:
  PREEMPT_RT (no BH lock):              3 of 3 runs crash as above
                                        at the start of I/O
  PREEMPT_RT + PREEMPT_RT_NEEDS_BH_LOCK: 0 of 3, 150 s each
  !PREEMPT_RT (PREEMPT=y):              0 of 2, 150 s each
A test-only check in irq_poll_softirq(), which WARNs when a second task
enters it on a CPU while another task is still in it, showed the two
runs directly: ksoftirqd/0 was still in irq_poll_softirq() when an rxe
work item entered it on the same CPU from local_bh_enable() in
__alloc_skb().

With this patch on the same PREEMPT_RT config, a QEMU run of 300 s
(259k I/Os, 35 reconnects), and three more runs with the previous form
of this patch, which read start_time before taking the lock (170k to
260k I/Os each): no crash and no lockdep or KASAN report. The same test in kGym (a QEMU test platform built on syzkaller's
tools, 5 instances of 10 minutes per job): unpatched 2 of 5 crash; with the
lock taken before start_time was read (the previous form of this
patch) 0 of 20.

AI tools assisted with the analysis, the code and the changelog.

 lib/irq_poll.c |   16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/lib/irq_poll.c b/lib/irq_poll.c
index 08b242b..a3ddb90 100644
--- a/lib/irq_poll.c
+++ b/lib/irq_poll.c
@@ -11,10 +11,18 @@
 #include <linux/cpu.h>
 #include <linux/irq_poll.h>
 #include <linux/delay.h>
+#include <linux/local_lock.h>
 
 static unsigned int irq_poll_budget __read_mostly = 256;
 
 static DEFINE_PER_CPU(struct list_head, blk_cpu_iopoll);
+/*
+ * On PREEMPT_RT without CONFIG_PREEMPT_RT_NEEDS_BH_LOCK, softirq
+ * processing is preemptible and two tasks on one CPU could otherwise
+ * run irq_poll_softirq at the same time and both poll the head entry.
+ */
+static DEFINE_PER_CPU(local_lock_t, blk_cpu_iopoll_lock) =
+	INIT_LOCAL_LOCK(blk_cpu_iopoll_lock);
 
 /**
  * irq_poll_sched - Schedule a run of the iopoll handler
@@ -77,10 +85,13 @@ EXPORT_SYMBOL(irq_poll_complete);
 
 static void __latent_entropy irq_poll_softirq(void)
 {
-	struct list_head *list = this_cpu_ptr(&blk_cpu_iopoll);
+	struct list_head *list;
 	int rearm = 0, budget = irq_poll_budget;
-	unsigned long start_time = jiffies;
+	unsigned long start_time;
 
+	local_lock_nested_bh(&blk_cpu_iopoll_lock);
+	start_time = jiffies;
+	list = this_cpu_ptr(&blk_cpu_iopoll);
 	local_irq_disable();
 
 	while (!list_empty(list)) {
@@ -133,6 +144,7 @@ static void __latent_entropy irq_poll_softirq(void)
 		__raise_softirq_irqoff(IRQ_POLL_SOFTIRQ);
 
 	local_irq_enable();
+	local_unlock_nested_bh(&blk_cpu_iopoll_lock);
 }
 
 /**
-- 
2.53.0

