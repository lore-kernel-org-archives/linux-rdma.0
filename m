Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747917;
	b=G7YVKxtl0ARKljbhba+22k/lKBSYdCE6TrWPnZbAJObfRD9P4XyN/FrsDUJTIdYnouDv
	 7KLKjRkdHdU4FOr3fkuRiqUxEhs3ft3gHJkVnQMVVBYxMZeTcgSXr/YM77j/CKgTVpZAj
	 FMVnE4zgYc+mypPabUBbZTIEdF8oiLpDLXX6itsIERHaW1fVcmD9UUtbLhJyrkk/7h0w8
	 8C+IhDBfgz6ZM9UswUHbVKgB9lPvruu4Vpxn2IeVCdbB0lLHAC1rI/OrqYfWTAETFAbGH
	 oZRZqDCqKkFZzSS3SeLcbvmY3vaeVdrfdfG2xsGV2WZFNpQ3b/0nIk06EhGUv4lI7JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747917;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+OXZSMhR0nSq7EiFWy5nEAvlaLPLhlZ764Jpgdj4Bv0=;
	b=Wk+c148gw7EJi1obWWkmxwwWqlbKuE0IjHiqnE+Z6V/N0bYVufAXFwq4aqi6uJ4Uorvm
	 oM/uOgAR+FTEQ0sbPSsYMwJVfZ5YxWvoorEqDv1/xsYlks1P4NTn68Go7rywIFd4fe/gC
	 cAKlYh0z2pLEHdIpvcZS0bBGd4Pe3hzn3MELauJoQyHjFlphZ13fxt2eUkZnkpYBxhoXG
	 /B02AyjanBeva9fSCsiG+lpL3J5Ni2F1t828oAKk/ION3qYlwlUprfBfnqWzB30tgsv2i
	 5vqQOmTeofNbTnqgJwLe4E++GrieNHG1ISgqs8gmx1pRPNpief14krZ+JCd/gUQVYNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=X8BNcpSH;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCD8606A32F
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 16:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCD8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=X8BNcpSH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796747917; x=1828283917;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+OXZSMhR0nSq7EiFWy5nEAvlaLPLhlZ764Jpgdj4Bv0=;
  b=X8BNcpSHjnqc8k6Vg95GQ/uz6y+JBu9hxWPzh/lRZDGBt8j/koLpC5yp
   pj88yZ9ZuKWZ64jpaXHQCFtkpUH7Cl7DD6DRsNC21UlF9SYJSkSPpksu4
   e4My/XFF5bU3/1WIAh9hlKarCNOF7eEL3PEcGNS/HjQP6wqMjk49qKpCK
   NXPuSSzZea9IPhgSJg/mWSmLGak4kAzUK3kuEy5/RHxx25u449wxfHvaV
   heTx17QiNjtEszaEiDQBw9PLeHsvG9bn4yzDaN6e8PaBuTECnGj88Fx/Y
   P8eVHcP2/6Dh7b1NII0hbPtDgEEV9Q2FS/S305hBKIsN13H35AJpt4TyT
   Q==;
X-CSE-ConnectionGUID: 72skblPxQwqFopEbNqr8RQ==
X-CSE-MsgGUID: s727lvuzTsiUV0i9mGqHAw==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36317294"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 16:38:34 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:27681]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id 4f7ad019-80b8-4079-a2d6-ff57bdf5bcda; Tue, 8 Dec 2026 16:38:34 +0000 (UTC)
X-Farcaster-Flow-ID: 4f7ad019-80b8-4079-a2d6-ff57bdf5bcda
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 16:38:34 +0000
Received: from dev-dsk-mrgolin-1c-b2091117.eu-west-1.amazon.com
 (10.253.103.172) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Tue, 8 Dec 2026
 16:38:32 +0000
From: Michael Margolin <mrgolin@amazon.com>
To: <jgg@nvidia.com>, <leon@kernel.org>, <linux-rdma@vger.kernel.org>
CC: <sleybo@amazon.com>, <matua@amazon.com>, <gal.pressman@linux.dev>, "Ilia
 Kolominsky" <ikolomin@amazon.com>, Yonatan Nachum <ynachum@amazon.com>
Subject: [PATCH for-next 4/7] RDMA/core: Add memory Completion Actions to resource tracking
Date: Tue, 8 Dec 2026 16:38:15 +0000
Message-ID: <20261208163818.18476-5-mrgolin@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Ilia Kolominsky <ikolomin@amazon.com>

Track memory completion action objects in the resource tracking
database, so they are visible through the rdma netlink interface. The
rdma tool displays the comp_mem_action count in the resource summary,
next to the maximum number of memory actions the device supports.

