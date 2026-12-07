Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657730;
	b=X/N5mx8sgrz3A9dqfTBMU+3/bzX5dvoEhpFJ66vZGUaLb2TtFy+sIJZmU4K5xwhAQzas
	 FfAN7jgC/Ijxn05NDCKh4A2ohB534uH2dg0nj1hdO6LlVZuhL4f9JwTSqNpTM/CtxqfJK
	 CLW0wf9qUu9pTRF9CWzhnaOpi+F83JeLIaw5XdqZdArSf1RIoLxU5p/1F9EjsNIjjhsFu
	 YxxNV0y0085zuw11sv9NiQcKKtakwiwKUBd1UTYjqG/BvDCa43BkcVz5JRZcmTC2hu/NU
	 NGaccGepdwN3OggK+wV8+wLY2ztPJE5n2iltMkvUiNwItHySwd01R3puHDnNz1UE8Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657730;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PKRSApU85atUBzwEqtjN/RIe4A4YAMl2BDSOEKpuEvI=;
	b=0FsuwCbFhBFD2Wzqb9nWRFI5k5iRBHWGLM2YrCFsZYp73XNIc3fj925CMci14N3S/F1G
	 K+/Kb9xHjLDQYQ6egJKAdZEBLr7v0BfwOeGE3YzYz7x1S65cgAu/b216mGXXLActRWkS1
	 gI8mTtf+IB2fAxc0lzX01gVSxGVtxqjFEbfC1wsuJ8t2p1A215qs3l6VIR8q2YPfSwQWE
	 k/zhN3MaPWdYlzLZoGEbH5BPqKeA4pb8BtkNIE+gbz8CAjaKEvPgft2j/F+fx/eJwiDnl
	 Lq3VBmRPUWQDcN3U6h3fNciWoddu6pcCa7HU4xjz9ey5oRwsiK2stW85vahVJQPxIhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pwlthmf+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325CF606A33E;
	Mon,  7 Dec 2026 15:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pwlthmf+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796657729;
	b=IovelQQpOG6mjnBiGQPFT5ZqFk+DZdLben8KzMsePu1ogMB5TPlqa7cFehkipUUYKbEG
	 u6NtchDmOh9h0CzUYazZTmwv8uW+ersKcu9OX5kW4gs7a+D8Ctn9pJjf2UtDsJxbpg3aK
	 TSpwkmX+kNzsVVyQ1dDJR5bX8LxR8CflBJRZeMCPnlnDUG+S6oi6Eil9jLd2pacexAwP+
	 ht5j2O6Ohk3pe0MOlNj+mRtmWvGrGI1qZcsiX97GulGGxkZScoDqsQVhK9dICygB+st2I
	 wWm7+GQ5ZSgjyPpVSn3BFJ5iCs81dcaMMSQLorm0mc1jaly2vs+9EybjG0gMuk21BMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796657729;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PKRSApU85atUBzwEqtjN/RIe4A4YAMl2BDSOEKpuEvI=;
	b=pphPBuJrJ8x5yL34gr1/Fd0ndyQNKMt9Tq+94GoSkvep47o+gKoFKBzl/yNvqDNwXWQ3
	 4Q1HagfVfqW2JvqSpuhf6qFUxe8ydBflEu8HCV5c/APT63HyRyWXlkpGNQZRg+0TH7So4
	 j8bBpJ/FAkBQEb87M6Kq7g6IGW7ze+oIMAvjyyJ47oW1J52Qbv7JQ5wiGH9dpk7xCrW2L
	 g7cu5rvp1jjAWVrQVrK9y33YVatYCpKqaOTLzJnFOqV/7Z5c5vYZRDtOCiciLcMsmLj47
	 mvtIObTVOffcam/8gdW7qagDpImstLswigm7F2BixrGx2NP3FyW7ysb7zGwX50ssyvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3EF701F00936;
	Mon,  7 Dec 2026 15:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657729;
	bh=PKRSApU85atUBzwEqtjN/RIe4A4YAMl2BDSOEKpuEvI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Pwlthmf+b4+LyJxZphCVOYs+XqfRrH3SdHkMFpLjSdJ5XJrmA4AmFQj3PhvLA5lIO
	 f5uAYKCMy7TTH+Pm8YAWT3oGNm0OYrtJHknfZ0OTaF7cBjtcytiEcLg5/HbYfmMbw5
	 H83jYS/GYBrQd44rCUk8onGtlZ+cLZwuTDBKdmslp4MLDiInhT+Cm0xEr7lQH/ZscI
	 PCL62ub3qwRL+FfMYc8GLv2gGFxPU5suWjYSbXNvrqXq0mPbR1fvldfctRviu4z+f8
	 4xnMCqlmp+tv5woy/mhYMij1qYN0xmr/FeOP5kLtTXr1gSEBHHMFuzT4MuJzp4ngkk
	 J/gp81ySTwdDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 94E7B50DC3;
	Mon,  7 Dec 2026 15:35:28 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 15:35:27 +0000
