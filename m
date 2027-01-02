Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798904138;
	b=Y9AMhkgu20Y0gvlbLL70jrQEhKJGnpHi6HjZRwpJvsQ1xcV2+/dBvVzHaQi7zY2YJQde
	 cHU1tiAM/874GpJX4ZPFoAHjZ+O8a/5hr+PAHYM5S7LNSTRH+y4TqPyKhbF2BFdNjAO46
	 ylc4Q4HnXDW0EQ5zH4YoAmidoIdDxIdiseWQsmBBF689szRmXhJzHWxFeOr77gXH/CRaj
	 xlm55z8yBhKeMAvAWNXmgOBuqb84BZvZFxF3RpCBIVzhpS4jz1qqBeUPTkku9vJg45Rj1
	 HLJDb9794N6MkyMtmuARbEDiCn3LJ58gDmYkiZ3f3FG9crPLeBjTR3G1+S84TThyvUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798904138;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=3I1OODXagyYMktlZS/0PVfR8X5l8uwjZANK5Dn7pjBw=;
	b=i55VEDnG0h8DzD6r4Y4tiNsk6YsMdTUuSxWANH7m5Xb43WwCTqHlNSkzXxr0qsRMO+c4
	 xmVqnXZFsTwKheMNgW+dqMMlzRR0cRrlAzVLYeeSyis2WdxYcjQWNrXdiNH8faRS+CCYj
	 A3OJk5FZUiQY3IfckVCqOglm9MS6a0sX1TQctcaydCmPJkvuEFDfjW6jeqzpoBq2/jjoE
	 +Ig9NC4RQgmfkH42FNgXJiHMUr4NCA5ntjSTggj2EsdHYzyRhG0lCtfimcrQrUBUwelbo
	 TZC1lqMXqy/4bQ3L7ZCwEZ9tJKeXj8jZHL4T4D+eAC8i55LLSTpN5otPmpmYHZYxdlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lFgRZUA0;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98834606A31F
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 15:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98834606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lFgRZUA0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=3I
	1OODXagyYMktlZS/0PVfR8X5l8uwjZANK5Dn7pjBw=; b=lFgRZUA0lqpe3dIemq
	VZheYuvfNfmfswhk+qqeIMVmtE0nY/wLgzyCgn7SB9U9bYWGbFd0LT9pKhyQTS0q
	S4DHTJ2GK25ykezafJU/6hKutPM34OYBsa72FftkUPltWIVQ5Hz64/0n7EX9Jchv
	8P7JL1Yd0IymywtQjMXGQH8fw=
Received: from asif-Lenovo-Legion-Y7000-1060.taile08325.ts.net (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H9AvGTlraTUaSw--.51804S2;
	Sat, 02 Jan 2027 23:35:13 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: bharat@chelsio.com,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-rdma@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] RDMA/cxgb4: Clear max_ird on all rdma_init() failure paths
Date: Sat,  2 Jan 2027 23:35:07 +0800
Message-Id: <20270102153507.1625295-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3H9AvGTlraTUaSw--.51804S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruryxJr43Ww4xXr1kAr15twb_yoWDWFb_KF
	WUCF1F93yUCF1FkFWDKFnI939Ivw1qq3WxXrnIq3s3Aa45GFn7J34kGr95Ww47ZFWxCFW5
	uFWDXryxGFZ7CjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRtJPE7UUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hF76Ws5GTHDwQAA3V

c4iw_destroy_qp() returns qhp->attr.max_ird to the device's avail_ird
pool, so max_ird must be zero if the QP holds no IRD. rdma_init() only
ensures this when alloc_ird() fails. Clear max_ird on these two paths
as well.

Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/infiniband/hw/cxgb4/qp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/infiniband/hw/cxgb4/qp.c b/drivers/infiniband/hw/cxgb4/qp.c
index cff7f4b4519e..929d6b06c362 100644
--- a/drivers/infiniband/hw/cxgb4/qp.c
+++ b/drivers/infiniband/hw/cxgb4/qp.c
@@ -1762,6 +1762,7 @@ static int rdma_init(struct c4iw_dev *rhp, struct c4iw_qp *qhp)
 
 	skb = alloc_skb(sizeof(*wqe), GFP_KERNEL);
 	if (!skb) {
+		qhp->attr.max_ird = 0;
 		ret = -ENOMEM;
 		goto out;
 	}
@@ -1829,6 +1830,7 @@ static int rdma_init(struct c4iw_dev *rhp, struct c4iw_qp *qhp)
 		goto out;
 
 	free_ird(rhp, qhp->attr.max_ird);
+	qhp->attr.max_ird = 0;
 out:
 	pr_debug("ret %d\n", ret);
 	return ret;
-- 
2.25.1

