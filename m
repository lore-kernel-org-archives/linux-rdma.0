Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881086;
	b=D7Q9z5eO04WwOjAjtQRFZ2x9at8KjdLX/5Dsmkp5ixSSM1LNm4IrkB9TU6HPLrs4Ca4x
	 fbLNttk7Zswa7GQDbGRl/zMyX3JiTyT/U3nIPVrq4mnpuJL1ZgOWfeX5kqPxDlEQPfwZv
	 UZIF7a0fB2FRDL7ltHKRPQZCyDgkt3hKXZYLm6PPbaH3dPxzInUr6CXZ9y+rBxE8wwYkn
	 PUg5CLgpdULeBtOQOSEFlAphtYIJ5F7PX6I/4Ab4+B8v+fjhtE64SiMKt8Ql5v4RyuDWj
	 pYL9/GQCblyyPqm9UxADu3r3VyDGAewWz7FCRbnqDspi2Z2RdOlpbpTJD15gN1aI3Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881086;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7Eq0CN4veEknQEyAA2EaxCNVhEmYfOysEJFC3vFKZPg=;
	b=elGVaS0buP5oVoWumKHqEQDcHVDuRhSFGTXlikBLpuQVPID1wBgmYUwPw5t6Faipk/rw
	 JXSzOCeGxVCmjVoZ11CAa2Ot+5lqmE3Hti7aVqm5hm53iNCkrFng3K7KRyCbkNcoq5AnM
	 cSlaCoVS8KPFZUqqgMl27uZbUhk0cr1ng1DRIgk7oqsU5FKg22LDaa7qOcfBYNPFV8wwt
	 h31rh8hDzI1aonMV7S0POAKCpkuMn52qjOfr3Ckp80ClGcb/3OIrhYqvdUMObYn5qQ9+w
	 znQ5H05ExRn3W6y1cvMXMVhisZX0K/Q85/YJq9b52XE0/Lg+FcQneOIT6PqxqgapoZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EY21b6au;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539A6606A31F;
	Sat,  2 Jan 2027 09:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 539A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EY21b6au
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=7E
	q0CN4veEknQEyAA2EaxCNVhEmYfOysEJFC3vFKZPg=; b=EY21b6auuHtB2h6KVm
	bLm/qf8nd7BccyCgaXMR06o+BiyBk5Y2Ya5lJdnVxGPaMzBlpwG+XfkYFIkQdsfM
	uAhg3cJR5EfTzCuUAs0hPQVzJ2a0CqsPiDWyTAWZKD3DPR8iFz3MBRzORcdwAakB
	M24kxCCvt8QXwveEmM8TGqE+E=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD336sjvzhr4l0PSA--.3416S2;
	Sat, 02 Jan 2027 17:11:04 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: dennis.dalessandro@cornelisnetworks.com,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] RDMA/hfi1: enforce RLIMIT_MEMLOCK in pin_system_pages()
Date: Sat,  2 Jan 2027 17:10:55 +0800
Message-ID: <20270102091055.3277873-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD336sjvzhr4l0PSA--.3416S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtrWDAr1DtFy3Cr4rtF4DCFg_yoW7tr4xpF
	WxCF4YyFWUJay29Fs2kan8CryfA3yDCr47GrZ3Jwn5ZF45WrySkFZI9F17tFyDGrn3Cr4j
	qr45tF95Cw45ZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jgDGOUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9wnidms4vylz1AAA3I

pin_system_pages() calls hfi1_can_pin_pages() and evicts cached nodes
via sdma_cache_evict() when the check fails. If fewer than npages are
evicted, it falls through to hfi1_acquire_user_pages() and pins the
pages anyway.

Because hfi1_mmu_rb_evict() skips nodes with kref > 1, an unprivileged
user writing to /dev/hfi1_* can bypass RLIMIT_MEMLOCK by keeping SDMA
buffers in flight while pinning additional pages.

Check CAP_IPC_LOCK and RLIMIT_MEMLOCK up front and fail fast when
npages alone exceeds a finite limit. For unprivileged callers with a
finite RLIMIT_MEMLOCK, reserve npages atomically in mm->pinned_vm via
hfi1_try_reserve_memlock(), pin directly via pin_user_pages_fast()
with FOLL_LONGTERM to avoid double-counting mm->pinned_vm, and release
npages - max(pinned, 0) on short or failed pins. Skip reservation
entirely when CAP_IPC_LOCK is held or RLIMIT_MEMLOCK is RLIM_INFINITY.
Run one bounded eviction pass targeting max(npages, min(deficit,
U32_MAX)) without looping, and flush pq->handler->del_work before
returning -ENOMEM on a real RLIMIT_MEMLOCK excess. Soft cache_size and
per-context quota overages are still evicted opportunistically so
pipelined SDMA workloads do not fail spuriously.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hfi1 hardware.

Fixes: 5511d7810752 ("IB/hfi1: Add SDMA cache eviction algorithm")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
v1 -> v2:
- Remove the unbounded retry loop that could livelock under concurrent
  writes and stall synchronize_srcu() on fd->pq_srcu on non-preemptible
  kernels (reported by Sashiko AI review).
- Flush pq->handler->del_work before returning -ENOMEM so invalidated or
  completed entries queued for deferred removal release mm->pinned_vm
  first (reported by Sashiko AI review).
