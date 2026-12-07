Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671876;
	b=G+kyK1YjwRofSA4lzQuorm9KHfvSQ1VDx2hMXzOzs5kotWBy17AJXooZKKg3AFnHQ+Ra
	 QBRW0uDZ0BYrnU7dKSz26m6J0DU1uTTGzMmVRFGXLoO96z6CDdsV1brjMWlEETgPxja+M
	 hVxX999IjF7ZimpUiG9HebpPj5mHI6NX9GOMLo9wF1HeDemKmYUD6+xWUD8GTd+FIXa3M
	 b5i1B7CBF1Wh553w71jbrgjZrx85eyb6pUj/RKFTpQ1r1Xx84Ltefh8r/VG6JoSIZEqUv
	 0Y7secgpKlUuo5TPHQenBpZMpwk8XpSGrLMSnTn9J6Iytz8is/OjuRC4tv7CTbByCbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=wbwyeuO/A2HSFE229hUX4NJKD0wJyJVX1GTm6m1E77o=;
	b=QMM8xhrwQzjF3lHOXsXPzw2nA8JbrIXE6205hLW0TvwsEUWPXJWYjYkcD78bYGz7EJle
	 UnlAF3RUI7yrHi3gfG/hppKp3zmuVJ0l6gltqlAxbOTRAPpdECEkszcjOzQ29VxhFDylb
	 Z7wVzNFvp5ZAL/IFkvHsEz0jpUkJtFYa19Uk5OFFKTGCifUMCbyjt1RB+Qy8IgOc96bz3
	 difkW+iRyhWzuGOVD92j2VHTtJoNHF2X9cYuoytsWPGIZ62PflWvzr6pHLWhTzTplu6E+
	 DtinImXWyOidOJsPZ0O/EpPRC/Dwg5rXYqYnSJTWePtbtqqyiuv9ThT8Pdl+oYSOr0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FTel2tEd;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F016606A31D
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 19:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F016606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jmoroni.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FTel2tEd
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d846fd50aso39511cf.0
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 11:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671875; x=1797276675; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wbwyeuO/A2HSFE229hUX4NJKD0wJyJVX1GTm6m1E77o=;
        b=FTel2tEdjTQAhv40Kq9rS8KtTClyLt/5soyYO1t0qkgY+M0ItTbiKN+7x6yjxqswzi
         4gLJ/WCmZ5ZbNFRbGNjlRi28mH/NYT/FoVGqav94zAN3fgBS/MGGxiVjKqKNSGSwqw7b
         QXBDTfKgRC1Gh0Vv1PGYT6dlCJbwTj6cwRUHBE3NcEha118//h/eA4M8Th7zvr5yfjid
         vUBpxLKfIsclMY99oqmG5Kkl2OfFjsSzD3CmvWFFK6+RBYhMzzliTHivLpDiHBwpJA+Z
         ikCI4Z6qTvYAJm+qp42eWKxCMwftRxF6Grrb1NdoIY21mvC6Ea7YiZliFWl/F8uvYmdT
         Y06A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671875; x=1797276675;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbwyeuO/A2HSFE229hUX4NJKD0wJyJVX1GTm6m1E77o=;
        b=Ti+M8+kVtBa0ymy9axcxGNo/5dYGM9/pyPZV4U5oFTC9iQO4dKbb5pfQdEAXq6v8lY
         fqQ8/87e9tk05XTwzBS9KAKH8Gb7Xts2e8yCRPoNQPTTPva5LDXNEWst0wFmLNWvC3Sl
         ID2SNZzwez81zF3ZGyn7xgBEkV26A2hfbsXmwuuAzpHaE+bz7LwWo8Z1jfn3ghZMCQK/
         agcFg9avv0kHVMFLzEFPgWRBleIO62ov1uhaKnbS75SCFE53PEcrB/jRD6+MIQCEezlV
         rlhrnZDNEj+7tAsBnsUUUA2CPBjaJ5DGAYTl25UTIaDJmAvL4YeM3QVBzB4gUsNXrWOv
         Fbjw==
