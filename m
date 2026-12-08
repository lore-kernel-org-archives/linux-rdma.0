Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748054;
	b=1yyLuTO2pOaCsmLjZZiazNFKKkvzYWhQGZQrR1ogVODpaa+WEdtAI+hf+Y74zXU75YTu
	 Z2QYP3W3j7YYiBs/hiIJK233NjLclCMdzI50FToNPPluj7edAuGGJl1F0c+25YRihCz4t
	 eSg0AO+fRyu2PuClZ5UHChmvgF1bnlclPrmYiOOb20MxiBVdZENgmotEVAC6iortY2AF1
	 K3/Fd3r6iYMYRp0znL0QXwr+hzjOcACsFaBG2bFxLVg1yDZBkaKEuqaQMBsIagpo7Jjy4
	 RdIAlD5NxD7vtlNHtPICq+SuE9TNPCa4skZyMOOwyS9/czlziGrt6BJ9l9Yv5i28tJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748054;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=twqZHG+Ucp7bO3jrOLj7jIZTw2ZedanDg8W7HZQqjJk=;
	b=ClJZ6pVzr7v+RqZLRbfckm07qJgLlUjmpXmu9pq7ILk4rfLd+4To1hsIisc2cln7UFia
	 zIelVO0ArnSaH3OvD+J6QKrEFisvQzEEaa+njaTsvTVAOYkFUhaWqnb/t+BRg5pLPFh4+
	 bhUOJY4waBjWmmcXHkbB/PGM6RhgQ1yBasDO7oaBpzn6n5cWRIzv9u1lbIKGItkdwdJ2V
	 wxPQ2cWiju+gM4/CQsK23PAQFPnumjal84FtC45X3imFyjQ5cYTu1iu7/V0QEAPDjbWGS
	 KnMmSpbB99N6xzbEmSpA82MLbXydphXwoOfmSFLy1zdaBxsdt1wpP633y/O4XhxEHhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=DY2b3HgO;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0D9606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 16:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A0D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=DY2b3HgO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796748053; x=1828284053;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=twqZHG+Ucp7bO3jrOLj7jIZTw2ZedanDg8W7HZQqjJk=;
  b=DY2b3HgOzLPWqURa9GtHaa9tT2gDPiv6DkTrijSyMWQkBxLju5PvUsGV
   k2unDG+8/lDJI4QtLzi6/8LyO9/xZ0Eq+dfQ1ZSbfmxLMnBX6ytxlBpBZ
   E4m3806VhE9+bb+9ATGXLCuF4vFYfvWiD2S241a2mwt60siYsdIWwbTsF
   IcWPNICI69PXmkS4GRpncbXRVWxfHKiNu9WHD3TxVfNpZlqkxxXxhxZAN
   yu2PB3LzKBNQNIjkaJ0KfjwPDGxP3/fRc9kPcguJPpsZ5nCgglACX7cjG
   V0lvNvGHBFGJn1pg6z1l18bA5VQF/HaJxfgTMbuzg0gnp3IGLybZrYQos
   A==;
X-CSE-ConnectionGUID: Er2vdkJaQMyy0hrCCzfCwQ==
X-CSE-MsgGUID: TFplQZH+QSqWuMCrb8Xi0Q==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36357517"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:40:52 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:18910]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 23bd1ca5-09d1-47fa-b149-ec9e74b0f3b7; Tue, 8 Dec 2026 16:40:52 +0000 (UTC)
X-Farcaster-Flow-ID: 23bd1ca5-09d1-47fa-b149-ec9e74b0f3b7
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 16:40:51 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Tue, 8 Dec 2026
 16:40:50 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>, "Ilia
 Kolominsky" <ikolomin@amazon.com>, Yonatan Nachum <ynachum@amazon.com>
Subject: [PATCH for-next 6/7] RDMA/efa: Report the admin RESOURCE_BUSY status as EBUSY
Date: Tue, 8 Dec 2026 16:38:17 +0000
Message-ID: <20261208163818.18476-7-mrgolin@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208163818.18476-1-mrgolin@amazon.com>
References: <20261208163818.18476-1-mrgolin@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Ilia Kolominsky <ikolomin@amazon.com>

The device completes a command with RESOURCE_BUSY when the object it
targets is still in use, for example a destroy of an object that other
objects still reference. Map that status to EBUSY instead of the generic
EINVAL so that callers can tell the two apart.

Reviewed-by: Michael Margolin <mrgolin@amazon.com>
Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
Signed-off-by: Ilia Kolominsky <ikolomin@amazon.com>
---
 drivers/infiniband/hw/efa/efa_com.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/infiniband/hw/efa/efa_com.c b/drivers/infiniband/hw/efa/efa_com.c
index 9c59d127e1e0..e8045b43fc1d 100644
--- a/drivers/infiniband/hw/efa/efa_com.c
+++ b/drivers/infiniband/hw/efa/efa_com.c
@@ -584,6 +584,8 @@ static int efa_com_comp_status_to_errno(u8 comp_status)
 	case EFA_ADMIN_ILLEGAL_PARAMETER:
 	case EFA_ADMIN_UNKNOWN_ERROR:
 		return -EINVAL;
+	case EFA_ADMIN_RESOURCE_BUSY:
+		return -EBUSY;
 	default:
 		return -EINVAL;
 	}
-- 
2.47.3