- Enforce finite RLIMIT_MEMLOCK for unprivileged callers via atomic
  mm->pinned_vm reservation (hfi1_try_reserve_memlock()) and direct
  pin_user_pages_fast() so there is no double-counting window, no
  overshoot or mutual rollback, and no spurious -ENOMEM from transient
  cache_size or per-context quota overages (reported by Sashiko AI
  review).
v1: https://lore.kernel.org/r/20270102073254.3210822-1-junlin_0118@163.com
 drivers/infiniband/hw/hfi1/pin_system.c | 82 ++++++++++++++++++++++---
 1 file changed, 73 insertions(+), 9 deletions(-)

diff --git a/drivers/infiniband/hw/hfi1/pin_system.c b/drivers/infiniband/hw/hfi1/pin_system.c
index e62b4d9c7a0f..39a54f8296aa 100644
--- a/drivers/infiniband/hw/hfi1/pin_system.c
+++ b/drivers/infiniband/hw/hfi1/pin_system.c
@@ -4,6 +4,8 @@
  */
 
 #include <linux/types.h>
+#include <linux/mm.h>
+#include <linux/sched/signal.h>
 
 #include "hfi.h"
 #include "common.h"
@@ -111,32 +113,94 @@ static struct sdma_mmu_node *find_system_node(struct mmu_rb_handler *handler,
 	return container_of(rb_node, struct sdma_mmu_node, rb);
 }
 
+static u64 hfi1_try_reserve_memlock(struct mm_struct *mm,
+				    unsigned int npages, u64 ulimit_pages)
+{
+	s64 cur, new_val;
+
+	if (npages > ulimit_pages)
+		return npages - ulimit_pages;
+
+	cur = atomic64_read(&mm->pinned_vm);
+	do {
+		u64 base = cur > 0 ? cur : 0;
+
+		if (base > ulimit_pages - npages)
+			return base - (ulimit_pages - npages);
+		new_val = cur + npages;
+	} while (!atomic64_try_cmpxchg(&mm->pinned_vm, &cur, new_val));
+
+	return 0;
+}
+
 static int pin_system_pages(struct user_sdma_request *req,
 			    uintptr_t start_address, size_t length,
 			    struct sdma_mmu_node *node, int npages)
 {
 	struct hfi1_user_sdma_pkt_q *pq = req->pq;
-	int pinned, cleared;
+	bool cap_ipc_lock = capable(CAP_IPC_LOCK);
+	bool enforce_memlock = false;
+	u64 ulimit_pages = 0;
 	struct page **pages;
+	u64 deficit = 0;
+	bool need_evict;
+	int pinned;
+
+	if (!cap_ipc_lock) {
+		unsigned long rlim = rlimit(RLIMIT_MEMLOCK);
+
+		if (rlim != RLIM_INFINITY) {
+			enforce_memlock = true;
+			ulimit_pages = DIV_ROUND_DOWN_ULL(rlim, PAGE_SIZE);
+			if ((u64)npages > ulimit_pages)
+				return -ENOMEM;
+		}
+	}
 
 	pages = kzalloc_objs(*pages, npages);
 	if (!pages)
 		return -ENOMEM;
 
-retry:
-	if (!hfi1_can_pin_pages(pq->dd, current->mm, atomic_read(&pq->n_locked),
-				npages)) {
+	need_evict = !hfi1_can_pin_pages(pq->dd, current->mm,
+					 atomic_read(&pq->n_locked), npages);
+	if (enforce_memlock)
+		deficit = hfi1_try_reserve_memlock(current->mm, npages,
+						   ulimit_pages);
+
+	if (need_evict || deficit) {
+		u32 evict_target = max_t(u64, npages,
+					 min_t(u64, deficit, U32_MAX));
+
 		SDMA_DBG(req, "Evicting: nlocked %u npages %u",
 			 atomic_read(&pq->n_locked), npages);
-		cleared = sdma_cache_evict(pq, npages);
-		if (cleared >= npages)
-			goto retry;
+		sdma_cache_evict(pq, evict_target);
+	}
+
+	if (deficit) {
+		deficit = hfi1_try_reserve_memlock(current->mm, npages,
+						   ulimit_pages);
+		if (deficit) {
+			flush_work(&pq->handler->del_work);
+			if (hfi1_try_reserve_memlock(current->mm, npages,
+						     ulimit_pages)) {
+				kfree(pages);
+				return -ENOMEM;
+			}
+		}
 	}
 
 	SDMA_DBG(req, "Acquire user pages start_address %lx node->npages %u npages %u",
 		 start_address, node->npages, npages);
-	pinned = hfi1_acquire_user_pages(current->mm, start_address, npages, 0,
-					 pages);
+	if (enforce_memlock) {
+		pinned = pin_user_pages_fast(start_address, npages,
+					     FOLL_LONGTERM, pages);
+		if (pinned < npages)
+			atomic64_sub(npages - (pinned > 0 ? pinned : 0),
+				     &current->mm->pinned_vm);
+	} else {
+		pinned = hfi1_acquire_user_pages(current->mm, start_address,
+						 npages, 0, pages);
+	}
 
 	if (pinned < 0) {
 		kfree(pages);

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