X-Gm-Message-State: APuU4Z8ZY2s5tSGe4M1hii/HuAiBw5s8FwRz2i+f3jBVO12oWNluhxom
	uhKlrCQZnmker0zeZLIjxBRL42WYVFxoiWz9iYPNME/NefVpX0ev/7BBuNDNUMgS9e0Xt5BlyAH
	Y92JoiTXwRQ==
X-Received: from qtbfu16.prod.google.com ([2002:a05:622a:5d90:b0:54a:2b74:c80b])
 (user=jmoroni job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5f0f:0:b0:55b:c808:63f9
 with SMTP id d75a77b69052e-55e3859833emr218598901cf.8.1796671875027; Mon, 07
 Dec 2026 11:31:15 -0800 (PST)
Date: Mon,  7 Dec 2026 19:31:13 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207193113.3151137-1-jmoroni@google.com>
Subject: [PATCH rdma-next] RDMA/irdma: Fix PBLE size overflow
From: Jacob Moroni <jmoroni@google.com>
To: tatyana.e.nikolova@intel.com, jgg@ziepe.ca, leon@kernel.org
Cc: linux-rdma@vger.kernel.org, jdz@google.com, 
	Jacob Moroni <jmoroni@google.com>
Content-Type: text/plain; charset="UTF-8"

get_lvl1_pble() computes the allocation size as total_cnt << 3 in 32
bits. Registering a non-contiguous MR of 2 TiB or more with 4K pages
makes the shift wrap, so only a small (or empty) PBLE allocation is
made and irdma_copy_user_pgaddrs() writes past the end of the chunk.

Fix this by doing the shift in 64 bits. Also, have irdma_get_pble()
reject a count of 0 or a value greater than the PRM can ever provide.

Fixes: e8c4dbc2fcac ("RDMA/irdma: Add PBLE resource manager")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
---
 drivers/infiniband/hw/irdma/pble.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/irdma/pble.c b/drivers/infiniband/hw/irdma/pble.c
index 0c2c5e96a05a..75f85ac24a80 100644
--- a/drivers/infiniband/hw/irdma/pble.c
+++ b/drivers/infiniband/hw/irdma/pble.c
@@ -414,7 +414,7 @@ static int get_lvl1_pble(struct irdma_hmc_pble_rsrc *pble_rsrc,
 	struct irdma_pble_info *lvl1 = &palloc->level1;
 
 	ret_code = irdma_prm_get_pbles(&pble_rsrc->pinfo, &lvl1->chunkinfo,
-				       palloc->total_cnt << 3, &lvl1->addr,
+				       (u64)palloc->total_cnt << 3, &lvl1->addr,
 				       &fpm_addr);
 	if (ret_code)
 		return -ENOMEM;
@@ -458,6 +458,7 @@ int irdma_get_pble(struct irdma_hmc_pble_rsrc *pble_rsrc,
 		   struct irdma_pble_alloc *palloc, u32 pble_cnt,
 		   u8 lvl)
 {
+	u32 max_pbles = IRDMA_HMC_PD_CNT_IN_SD * PBLE_PER_PAGE;
 	int status = 0;
 	int max_sds = 0;
 	int i;
@@ -465,6 +466,15 @@ int irdma_get_pble(struct irdma_hmc_pble_rsrc *pble_rsrc,
 	palloc->total_cnt = pble_cnt;
 	palloc->level = PBLE_LEVEL_0;
 
+	if (!pble_cnt)
+		return -EINVAL;
+
+	/* A PRM allocation cannot span SD chunks. */
+	if (lvl != PBLE_LEVEL_1)
+		max_pbles *= PBLE_PER_PAGE;
+	if (pble_cnt > max_pbles)
+		return -ENOMEM;
+
 	mutex_lock(&pble_rsrc->pble_mutex_lock);
 
 	/*check first to see if we can get pble's without acquiring
-- 
2.56.1.987.g2ec0ab4260-goog

