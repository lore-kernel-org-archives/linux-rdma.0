Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181657;
	b=FSIslqVaOENDDs4gKyg7/QJeQtxDGiaDJJFZSRg0APcg+QeaJ58WoIbP8BGbaoE1/J4k
	 tgNFJI7I1TEfp71Hoch6dfeGVa+2PwXZSlXnCnFq1D1lt/ogUCGTuqV9uI/wD+GNgSxVo
	 dwtV1Xb6VFuycMNiKO0FdeI3piUdO/QjVfz7hYmspdjFST3JePWeqPYu2Ldfjbb5GyiAy
	 OiR3ZExZ0vLtQmdWUpeI34G4D+wTh2FGFxka21WNEb6IA1vVRErxZXjo6V6ooTzObJFx3
	 rbq6TF6mHe5T24DowQ1GposXxboRoFgiwLMQLfC82f3kY1NF+1wkxmrYkX73+aiJeSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QnVGs1SQmb49oEDVK6oOJz3dyP2/ydkGEZAEElkw9Ag=;
	b=Vpw2DT5kq8QYKdbcPzdXcpZqdMn7KMmpzrjxMl/OzqGAIM6UXo5/p7yMgaJukXv6217t
	 LsTVme89xi1jX2N3fd5dM4bCmOiDAOlhKsC3X8aWOublxjYCZ8EHWPYXdmInt/INtOS/8
	 C4B+5AO9TZxDpQCol8JTQnQjtcDCOVjucrjK10z7be86ip31JOkV380crrlkfSZLC6EWQ
	 3YIXvgZhjK6yhe6oQWSexMu988xZcfKt1c2g0ZSPdS0XH4tblO9MsmdyyS4XLVMK1dAQm
	 Pd1nS/6i1bQ5o6dINsGgii7ofsMCiC8SV2mZ2+uZRiXMSprTYGG4TBKyR2CxfbMICBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUClr7ZI;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D2D606A323
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 03:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D2D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUClr7ZI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb606491faso64467155e9.3
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 19:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181655; x=1796786455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QnVGs1SQmb49oEDVK6oOJz3dyP2/ydkGEZAEElkw9Ag=;
        b=VUClr7ZIqDcGamUjTIIzSGP8OoOt4i6cGen3P45ZsTwocXnPL5SCKl22h6IOdnobnD
         ZUjJkgPMVp7hc+MOnjtUdwg8dSvpC0wbTF6f7DJMOJbz2ewNHKy4iBCxtq6VQORTzNto
         Ew80mM5Hy3jJtD89S3nw47Vy6SSbuNepCcQvlOuzWQqBqhQukrsSzmG/aQ1n2YQiiVMc
         tC6L+OaqZiqaG7vHG48NO4EfYg41HR09kFjkMPwWypxWOqfs12meIglpBd/eOO5FDqZA
         o/qXaCb3o3M4ebXNrw28EVeyuW02lQVF7oOjjeIatvDu1qfnxYRt/+ysfe+SlnQ1PTN/
         lbPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181655; x=1796786455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QnVGs1SQmb49oEDVK6oOJz3dyP2/ydkGEZAEElkw9Ag=;
        b=F2nODbSbwu6BSyBwZZrYTY+RpvD6ifzD3/4J9RXfJl0caMSsdz7pt7DemghKe3SgHh
         hrIiSA6rFk8zlGmkRwEyVStNb6yLTuNAuw7UMzBxuyT7dD3q8HJC0pvP+U6IJXTXbv+k
         M8PUXWgRgy8AmecbIf/+xSYnepX+Yof3oTMgplFirjuEwZ9GQlvciiC6wK/Q+ITZiZ4H
         3tqQKajqIy5HeHlKfXMAptWRvenK0qF/eNt3YVHl1MhPSDHQ9RDxtveioBjRQUPN1lXF
         Fj8tZMdkKsMbyh1YmBG6fuebXUNy1bQ6F1er2U1oDhwrQs9JzayWovFgld4JgNIjeOQy
         OEWw==
X-Forwarded-Encrypted: i=1; AL+hErHR/wwPVmxpzFkabtsWDdH/C+OsQo6s5YPcn1hbcLqPErWlzQnlQ2z8zy89bP4jBgvxj/fsvS78HaGY@vger.kernel.org
X-Gm-Message-State: APuU4Z/2ky2KUnVJ7JnFvn7FtQyJpH0o1MgyBx66D90vmoGZ+syDrf7c
	aoL8PE3GCmYQy/P0ZcNSOihb17QTFDvOmqPS7B4ZACUb/VZHHKneahu8
