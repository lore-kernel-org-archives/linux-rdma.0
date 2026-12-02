Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181659;
	b=y8t+jP6djoXMfxKqnJ1nlw1taUqmQMab2ODGKRp0dJO6gtPuWT4HFUDWjaSKexe6panW
	 ykskBYGNS6G5NDxRqJrqGIb9WWF/LkgHkwN32ggCZLVoiCHjwhA92vFNyadjbDALZ/wMZ
	 4Sz/WohhtOkQIoysaB96cMskCI25yhWk4wl/mAKEZdiQ3x48+J6vpHLcUuPjz/1n65mbL
	 +WBXIK0sLmQIJsXljIXRdU6wN45FqbroVwmunCnhQrWWw/HQaVJaHo8UtUaKsc7cR+J0v
	 gufxZv2aP7cb3+n69nCajnvMPwQ59PxZeopKBK4qs6EdocNcJ/9YRMdcgWk3B9Qxf6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pGnf+VnQ0gQ7k2zw8quRAD7vhomhFwFgMcbXWz8relg=;
	b=wmj2kEGnC+xYKzSRkd7xQUtch++c7LFK61pj9rvCpmJl7YwmRYokSIkt5yt8HFJQBeuJ
	 GMzcgmS0aRgMiiqX8FmmO3ETxKXq/8ROkMibdBWubd8sCMgTzlKJL/ewRCnTPlKNARvxX
	 PSl1BeHjXen5OLEivYNSKSOkYSE7P4Rt2YIZOX89diHB71OgNEHhtEifGeVkdOKlF1HQH
	 bofCEoegNwXIwlYqSDOZ+vGbgsmxAW3nZMhXDtS/bZfVyscz5uwA3uxN2aBS03nT7U0LM
	 PjkbuWTMFbkB5u9fy3mxH+bXPKu9jrDJR6WyaiHLguPjfCkTgLSZSMGR7yjtTo1L49A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DF8k4xOU;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EEA606A680
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 03:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EEA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DF8k4xOU
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso89426045e9.1
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 19:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181658; x=1796786458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGnf+VnQ0gQ7k2zw8quRAD7vhomhFwFgMcbXWz8relg=;
        b=DF8k4xOU68aBgTCfwq99xdT6q99vaEfvdlfWYiHFPzhEgQN4U30rFz3EtlJj3AxKa1
         tDRgqOYWrn5Bxm/dtcOZwEHN6Oqh7U6G3vWFMyFV6TxyTVEr4NUoltf5iXLm9/tUX1FU
         SDXBK5DCTmcAn6Du423gUqjnknMdTCM8X06UAFo1BsDmsekDBSbnYLLZlYMqIQKyfOaY
         dlh9EBnluECYRi5PUIeWCPnHD6IpBLiDPJZRqMZ182uFHQkVHAhm9sGfU/ldbkK+n/gz
         DQZFjVrfu+zEAJcwua5wEJ2eVMCWU5h7FngG6cIeC7xrOz78Su5TTFaZNv5pXoFfnIlr
         Qa2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181658; x=1796786458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGnf+VnQ0gQ7k2zw8quRAD7vhomhFwFgMcbXWz8relg=;
        b=dsHQ8QECvx5NSH6fuSVW28k0Z9UjKLAc8n6P3TMk5Ez0qq98sQQViyWDPWwPov1Wb9
         SK0DXIoshuCEa3X5kS0fpMeBX41muffAXUMjJivKnLJ1y6YEitf2AhppconaSpCUt2UF
         EpwbU0L2vjEevmSWn8Fd/SL/B+1uWw5dw5z74LScab2d42qUTDx+zt69rbYGrgo/sagv
         F7SMccP2r+N1aJ2F+dtnXtMfEvbHAfZE6d84P1sDlYsPknRh1KhLA8AHDYJSxf+dmWU0
         k/q/pcRsioORGpfz58zbflzV7bG1lxlKxXcl5kD+CR5OdEjItO+zn1kFcvkfuCGIFWbP
         SFLQ==
X-Forwarded-Encrypted: i=1; AL+hErGv9WsC7BJJwG+KECyivS9GmbjUBssPMi31GDGh8Km5csKxx7xXUAB6KoyEtsZkFm0m6oZLokBj8b92@vger.kernel.org
X-Gm-Message-State: APuU4Z+dQ/3J6XMQBp5ng4FkKVH3ePoT0yvCEVa4jm/TcITxvaxNy+w8
	lwHkUpt5DilILVD4WHgJHHnvOd9SWM34O5pdkwRQxYvvQYg7K8PExqgep0z2rr1N++B4A2qA
