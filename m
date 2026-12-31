Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704186;
	b=rmcFx4kLDrDSZC/CTlbVIp8Nrm6C/+HkEUbsIbxdo0NDdhwrgURLX9CxsaW4eLxcVwM2
	 GyD6eqcW4yl1exLHfgbNw/KSw2ZNBcPex5P2lKde9iOl+FJ0gH7y5DF8axj7rNVinqIt2
	 O1tcwVtoTWEvUEJvh+erb/O7iqZhb4428Jnb6sG1YE0w9QvjomDslHhxyacoN2Mev9NLS
	 LR4PMPN22vP4cQMBQrFc5x+8FEA2MeyRuzYrDROcasa7cTUevEsqmahZZq6BV62zH2EVr
	 IWF3TOyb+kzQ7c16ILFA+THyb5EhUlomAipYr5yu+rnCSLkGYqz8c2DvCtYcxw46PiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704186;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Mailer:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=1USPCsX7Qqg2CuHZfRBfm30waCQSnpD8WVFLmtlMcEg=;
	b=GgJKbKybqw5CKaaszYnbvOhzMJZlppzx/3bQxg5T/PO4mKQTiiBaaBdDtWLgudiYtdlW
	 cA2G0mJgsXrY3do8iMHzNh+TwfxnzY5ryMgsLiDMpaBUvdLmW44oXoYo9d5EXhzSRSOzR
	 d2IkzApqOr9as/jOjsr3x+hEAbpXuEDNz979YyfBcF/UGmLuhutQh14o+w7rt5bJvtT4y
	 Uq1EymyfAsoskfDjzh/3VUxeGv5pJ/n7nM0kVHVMJiBSgpF9n2B3PVqgQurr3LjomcWRm
	 9MWmzQgZz0Tj78+QBgIXg2cZu8WFGizSgz/d0MLlTXpkypI+E63SmZVNfb+aMpEivrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="S3SBY/sC";
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6154F606A31F;
	Thu, 31 Dec 2026 08:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6154F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=S3SBY/sC
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=1USPCsX7Qqg2CuHZfRBfm30waCQSnpD8WVFLmtlMcEg=;
	b=S3SBY/sCKZ/cnexC2grKEm36WudJHB7F8MFbwwhzuexrP8yaSFyaB1CnINvdCareBQ2A5RGvC
	OgsjH8tntBwdzJtoEQwOcFWEviIn7hgIQzSuwYg404DffRDphwSBVpLwRRGwf4rYCu+ODPopZbI
	PqbghL9aNsbgZSapxdwBgYY=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4k0KBv6D5dzmVVR;
	Thu, 31 Dec 2026 16:01:11 +0800 (CST)
Received: from kwepemr100017.china.huawei.com (unknown [7.202.195.25])
	by mail.maildlp.com (Postfix) with ESMTPS id 5A3D840597;
	Thu, 31 Dec 2026 16:03:00 +0800 (CST)
Received: from huawei.com (10.67.175.36) by kwepemr100017.china.huawei.com
 (7.202.195.25) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 31 Dec
 2026 16:02:59 +0800
From: ElaineLai <laiyuhui@huawei.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <lishaoquan1@h-partners.com>,
	<tanghui20@huawei.com>
Subject: [PATCH] RDMA/cma: Fix AF_IB address comparison in compare_netdev_and_ip()
Date: Thu, 31 Dec 2026 07:34:04 +0000
Message-ID: <20261231073404.2114326-1-laiyuhui@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemr100017.china.huawei.com (7.202.195.25)

From: Lai Yuhui <laiyuhui@huawei.com>

compare_netdev_and_ip() compares destination addresses only for AF_INET
and AF_INET6. Any other address family, including AF_IB, falls through
to "return -1" even when two keys are identical. This breaks the total
order the rbtree comparator is supposed to provide.

An rdma_cm_id with an AF_IB destination on a RoCE device is inserted
into the global id_table by cma_add_id_to_tree(). Because the comparator
never returns 0 for such keys, node_from_ndev_ip() can never find the
entry again, so cma_remove_id_from_tree() silently skips it while
_destroy_id() still frees the rdma_id_private, leaving a dangling entry
in the rbtree. The next cma_add_id_to_tree() traversal then dereferences
the freed object in compare_netdev_and_ip(), triggering a KASAN
slab-use-after-free.

Handle AF_IB by comparing the GID (sib_addr), matching the existing
IPv4/IPv6 behavior.

Fixes: fc008bdbf1cd ("RDMA/core: Add an rb_tree that stores cm_ids sorted by ifindex and remote IP")
Signed-off-by: Lai Yuhui <laiyuhui@huawei.com>
Reviewed-by: tang hui <tanghui20@huawei.com>
---
 drivers/infiniband/core/cma.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
index a8723848d..56e45bbc7 100644
--- a/drivers/infiniband/core/cma.c
+++ b/drivers/infiniband/core/cma.c
@@ -480,6 +480,13 @@ static int compare_netdev_and_ip(int ifindex_a, struct sockaddr *sa,
 				     &((struct sockaddr_in6 *)sb)->sin6_addr);
 	}
 
+	if (sa->sa_family == AF_IB &&
+	    __builtin_object_size(sa, 0) >= sizeof(struct sockaddr_ib)) {
+		return memcmp(&((struct sockaddr_ib *)sa)->sib_addr,
+			      &((struct sockaddr_ib *)sb)->sib_addr,
+			      sizeof(((struct sockaddr_ib *)sa)->sib_addr));
+	}
+
 	return -1;
 }
 
-- 
2.34.1
