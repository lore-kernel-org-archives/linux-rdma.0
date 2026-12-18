Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560627;
	b=NwE3setMSfv9dQACtd+gYMcJwsb0BXC+jHk+FkKir+l0ygT+V1w3Ro9yTRSE1SgeqqGD
	 NC4Y8UJg76sgmUS4HWN58fK9UfCfBrHzWIVi2myo4ckVobpK0Eu1no2T2LaWR1ZJ1qe9o
	 3W2qPm5RUbIXmWm4k8rsV07QNfHW1fQ1JntZ9t0uKMa2aV0jjGWCYUHhU5nX0TnN3fwum
	 vdpAoQ0aQAgTWpchryftyLhmr7LJc0OC0FF3yqaGSOjpGZEjsle3GNm0L0rPu4fho89N6
	 YnVUSDABo2UoSA+goj5xmehmgk+jIGg+iJbca/Nz6AlNNuHeQW2qyvqry3tG+ORSlgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560627;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=vd1nm2USYwKRJCZ34LElnqmuNiYknFFokx0kEZhEzKs=;
	b=S8LETnKoe1+NoXRYzaLFwnEAQeH6HluFddpH134NfgdHa0PhboMcqZlK74ORcmChYRqT
	 ZZuJEfHcXTJ1DmH0J90GXwr13WuUH1Q7cqwWeXycgr2KgqJy737CKwH2uBdHYJkIVN2RQ
	 ngECQCj3Lplgz4lZ7QwWd2FUHVH5zTlX3BuuHl/elh7zqioQES+DAKJhAWoYIQnetuPRk
	 nQ3rB6fPnTJnKyxO6YR2cZIPr7yrtkOCcNyVbvM26JeBF0f/SWtWL/nrEwvHPXxawA0Fv
	 ivh/9R8+nZiVNar0E06N2Jbsv/n7TTORQlCvlCnBMbFVT6ZzSf51DI4hpCWxuOOLX9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hisilicon.com;
	spf=pass smtp.mailfrom=hisilicon.com;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FAB606A331
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 02:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70FAB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hisilicon.com
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jrBHk1yr9z1K98x;
	Fri, 18 Dec 2026 10:22:10 +0800 (CST)
Received: from dggpemr100016.china.huawei.com (unknown [7.185.36.40])
	by mail.maildlp.com (Postfix) with ESMTPS id A95AB40586;
	Fri, 18 Dec 2026 10:23:43 +0800 (CST)
Received: from kwepemq100001.china.huawei.com (7.202.195.43) by
 dggpemr100016.china.huawei.com (7.185.36.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:23:43 +0800
Received: from localhost.localdomain (10.50.163.32) by
 kwepemq100001.china.huawei.com (7.202.195.43) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:23:42 +0800
From: Junxian Huang <huangjunxian6@hisilicon.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <tangchengchang@huawei.com>, <huangjunxian6@hisilicon.com>,
	<linuxarm@huawei.com>
Subject: [PATCH for-rc 4/4] RDMA/hns: Fix SMMU F_PERMISSION fault on RQ inline WQE buffer
Date: Fri, 18 Dec 2026 10:23:41 +0800
Message-ID: <20261218022341.2029344-5-huangjunxian6@hisilicon.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261218022341.2029344-1-huangjunxian6@hisilicon.com>
References: <20261218022341.2029344-1-huangjunxian6@hisilicon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemq100001.china.huawei.com (7.202.195.43)

From: Jiantao Shen <shenjiantao@huawei.com>

The WQE buffer of RQ inline QP is pinned without
IB_ACCESS_LOCAL_WRITE, so the device DMA writes to the buffer
are rejected by SMMU and trigger PF reset. Set the write
access for the buffer to fix it.

Fixes: dfc5334af566 ("RDMA/umem: Derive DMA direction from IB access flags")
Signed-off-by: Jiantao Shen <shenjiantao@huawei.com>
Signed-off-by: Junxian Huang <huangjunxian6@hisilicon.com>
---
 drivers/infiniband/hw/hns/hns_roce_qp.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/infiniband/hw/hns/hns_roce_qp.c b/drivers/infiniband/hw/hns/hns_roce_qp.c
index c6c0dfdbdbc3..9142dfdfb154 100644
--- a/drivers/infiniband/hw/hns/hns_roce_qp.c
+++ b/drivers/infiniband/hw/hns/hns_roce_qp.c
@@ -806,6 +806,10 @@ static int alloc_qp_buf(struct hns_roce_dev *hr_dev, struct hns_roce_qp *hr_qp,
 		ibdev_err(ibdev, "failed to split WQE buf, ret = %d.\n", ret);
 		goto err_inline;
 	}
+
+	if (hr_qp->config & HNS_ROCE_RQ_INLINE_FLAGS)
+		buf_attr.user_access |= IB_ACCESS_LOCAL_WRITE;
+
 	ret = hns_roce_mtr_create(hr_dev, &hr_qp->mtr, &buf_attr,
 				  PAGE_SHIFT + hr_dev->caps.mtt_ba_pg_sz,
 				  udata, addr, false);
-- 
2.33.0