X-Gm-Gg: AZFdTZfGcxTmXqqB4Yjw6bBECy5z7SLTw10h2GLYry4gnHZfMuFO22emnY5omfJmx7b
	fSEZEntg7FJp9u3dbL0xaDOtc9MUL2avikRYpJQU8f4R8oUnUScotaahrMEp3wafFdK7AvLqHUw
	EdIIP98wZx4FPgdbFLjMdrdgAN+XB4qHYzvJCrk7AIRlkviDqt38fVse0HacrpT2NtgG4irn9TI
	auY0EZFlgjsnrZI8W49yrN+dKRVXd11pbAUBv46s33LA+XWKxrhdo6oyAeBlc4yzJBeejadJQzW
	hufqvBK93WD1hLRBtro5ihpXfOCYdjFlpccdOB3b2dH/t/mUmZgz1Vhwi6R0LfsP37QeK+gizko
	O6FFCOkb2Oqv4UvRAkLD1apmynMfyqJHlMRhoeP+H7A0r+LSoMr0dxWFYvS/cGW3nmdRVq3W6z/
	Zcvc2d0YZOmiyvbE+hMXyX1ZK2v+MbLj2rdpjaMbQw1EugaaFKFLct3zajoO6DdTr4x+z1SSYak
	XRZJEfs3BSNTl6REfQVf9e8V69Ed4WLAjVay6+Y+PXCr5VwjI3C8kKVQuk69Qm1QMkZw/fXaiN2
	TQE2gThT9beXChcFWUWKl4ND2oZTdFp8rlSjuAdfj9YGv3HKhG3MFunXJFA=
X-Received: by 2002:a05:600c:4e0d:b0:4bb:69b2:d3b3 with SMTP id 5b1f17b1804b1-4bb8881eea5mr761549515e9.27.1796181657852;
        Tue, 01 Dec 2026 19:20:57 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm571874835e9.4.2026.12.01.19.20.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:20:57 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Chengchang Tang <tangchengchang@huawei.com>,
	Junxian Huang <huangjunxian6@hisilicon.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: [RFC PATCH v2 3/5] RDMA/hns: Size the doorbell bitmaps for PAGE_SIZE_MAX
Date: Wed,  2 Dec 2026 03:17:39 +0000
Message-ID: <20261202032044.1705331-4-ericcurtin17@gmail.com>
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
compile-time constant. HNS_ROCE_DB_PER_PAGE was an enum constant and
sized the order0 and order1 bitmaps in struct hns_roce_db_pgdir.

Turn HNS_ROCE_DB_PER_PAGE into a macro that is evaluated at run time,
add HNS_ROCE_DB_PER_PAGE_MAX based on PAGE_SIZE_MAX, and use the latter
to declare the bitmaps so they are large enough for any page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/infiniband/hw/hns/hns_roce_device.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/infiniband/hw/hns/hns_roce_device.h b/drivers/infiniband/hw/hns/hns_roce_device.h
index 5890ee69247c..1cd57a0477fa 100644
--- a/drivers/infiniband/hw/hns/hns_roce_device.h
+++ b/drivers/infiniband/hw/hns/hns_roce_device.h
@@ -166,9 +166,8 @@ enum {
 #define HNS_ROCE_DB_TYPE_COUNT			2
 #define HNS_ROCE_DB_UNIT_SIZE			4
 
-enum {
-	HNS_ROCE_DB_PER_PAGE = PAGE_SIZE / 4
-};
+#define HNS_ROCE_DB_PER_PAGE		(PAGE_SIZE / 4)
+#define HNS_ROCE_DB_PER_PAGE_MAX	(PAGE_SIZE_MAX / 4)
 
 enum hns_roce_reset_stage {
 	HNS_ROCE_STATE_NON_RST,
@@ -395,8 +394,9 @@ struct hns_roce_buf {
 
 struct hns_roce_db_pgdir {
 	struct list_head	list;
-	DECLARE_BITMAP(order0, HNS_ROCE_DB_PER_PAGE);
-	DECLARE_BITMAP(order1, HNS_ROCE_DB_PER_PAGE / HNS_ROCE_DB_TYPE_COUNT);
+	DECLARE_BITMAP(order0, HNS_ROCE_DB_PER_PAGE_MAX);
+	DECLARE_BITMAP(order1,
+		       HNS_ROCE_DB_PER_PAGE_MAX / HNS_ROCE_DB_TYPE_COUNT);
 	unsigned long		*bits[HNS_ROCE_DB_TYPE_COUNT];
 	u32			*page;
 	dma_addr_t		db_dma;
