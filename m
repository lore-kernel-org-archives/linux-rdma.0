Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560627;
	b=C4baJKF9sZ9z7gd0ARKOgvTsqWrHmbB+FI1VlB7D77ROm7Xpawqcld/Vl7NyJJ/MYy9P
	 ythg9C2mwdVwkErNa44uA1NJXCNApKKQ0zeRN0F60sY1fUjzdHlWN+byBZPFmkEbUKYTC
	 bo8CTbvyaXwMYNKOy+8CkgFR/N33CS76hqDB0k4dZM1dh/d9cuE22SmirBCyyN1TpIeJp
	 eg//qV+hQppmzDEc8O6jkOWAS4vqhrufHVqFOX2mISI20pez1aCF5XalNv0WInq2/Lb7k
	 iBA82WmGz71XLxTLKd0CjzGDWBx7kVjsK4R9nEVu65hle7/Pk0+I5ZDay6Y1xBDfmcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560627;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=5H3yxFwmax9gTJPYDZy0ahPs/DRR5atX8GjPTbKHlV8=;
	b=0v1AbGrFwXkNY5YVaq+LPx20whipqSMFTA6WOtPJ836Omknf6BAMVOcjTZQyKdbC0/Se
	 QCIBXzrkWWh+4IPMP08tbnjA59d1qiQyhYUtm91UMl21c1bd7i9zW96CU3artmkK439fT
	 X0Xp8jRmiPNKwFFrXxXhDQ3NFaZACMIhRIs4qsfQ0Uv2ZDqA/GKlEKFmzEcUXHzjiSS5Y
	 OHRLffXN6AZxm6Y9sqMhd6QVwNiupGluXPiFBBavk96htIVbGa88qQj9UbY8i7MdtoY4Z
	 d+/LNJAt9QVJW2FYegaa1fP6p4mzw3fmKT+hpUvVKSqp/By5BGkQhB7UrHDwrRZ9uGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hisilicon.com;
	spf=pass smtp.mailfrom=hisilicon.com;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F1D606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 02:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hisilicon.com
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jrBHX363HzpSv1;
	Fri, 18 Dec 2026 10:22:00 +0800 (CST)
Received: from dggpemr100017.china.huawei.com (unknown [7.185.36.90])
	by mail.maildlp.com (Postfix) with ESMTPS id 426EA4058C;
	Fri, 18 Dec 2026 10:23:43 +0800 (CST)
Received: from kwepemq100001.china.huawei.com (7.202.195.43) by
 dggpemr100017.china.huawei.com (7.185.36.90) with Microsoft SMTP Server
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
Subject: [PATCH for-rc 3/4] RDMA/hns: Fix potential buffer overflow in tracepoints
Date: Fri, 18 Dec 2026 10:23:40 +0800
Message-ID: <20261218022341.2029344-4-huangjunxian6@hisilicon.com>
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

The wqe trace event copies the dump buffer into a fixed-size array
without bounding the length. Use min_t() to clamp the length to the
array size, avoiding out-of-bounds writes.

Fixes: 6c98c8670806 ("RDMA/hns: Add trace for WQE dumping")
Signed-off-by: Jiantao Shen <shenjiantao@huawei.com>
Signed-off-by: Junxian Huang <huangjunxian6@hisilicon.com>
---
 drivers/infiniband/hw/hns/hns_roce_trace.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/hns/hns_roce_trace.h b/drivers/infiniband/hw/hns/hns_roce_trace.h
index 59ceb591b3a1..b5c1830f3f51 100644
--- a/drivers/infiniband/hw/hns/hns_roce_trace.h
+++ b/drivers/infiniband/hw/hns/hns_roce_trace.h
@@ -62,7 +62,8 @@ DECLARE_EVENT_CLASS(wqe_template,
 		    TP_fast_assign(__entry->qpn = qpn;
 				   __entry->idx = idx;
 				   __entry->id = id;
-				   __entry->len = len / sizeof(__le32);
+				   __entry->len = min_t(u32, len / sizeof(__le32),
+							ARRAY_SIZE(__entry->wqe));
 				   __entry->type = type;
 				   for (int i = 0; i < __entry->len; i++)
 					__entry->wqe[i] = le32_to_cpu(((__le32 *)wqe)[i]);
-- 
2.33.0