Subject: [PATCH net v2] net/smc: deregister the MR when SG mapping fails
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
Message-Id: <20261207-smc-mr-v2-1-84586876eece@gmail.com>
X-B4-Tracking: v=1; b=H4sIAD7SFmsC/yWMwQqDMBAFf0XeuQFdSYT+injQuNUVTCWrIoj/b
 mqPMwxzQjkKK97Zici7qHxDAnpl8GMbBjbSJwbl5ArKK6OzN3M01nYl+d5Z1xZI8RL5I8czqhF
 4RfOXunUT+/W3wHXdoECRTm8AAAA=
X-Change-ID: 20261207-smc-mr-55b32cd656a1
To: dust.li@linux.alibaba.com, alibuda@linux.alibaba.com, 
 sidraya@linux.ibm.com, mjambigi@linux.ibm.com
Cc: pabeni@redhat.com, linux-s390@vger.kernel.org, tonylu@linux.alibaba.com, 
 kuba@kernel.org, vulab@iscas.ac.cn, willemb@google.com, horms@kernel.org, 
 edumazet@kernel.org, netdev@vger.kernel.org, guwen@linux.alibaba.com, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657727; l=2138;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=x7TVtBoS7zuG47ZjcL3vxDh92s1Zwy7nnAqv1esVPZw=;
 b=ZVT+XJ6zXapBvmzpXTuWGF47uzM7Gwb1zVBC209d2J9UejO2iu1WgUE7mSL+c5dKT1KWKZ4bu
 YQ84/lJRWvEAa/q9L8ExTbTAn/6x4OUsBQ/nCXRBcAudjyBxvJOV1ZJ
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Wentao Liang <vulab@iscas.ac.cn>

When smc_ib_map_mr_sg() maps fewer entries than the SG table holds,
smc_ib_get_memory_region() returns -EINVAL with the memory region
still allocated and its pointer left in buf_slot->mr[link_idx].
The caller only undoes the DMA mapping and frees the SG table, and
because buf_desc->is_map_ib[] is set only after this function
succeeds, smcr_buf_unmap_link() later skips the buffer.  Both the
MR and the pd->usecnt reference taken by ib_alloc_mr() are lost.

The stale pointer is also harmful: a retry takes the "already done"
shortcut and treats a memory region that was never mapped as valid.

Deregister the memory region and clear the slot before returning.

Found by code inspection. It has not been seen triggered.

Fixes: 897e1c245773 ("net/smc: use separate memory regions for RMBs")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
Reviewed-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
v2 is Wentao's patch from November, resent with the review comments
addressed, since no new version came:
- Add the "net" tree to the subject prefix (Mahanta).
- Drop the malformed Assisted-by line (Dust, Mahanta).
- Say how the issue was found (netdev bot).
- Add the Reviewed-by tags given on v1.

I found the same leak independently and checked the fix. Compile
tested on x86_64 (W=1, no new warnings).

v1: https://lore.kernel.org/netdev/20261104022812.1484233-1-vulab@iscas.ac.cn/
---
 net/smc/smc_ib.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc_ib.c b/net/smc/smc_ib.c
index daaa8a72da90..fa21d269196e 100644
--- a/net/smc/smc_ib.c
+++ b/net/smc/smc_ib.c
@@ -735,8 +735,11 @@ int smc_ib_get_memory_region(struct ib_pd *pd, int access_flags,
 	}
 
 	if (smc_ib_map_mr_sg(buf_slot, link_idx) !=
-			     buf_slot->sgt[link_idx].orig_nents)
+			     buf_slot->sgt[link_idx].orig_nents) {
+		smc_ib_put_memory_region(buf_slot->mr[link_idx]);
+		buf_slot->mr[link_idx] = NULL;
 		return -EINVAL;
+	}
 
 	return 0;
 }




