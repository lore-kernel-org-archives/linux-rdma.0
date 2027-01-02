Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875197;
	b=mpUJ8ugOMymQCSWN6S+X26ZhIdtxIQuws1KjI3/mvWRG39EjroXvo96VUCDrOsd47/sU
	 VN1+s9Gy3i5YJIVkzaczmyJOCQwoGqNHqaXG+CrSb3y5STE8McZRR4aYpNKdCZ08pkKRM
	 hFn2/f6zbCb6HCmDHfnHwrfdai5KqiixMtOgSYQRTKy9XjsnTQgk9v14eu+4JBm94qMfw
	 9E67ASAZfAeJ0W7n2aqrWMEWuEsPit01MoaOj8lg+PjM7Nakfr2fKt8KpWPXUskqZgbc4
	 j3lXttWTVNiGJtTaocgrrNpcNmSDHcDa4iFXKeyb3fXVkNwhJYjdNCaKSnuh9Xzdgjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875197;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=K3H2RdxEcjsbui2W8ivdQ9MElAZX22uo8OXhotbAvd8=;
	b=Py56KKxiTO5uTdt0GaGs0VYMx6XxyJcEztPUQCdQyM+kuGIfG1KgagKfuW8+FAriYn+V
	 A8Hh7tzzBkE563C/tJ4Mnq0iZjdllIEKfFZXCJuwAROQ0OF/zK+/SRMVGIOnZDCXjREgE
	 Y7SFA1zX6vRM4sKqGnR648sMoS2rxYfpnQpG4MK9+Aj4aofleA9pDjVCsgs4Dce2Pcli3
	 ujrm55Uk2ymtIx0Ntm1L6NEdLCjNI6BDJWJXyLQr9AdvylkA+QrVwRaTSVZ0mMozvjVGg
	 ksRHzWR4+aShyAwoyq8BHy/s3PDH6MKD1wJUMVkf0EU0FFFGfZ1CxytAitHXl2xN+vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UqehZVMX;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446D4606A31F;
	Sat,  2 Jan 2027 07:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 446D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UqehZVMX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=K3
	H2RdxEcjsbui2W8ivdQ9MElAZX22uo8OXhotbAvd8=; b=UqehZVMXS0wZKDkGja
	82AsdvcSwHa2Z4qSJwkkLwxPBMiGGy4jAccw72DS/Qw292rsCOhrGQ4Z2lX0f0fn
	YrF0q2u5VcFb4KPkWGmHyCPoDBbd9bF3fH5Ja90fy3vTuD1kJhq2fJu/UbSdNWpz
	lwReTUUfkNHIacMi+cCSv6iDc=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3fx0pqDhrerUNTQ--.16810S2;
	Sat, 02 Jan 2027 15:32:58 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: dennis.dalessandro@cornelisnetworks.com,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/hfi1: retry SDMA pin after any cache eviction progress
Date: Sat,  2 Jan 2027 15:32:54 +0800
Message-ID: <20270102073254.3210822-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wD3fx0pqDhrerUNTQ--.16810S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFW8CryfWr1rtr4DZry8AFb_yoW8CF17pr
	yxGFyYyw40qayav3WUKF1ku34xA3sFya1xKry8Zwn8C3W5WrW2vFnxKFnrta4DJrZ5Cw4a
	qr4Ut3Wq9w1DZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZcTQUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC3AodsGs4qCq2MgAA3u

pin_system_pages() calls hfi1_can_pin_pages() to enforce
mm->pinned_vm, n_locked, RLIMIT_MEMLOCK, CAP_IPC_LOCK, and cache_size.
When that check fails, it calls sdma_cache_evict() and retries only if
at least npages were evicted; otherwise it falls through directly to
hfi1_acquire_user_pages() and pins the pages anyway.

Because hfi1_mmu_rb_evict() skips nodes with kref > 1 (held by
in-flight SDMA descriptors), eviction can return fewer than npages or
zero. Reachable from write() on the hfi1 character device, a process
can pin more pages than the configured memlock and cache limits allow.

Retry hfi1_can_pin_pages() whenever eviction releases any pages
(cleared > 0), and return -ENOMEM when eviction releases zero pages.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hfi1 hardware.

Fixes: 5511d7810752 ("IB/hfi1: Add SDMA cache eviction algorithm")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/infiniband/hw/hfi1/pin_system.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/hfi1/pin_system.c b/drivers/infiniband/hw/hfi1/pin_system.c
index e62b4d9c7a0f5659dcc693a7151aab2d21db56f8..71fc451bd246996a63a2575295d289e0701d5bd4 100644
--- a/drivers/infiniband/hw/hfi1/pin_system.c
+++ b/drivers/infiniband/hw/hfi1/pin_system.c
@@ -129,8 +129,10 @@ retry:
 		SDMA_DBG(req, "Evicting: nlocked %u npages %u",
 			 atomic_read(&pq->n_locked), npages);
 		cleared = sdma_cache_evict(pq, npages);
-		if (cleared >= npages)
+		if (cleared)
 			goto retry;
+		kfree(pages);
+		return -ENOMEM;
 	}
 
 	SDMA_DBG(req, "Acquire user pages start_address %lx node->npages %u npages %u",
base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