Add the RDMA_RESTRACK_COMP_MEM_ACTION type and its res_to_dev mapping.
Register the resource on create, and the common completion action
destroy path removes it.

Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
Signed-off-by: Ilia Kolominsky <ikolomin@amazon.com>
Signed-off-by: Michael Margolin <mrgolin@amazon.com>
---
 drivers/infiniband/core/nldev.c                   |  4 ++++
 drivers/infiniband/core/restrack.c                |  1 +
 .../core/uverbs_std_types_comp_action.c           | 15 +++++++++++----
 include/rdma/restrack.h                           |  4 ++++
 4 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/core/nldev.c b/drivers/infiniband/core/nldev.c
index 5ea2ed95678f..d9e41eb7551b 100644
--- a/drivers/infiniband/core/nldev.c
+++ b/drivers/infiniband/core/nldev.c
@@ -452,6 +452,7 @@ static int fill_res_info(struct sk_buff *msg, struct ib_device *device,
 		[RDMA_RESTRACK_CTX] = "ctx",
 		[RDMA_RESTRACK_SRQ] = "srq",
 		[RDMA_RESTRACK_COMP_CNTR] = "comp_cntr",
+		[RDMA_RESTRACK_COMP_MEM_ACTION] = "comp_mem_action",
 	};
 
 	struct ib_comp_action_caps comp_action_caps = {};
@@ -492,6 +493,9 @@ static int fill_res_info(struct sk_buff *msg, struct ib_device *device,
 		case RDMA_RESTRACK_COMP_CNTR:
 			max = comp_action_caps.max_cntr_actions;
 			break;
+		case RDMA_RESTRACK_COMP_MEM_ACTION:
+			max = comp_action_caps.max_mem_actions;
+			break;
 		default:
 			max = 0;
 		}
diff --git a/drivers/infiniband/core/restrack.c b/drivers/infiniband/core/restrack.c
index 2b1156aadea6..ac51c7a84dd2 100644
--- a/drivers/infiniband/core/restrack.c
+++ b/drivers/infiniband/core/restrack.c
@@ -105,6 +105,7 @@ static struct ib_device *res_to_dev(struct rdma_restrack_entry *res)
 	case RDMA_RESTRACK_DMAH:
 		return container_of(res, struct ib_dmah, res)->device;
 	case RDMA_RESTRACK_COMP_CNTR:
+	case RDMA_RESTRACK_COMP_MEM_ACTION:
 		return container_of(res, struct ib_comp_action, res)->device;
 	default:
 		WARN_ONCE(true, "Wrong resource tracking type %u\n", res->type);
diff --git a/drivers/infiniband/core/uverbs_std_types_comp_action.c b/drivers/infiniband/core/uverbs_std_types_comp_action.c
index fba6b50c3061..56e367d66ee2 100644
--- a/drivers/infiniband/core/uverbs_std_types_comp_action.c
+++ b/drivers/infiniband/core/uverbs_std_types_comp_action.c
@@ -103,15 +103,22 @@ static int UVERBS_HANDLER(UVERBS_METHOD_COMP_MEM_ACTION_CREATE)(struct uverbs_at
 	ca->uobject = uobj;
 	ca->type = IB_COMP_ACTION_TYPE_MEM;
 
+	rdma_restrack_new(&ca->res, RDMA_RESTRACK_COMP_MEM_ACTION);
+	rdma_restrack_set_name(&ca->res, NULL);
+
 	ret = ib_dev->ops.create_comp_mem_action(ca, &attr, attrs);
-	if (ret) {
-		kfree(ca);
-		return ret;
-	}
+	if (ret)
+		goto err_free;
 
 	uobj->object = ca;
+	rdma_restrack_add(&ca->res);
 	uverbs_finalize_uobj_create(attrs, UVERBS_ATTR_COMP_MEM_ACTION_CREATE_HANDLE);
 	return 0;
+
+err_free:
+	rdma_restrack_put(&ca->res);
+	kfree(ca);
+	return ret;
 }
 
 static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_MODIFY)(struct uverbs_attr_bundle *attrs)
diff --git a/include/rdma/restrack.h b/include/rdma/restrack.h
index 47fec3083d28..0801f19c20e3 100644
--- a/include/rdma/restrack.h
+++ b/include/rdma/restrack.h
@@ -64,6 +64,10 @@ enum rdma_restrack_type {
 	 * @RDMA_RESTRACK_COMP_CNTR: Completion Counter
 	 */
 	RDMA_RESTRACK_COMP_CNTR,
+	/**
+	 * @RDMA_RESTRACK_COMP_MEM_ACTION: Memory Completion Action
+	 */
+	RDMA_RESTRACK_COMP_MEM_ACTION,
 	/**
 	 * @RDMA_RESTRACK_MAX: Last entry, used for array dclarations
 	 */
-- 
2.47.3

