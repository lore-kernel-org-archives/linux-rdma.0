Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560627;
	b=VJldN7dd6fSs3KmlZ2lSlu/vX9UHjgpBAuNGY8UMaR7YBNOuBvukNE+Z9KIdtzUNESrN
	 aw9yyGLEK4Ix1dL90Ef21WKe0E2+cH2WdbbXcdydPPdBzE+q7t0eu0y14LX+iVXtPZNA9
	 miNc5V0W9q2vMyn7aINme2wYdj3/eH3MTsY95a+ildsf3fmPcBnELZfOAPRa+LUUb6/Ut
	 GvxNXGR51rerDaXVZjFsO3Fk0pyvdmxBCZIBlnKrxoS9lnyWj6FmOTx+tVeszYPdU5p4B
	 89vYOBQOPGLuWs45liHgOf3R0+i47jaN7nnT0hHewVEl/X/9ldaRlvXhq9zjhZM8P9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560627;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=FmPITs1BI5QXWn55RDLzX753xAWB2mQnNiU6D3ug/1A=;
	b=SaUcFpubILizELg/c5eIFS13m7ZGj4EDpLmfB7NYcX/hVT6P7GgT/eCdWP+hT/lXI987
	 2mWz1GsVCe2/3nuul17J3VsxmcUcgWh41tDpARLehByipVfAQKhLuERNK6aBWBaaZa5sQ
	 VmqqDN3u1dVlH+Zw6qzP4KPiOG6gJIBzNUhXEBOHR4jcsezkbiuQJjudXZFr6kVQqD8CN
	 OyeoGSWS8A4LIV0N7lO1d4L47kijDsvtk9THnxjK81+wWDUa/LCK6Rg49b4rYOd+rMz3s
	 BJPxkuhYZmk+uxUXp9kdaL6QzKcDI4us34los4aj4iJTiQ/YbMX6oza4d5QyHL9Y+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hisilicon.com;
	spf=pass smtp.mailfrom=hisilicon.com;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2567606A32C
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 02:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2567606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hisilicon.com
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jrBHh1jjXzKm4y;
	Fri, 18 Dec 2026 10:22:08 +0800 (CST)
Received: from dggpemr100017.china.huawei.com (unknown [7.185.36.90])
	by mail.maildlp.com (Postfix) with ESMTPS id 10B3D40578;
	Fri, 18 Dec 2026 10:23:43 +0800 (CST)
Received: from kwepemq100001.china.huawei.com (7.202.195.43) by
 dggpemr100017.china.huawei.com (7.185.36.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:23:42 +0800
Received: from localhost.localdomain (10.50.163.32) by
 kwepemq100001.china.huawei.com (7.202.195.43) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 10:23:42 +0800
From: Junxian Huang <huangjunxian6@hisilicon.com>
To: <jgg@ziepe.ca>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <tangchengchang@huawei.com>, <huangjunxian6@hisilicon.com>,
	<linuxarm@huawei.com>
Subject: [PATCH for-rc 2/4] RDMA/hns: Exit rereg_mr directly when MPT destroy fails
Date: Fri, 18 Dec 2026 10:23:39 +0800
Message-ID: <20261218022341.2029344-3-huangjunxian6@hisilicon.com>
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

The rereg_mr() flow doesn't stop even if the MPT destroy failed.
In this case the MPT entry is still alive in HW. If the following
rereg_write_mtpt() fails and then the user still use this MR, HW will
access the stale MPT entry and lead to a HW UAF.

Exit rereg_mr() with the error directly when the MPT destroy fails.
The MR keeps its old and fully usable state and can be reused safely.

This also ensure that if any step fails after the MPT destroy,
the MPT entry in HW has become invalid, and reusing this MR will only
lead to an error CQE but not UAF, which is a safe result.

Fixes: a2c80b7b4119 ("RDMA/hns: Add rereg mr support for hip08")
Signed-off-by: Junxian Huang <huangjunxian6@hisilicon.com>
---
 drivers/infiniband/hw/hns/hns_roce_mr.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/hns/hns_roce_mr.c b/drivers/infiniband/hw/hns/hns_roce_mr.c
index 4799f667eeda..8b02359d1847 100644
--- a/drivers/infiniband/hw/hns/hns_roce_mr.c
+++ b/drivers/infiniband/hw/hns/hns_roce_mr.c
@@ -318,8 +318,10 @@ struct ib_mr *hns_roce_rereg_user_mr(struct ib_mr *ibmr, int flags, u64 start,
 
 	ret = hns_roce_destroy_hw_ctx(hr_dev, HNS_ROCE_CMD_DESTROY_MPT,
 				      mtpt_idx);
-	if (ret)
-		ibdev_warn_ratelimited(ib_dev, "failed to destroy MPT, ret = %d.\n", ret);
+	if (ret) {
+		ibdev_err_ratelimited(ib_dev, "failed to destroy MPT, ret = %d.\n", ret);
+		goto free_cmd_mbox;
+	}
 
 	mr->enabled = 0;
 	mr->iova = virt_addr;
-- 
2.33.0

