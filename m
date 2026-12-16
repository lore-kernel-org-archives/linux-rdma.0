Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409962;
	b=IpHTAw/isv4dIK+eMIadsWkWe+g/8xicNuhR0LMto1SupymWP8CcayQiwvLpU/y692UG
	 CaWVBrXKmTPhG7ObkDKUarQGP+CehnEeUV+sq9DKb3vce482eOBK4e5+o/kYw6rGL9eNR
	 m+44kTBDvp1WizufWG3Ws/ak9bdRyQY10c1/zKYJwmgynd+uZb4OLjpqSTDAk/9Wbuf1/
	 V8/XHS1abXx4ks4Tmo3xpl3NEN6wmXNuABHGSk8AOFVdgD22T47Wen/odtGl7wNdAry7J
	 mxx1Z4p5UwbHNo9R+xzVFRJb4oAPWaTb7DcCPL4xUP7QhT9MCRoHBYF3bwaKbpVjAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409962;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=hur38lxIn0CZnzGVmCyUUOUGHTv3ehm/IFWomZc+cMA=;
	b=s+DPnnTCbfO5N11XieIlpqLyk8OEKtoMlYBRbvoZyWDjLt9IUwV6pREcS5tXoTFXazEf
	 GVqX2iHw5dTSxZNplS1630RsJuu/dHwIgfegyrOGJglH8QfQMKdoJros+gO+RO3eDTq+9
	 S5w/x/f0t4Qxui3ojbC0THG5rua/j5RAlpngLM03pegKGW9eUPhUOWGHrrS0DUEomjOnk
	 3+GTOiZ4eRYzE4MhC4eCdQU342AmlZXUgxiYlBX/belECENnoT2x6qcEUFjjYadnIOyBA
	 rt0C2lCy979ZPUkh8ogQLNGOwZYCA6lRori3/C3bTx4d7GmNqzXUyHRWDFS8iYtK0cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=iO1fDc2F;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968A9606A321
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 08:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 968A9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=iO1fDc2F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797409961; x=1828945961;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hur38lxIn0CZnzGVmCyUUOUGHTv3ehm/IFWomZc+cMA=;
  b=iO1fDc2FlsYfXt3LOfw5YorXoiuUDwrgFLtonQEH2CfYfIMMOKB6AKav
   tX8DZNE0pOv0A1VhdZcavwysXO8ajgpcfoPEZzuRDKhOPTnwMXmD6o9jX
   w9mpkLzg0nvT1fY5dWyHnyjBRu8MybtkqFxfO1k0lq4BGlwyULYL2/QEa
   XLogJac64j158yZLj1BMXw2E2RTLxmACN2BVXP4r+G20+yKRvQuFE9mTb
   IQj621sW9Ybqte91Qa6egfr+N7mLwG7kd4yQZ+B4JbVz5KLmt1U7UPY9h
   0wGLEZubjPIRLg3EzUf/ZD8nyfYG1i+5C9zFPv/lhuGOaHppHrRHO/uuU
   Q==;
X-CSE-ConnectionGUID: Yh1eo+DeSXmMMeS83SfDjA==
X-CSE-MsgGUID: jsyCUCHHSMKb8UtMwK5HVA==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37086296"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:32:39 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:21575]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id c160e3c0-9d3e-481e-98a9-389f950df366; Wed, 16 Dec 2026 08:32:39 +0000 (UTC)
X-Farcaster-Flow-ID: c160e3c0-9d3e-481e-98a9-389f950df366
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 08:32:39 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 16 Dec 2026
 08:32:37 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>
Subject: [PATCH for-next 2/4] RDMA/core: Don't require QP attach support for Completion Counters
Date: Wed, 16 Dec 2026 08:32:25 +0000
Message-ID: <20261216083227.6286-3-mrgolin@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216083227.6286-1-mrgolin@amazon.com>
References: <20261216083227.6286-1-mrgolin@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Creating a completion counter currently requires the driver to support
attaching completion actions to QPs. A counter can also be triggered by
work requests, so a driver that supports only work request triggers
can't offer counters.

Drop the requirement. Attaching an action to a QP still checks that the
driver supports it.

Signed-off-by: Michael Margolin <mrgolin@amazon.com>
---
 drivers/infiniband/core/uverbs_std_types_comp_action.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/infiniband/core/uverbs_std_types_comp_action.c b/drivers/infiniband/core/uverbs_std_types_comp_action.c
index 56e367d66ee2..e3928236b568 100644
--- a/drivers/infiniband/core/uverbs_std_types_comp_action.c
+++ b/drivers/infiniband/core/uverbs_std_types_comp_action.c
@@ -39,9 +39,7 @@ static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_CREATE)(struct uverbs_attr_bun
 	struct ib_comp_action *ca;
 	int ret;
 
-	if (!ib_dev->ops.create_comp_cntr ||
-	    !ib_dev->ops.destroy_comp_action ||
-	    !ib_dev->ops.qp_attach_comp_action)
+	if (!ib_dev->ops.create_comp_cntr || !ib_dev->ops.destroy_comp_action)
 		return -EOPNOTSUPP;
 
 	ca = rdma_zalloc_drv_obj(ib_dev, ib_comp_action);
-- 
2.47.3

