Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650591;
	b=Fqar6mwO9RCLgkFlqTIlVeTi15KODjaCwWXwn6omzvgPps4l7i/zO+ZWQeQ5+HoK/vQQ
	 Cz3pNrDIQ07YyUbU3QDGeFsZ275+wbF5dnjX8wEXAvRaHQcI/ezB3zlIzFBIcS9VTUOz/
	 HrKwAPYlkSwkurqai+SjJgfkA6UjeA0bMOPZ4pMITwKu76rGi+HAFQW4d6FnGvyJPWCjG
	 RvIgSTheltoc0O0P43x2w03qvMFSHFB+4l+8XgwzWrtXuMBkyS8+c6CYk2IW7z3bRT0qh
	 /B1PSvJuucyZ/zK6fTGhK86ITili/DzYI9Gl/vP3a6FwEvrYKEuDa7wUENgcJH/iD7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650591;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=2pPKjvmVNW36zsU+jNRF/9VXI6Nt9/jpvIaeL5rNNDA=;
	b=TaGQAQ/Y8COHUOrmAr8+RlAcblDN6eMN+RMR+3ehTRGcRj0FVx4U2U76+F6e7ORjfkM6
	 8+noe+ZnqZCnDhdzgYLrw19yiYwtozSWQHZBc5s3H8H6AUocOlasSl7CboDVtHDXrl7OA
	 yY0o6wtX4Fvkc9S9ZTYiJOLmYiC5Xlw0+6lNcwN7JCN1GGon7OuGXG9JgIs814dQFN0/B
	 8s/cMKrFphn2IkaLImadHLr9JAFHE2hpk6d3hi6di5SE9vAfW03w2oBusv2a56WFrKG6Q
	 7V/Jov5Hs2yH/KDMxQBDetN/Nfd9MXSgBHAqyun1o6eVWWFL3QGm9mHpJ3dxrVSbYzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=WJFgyMVH;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376FC606A33A
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 13:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 376FC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=WJFgyMVH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796650591; x=1828186591;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=2pPKjvmVNW36zsU+jNRF/9VXI6Nt9/jpvIaeL5rNNDA=;
  b=WJFgyMVHVN2pUfPxEzCgoUawMeG4faHu8QxtOcUEZqNU24zp8kXFSnh4
   XXW90oH256LP2lf4rCt5JHCL7TYHi3Yi9ui3/tNGzIPi4GTDRZWASjb9s
   VTqkO3RG5gcszaEXKPn8Nm9FIeQvNeIAPKTZuvKgI/CVQgLM9U3M6PTGC
   ZfiOmY8FaS9dnet5yreDn4ZaM54S8/J5xNU6sb5OhQaRbsIIb7lERL3bm
   mjg9t+u6FS3WtILHHPPvr9HrBUZcbVBTiJi6idrhHxzfFRQkkOAKkRIRX
   t18ELpg4B9vrbuB/QDROGWlkOMf/DLiaHJxb9vti1nfGT0pyZdX0w1Zwe
   A==;
X-CSE-ConnectionGUID: yQlsuS66Q/ekMktmSFBlmg==
X-CSE-MsgGUID: mYAt3aMmRtuxymzJ7bfJMA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794873600"; 
   d="scan'208";a="36170528"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:36:23 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:21595]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.59.220:2525] with esmtp (Farcaster)
 id 64f77b5c-4302-4da8-9fa1-72eb81643d16; Mon, 7 Dec 2026 13:36:23 +0000 (UTC)
X-Farcaster-Flow-ID: 64f77b5c-4302-4da8-9fa1-72eb81643d16
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 7 Dec 2026 13:36:22 +0000
Received: from dev-dsk-tomsela-1c-ce9cc34e.eu-west-1.amazon.com (10.15.30.17)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 7 Dec 2026 13:36:21 +0000
From: Tom Sela <tomsela@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>,
	<tomsela@amazon.com>
CC: Michael Margolin <mrgolin@amazon.com>, Yonatan Nachum <ynachum@amazon.com>
Subject: [PATCH for-next] RDMA/efa: Report 300Gbps link speed
Date: Mon, 7 Dec 2026 13:36:16 +0000
Message-ID: <20261207133616.12416-1-tomsela@amazon.com>
X-Mailer: git-send-email 2.47.3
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Add a 12X EDR (12x25Gbps) mapping for 300Gbps links

Reviewed-by: Michael Margolin <mrgolin@amazon.com>
Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
Signed-off-by: Tom Sela <tomsela@amazon.com>
---
 drivers/infiniband/hw/efa/efa_verbs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/hw/efa/efa_verbs.c b/drivers/infiniband/hw/efa/efa_verbs.c
index d56eb132545b..25f54b4cc739 100644
--- a/drivers/infiniband/hw/efa/efa_verbs.c
+++ b/drivers/infiniband/hw/efa/efa_verbs.c
@@ -299,6 +299,9 @@ static void efa_link_gbps_to_speed_and_width(u16 gbps,
 	} else if (gbps >= 400) {
 		*width = IB_WIDTH_8X;
 		*speed = IB_SPEED_HDR;
+	} else if (gbps >= 300) {
+		*width = IB_WIDTH_12X;
+		*speed = IB_SPEED_EDR;
 	} else if (gbps >= 200) {
 		*width = IB_WIDTH_4X;
 		*speed = IB_SPEED_HDR;
-- 
2.47.3