X-Gm-Gg: AZFdTZckl1DzrzTQVI6xw85x5qRAsIR69fgV22jQ2lkEtMk85tupmjZE1L3rE6xPpUf
	sj0+vu2jp8n7QyBHqyk+NG96Pi7iRODRXB2n5YvLvp/dJeY518JO+X4akjuDHFzWQ3SQeoPYYgB
	DyM/a6ajCI5e+rw5yqjQfb1WP6tG5i592C3gNL3TXGYB18vG35JEi0YXBArvVtUqxFY8Eq66y5b
	z8ZeTlEEA1ePas4bt6kVfuSfJT1h+qHghNdphwqcww6YJEKucedPs9Ek3m/IIZGxdxzxeW0Qp3z
	zQeT5nIoO48d66VWXK2sVhjAhr/5Zgy2X97rLjrO8mYlYS22QOJORQ8Yy/CEum7HaS17IVK1aDR
	zW/H8jvCgxlX3oE+V3C62d0tigt7/cUpJxf4TohHg5jgULMPVjTzfEGrecv2ymk3olDfRet7aTb
	IAECMkbviO1QKMUCOZQKGHqTdu2mt+Pqhe4SSAW2SAA/tSjKqrnH7P9cjjTz9WxOFPtOMIMZLjc
	yYKdWN16ZVRsuvf06QRdyENdvNeH6cEv78Vf/RsBs28YuW+LjdyZC+kMif7lzMHt2f4VfliWidx
	Rv1dn9qCoGZ+mmnvOAz718D6y5CpmX6/45ZQoA==
X-Received: by 2002:a05:600c:4584:b0:4a7:c366:d791 with SMTP id 5b1f17b1804b1-4bb887e266amr750762995e9.1.1796181655507;
        Tue, 01 Dec 2026 19:20:55 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm571874835e9.4.2026.12.01.19.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:20:55 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: [RFC PATCH v2 1/5] RDMA/mthca: Make the direct buffer size limits macros
Date: Wed,  2 Dec 2026 03:17:37 +0000
Message-ID: <20261202032044.1705331-2-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202032044.1705331-1-ericcurtin17@gmail.com>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a
compile-time constant, so it cannot initialise an enumerator.

Convert MTHCA_MAX_DIRECT_CQ_SIZE, MTHCA_MAX_DIRECT_QP_SIZE and
MTHCA_MAX_DIRECT_SRQ_SIZE from enum members to macros of 4 * PAGE_SIZE.
They are only used as arguments to mthca_buf_alloc(), so they can be
evaluated at run time.

No functional change.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/infiniband/hw/mthca/mthca_cq.c  | 4 +---
 drivers/infiniband/hw/mthca/mthca_qp.c  | 3 ++-
 drivers/infiniband/hw/mthca/mthca_srq.c | 4 +---
 3 files changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/infiniband/hw/mthca/mthca_cq.c b/drivers/infiniband/hw/mthca/mthca_cq.c
index 39d4ff15849e..0dc018319340 100644
--- a/drivers/infiniband/hw/mthca/mthca_cq.c
+++ b/drivers/infiniband/hw/mthca/mthca_cq.c
@@ -46,9 +46,7 @@
 #include "mthca_cmd.h"
 #include "mthca_memfree.h"
 
-enum {
-	MTHCA_MAX_DIRECT_CQ_SIZE = 4 * PAGE_SIZE
-};
+#define MTHCA_MAX_DIRECT_CQ_SIZE (4 * PAGE_SIZE)
 
 enum {
 	MTHCA_CQ_ENTRY_SIZE = 0x20
diff --git a/drivers/infiniband/hw/mthca/mthca_qp.c b/drivers/infiniband/hw/mthca/mthca_qp.c
index 53f43649f7d0..c0578ae29ef3 100644
--- a/drivers/infiniband/hw/mthca/mthca_qp.c
+++ b/drivers/infiniband/hw/mthca/mthca_qp.c
@@ -49,8 +49,9 @@
 #include "mthca_memfree.h"
 #include "mthca_wqe.h"
 
+#define MTHCA_MAX_DIRECT_QP_SIZE (4 * PAGE_SIZE)
+
 enum {
-	MTHCA_MAX_DIRECT_QP_SIZE = 4 * PAGE_SIZE,
 	MTHCA_ACK_REQ_FREQ       = 10,
 	MTHCA_FLIGHT_LIMIT       = 9,
 	MTHCA_UD_HEADER_SIZE     = 72, /* largest UD header possible */
diff --git a/drivers/infiniband/hw/mthca/mthca_srq.c b/drivers/infiniband/hw/mthca/mthca_srq.c
index a85935ccce88..f2e52f410c46 100644
--- a/drivers/infiniband/hw/mthca/mthca_srq.c
+++ b/drivers/infiniband/hw/mthca/mthca_srq.c
@@ -43,9 +43,7 @@
 #include "mthca_memfree.h"
 #include "mthca_wqe.h"
 
-enum {
-	MTHCA_MAX_DIRECT_SRQ_SIZE = 4 * PAGE_SIZE
-};
+#define MTHCA_MAX_DIRECT_SRQ_SIZE (4 * PAGE_SIZE)
 
 struct mthca_tavor_srq_context {
 	__be64 wqe_base_ds;	/* low 6 bits is descriptor size */
