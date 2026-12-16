Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409961;
	b=d7gE7tSKRVr2CI+C05Xk0fHLdZmrTBV/2JAYecGdCuZUJqPeTF2nAa/EIbAdTBUO6qlK
	 rhTAhYy4Ee3ncMHhCJDxBI4pV88U7rZ0x5Zy7c33z/Tz5uD/eElQRQcJMAc9WAMb7DIUO
	 d/62oP7RWxvouj4uYKa6Fd3JRpOHGYcw0Y+QfvA9q7TNhx53gHdcUBTlaoyObC4nXcuY9
	 +nWLJDwjiLWFZ4bHKJsveegXUIJIz3cP0yxPb/EeZ+TGPtbn3oa+FBMOwHZmkTqgFVyS1
	 oRpthjne5IKcJ2dmCc6h4L0D7PQYO9tcNhQWyXVKtcQTHCBuWXuaJqDwrwFdUEH739Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409961;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Ironport-Invalid-End-Of-Message:X-IronPort-AV:Received:Received:
	 X-Farcaster-Flow-ID:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=z3RIvne3rPegG8zYXArkiEQDlzLXfYjEInv+osxtso0=;
	b=WNsg7pbGrYcSwOoBbgeBHjzpeqGvqrfgllwqA18r8JvyX8XmY6eDcPU4haJ4rEL6FcGQ
	 +LVqLtpPmqgpisgBxCH1lapLTIno5fzeec42sFdpQzHEdLWtVVakPhzabsl7GZNwKoLD7
	 dhP02QFHsM6E5jENTdmyoc/scKOlxaSlUo+c+REo9yiaz/Z8Zqd8wwTsF5jplYGPkpUi7
	 RnLkryT7Nmf5sWjEhTMhjjQ/k/5CrbfT7S7d9FqiErvyqhfU93KEI13/s8WB9NrDNnsx/
	 OVb3ZbQZvt5ik4CW8w5HGbIE2UpT75VLMLJ/W6Of7q5cmSNEYoinesn5nPrcMyi2w1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=XcaDLUOX;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C48F606A327
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 08:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C48F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=XcaDLUOX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797409961; x=1828945961;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=z3RIvne3rPegG8zYXArkiEQDlzLXfYjEInv+osxtso0=;
  b=XcaDLUOX8nGnpzuwxch8jDgbvzKM//yE2HGju06WiYsd/wun2fkDKb9K
   UXphQYTwNfusFYP4kpkz67+GrBz/e88BARm4kLM7oXz6WXGfGEGYJrybR
   h2fhN2jqnY5KMDflmYsd92Bh6dhlhtzOfvYXmmMuzB/kJfhTZ51cv5Mmx
   toG6cS39MMCk0h1ppKdbr19qEgbvFmtUOlaUk7PITq/weY1Nq6Aqlt39P
   ZAjaekohz4uw1nDVl8i3yV3tsorLUYBvpyUMVa12nCwnqB70J3NjlSHUB
   qz/jkfxrCOvo5ro9rEDS2nsRwy7ccE5x4QuI8kEGXDUzrU1siMq9hZ8ko
   g==;
X-CSE-ConnectionGUID: 2LPfgU0PR46oR0KpD20dwA==
X-CSE-MsgGUID: feOgjLajS2SUzsmftWNk2w==
X-Ironport-Invalid-End-Of-Message: True
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36935110"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:32:41 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:16121]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 0ebcc2b8-a76f-4003-95fc-e1247d940c0a; Wed, 16 Dec 2026 08:32:40 +0000 (UTC)
X-Farcaster-Flow-ID: 0ebcc2b8-a76f-4003-95fc-e1247d940c0a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 08:32:40 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 16 Dec 2026
 08:32:39 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>
Subject: [PATCH for-next 3/4] RDMA/efa: Reject unsupported Completion Action QP attach types
Date: Wed, 16 Dec 2026 08:32:26 +0000
Message-ID: <20261216083227.6286-4-mrgolin@amazon.com>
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

EFA translates the operation types of a completion action QP attach
into device events, and silently drops the types it has no event for,
such as the remote write types without and with immediate data. The
attach then succeeds although the action is never triggered for them.

Reject operation types the device does not report as supported.

Signed-off-by: Michael Margolin <mrgolin@amazon.com>
---
 drivers/infiniband/hw/efa/efa_verbs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/infiniband/hw/efa/efa_verbs.c b/drivers/infiniband/hw/efa/efa_verbs.c
index 4483633d0432..91908410f2b7 100644
--- a/drivers/infiniband/hw/efa/efa_verbs.c
+++ b/drivers/infiniband/hw/efa/efa_verbs.c
@@ -2651,6 +2651,10 @@ int efa_qp_attach_comp_action(struct ib_qp *ibqp, struct ib_comp_action *ibca,
 	if (ibca->type != IB_COMP_ACTION_TYPE_CNTR)
 		return -EOPNOTSUPP;
 
+	if (attr->op_mask &
+	    ~efa_comp_cntr_qp_attach_ops(dev->dev_attr.supported_event_counter_qp_events))
+		return -EINVAL;
+
 	params.cntr_handle = cc->comp_handle;
 	params.qp_handle = qp->qp_handle;
 	params.events = efa_comp_action_op_to_comp_events(attr->op_mask);
-- 
2.47.3

