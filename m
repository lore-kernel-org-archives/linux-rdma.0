Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417408;
	b=bsdy128cRBH9RdQ3/z7sJ7o7jMTJgYrn0y8/0/Y4RjQYMkRBqmw78tKbYl7tDUAga5Y2
	 99j5ILricumQ6nLN+ggjcptU2Odf5GbNwa0yrp2+uEZaFW2eOac/PD3+khcX5JTrGhH7L
	 NwNFpmtI2xs42SWhxXqYCcMgc4dFCxHmUZiQDovu4ImNvEzzsq0+whPNU+QdBIP8sJh1R
	 ATtz6HC1YKFdYXOYM8jB4wVS2skl62kGq75hGpGAGecaYN+nC4eCP/bP+805chrBfAuFY
	 NeyIy+0oOVG+z25dwnhveM60n04X5DUZ9ME+yCDxi3YEG85Aoob3wOY2NeyOgMwUrWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=suUtrSVscPgh3mj6E3QPGrVu0Ifkhy/0nUOkZ+CjHZo=;
	b=lqAFqiSPa4ueAj3xdFZNHIE6lB0nybMOjjkAaU4cM6cqjgPcAB2oRAsh2eKy24+37hLC
	 6n1S2MISnXd6Lo5wnMrkffZT7tq8BbTudi1EzNDVoSoXv/iTexVQChyS4GSvIE0jTeo7j
	 Wz9kaYgFV2L3MP9Ooilk005bKi1DiEqHzOD7piI5YSmvb+J2qc5a+C/tcMmlUlbzWmAkZ
	 pHJ8OIub1tsB8r8+aaCjdsTJBGlLHuvb0PxQcuNXaUzyaR20E23vapHxtVu57ZYvmKJ1y
	 AY6dyaJP1S8XMInI51WtfAwPYV5/GqUZoLYgLEWVmc8oaYbJfOOgU+FvF18A7H8BmYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M/dokjsN";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284B5606A320
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 10:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 284B5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/dokjsN
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48df3912dd2so157904f8f.1
        for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 02:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417406; x=1798022206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=suUtrSVscPgh3mj6E3QPGrVu0Ifkhy/0nUOkZ+CjHZo=;
        b=M/dokjsNbM3FGYG1UPi5yNFQmgaO8+mJo1GgwR9H4nq88oE5RUc6Bp1JEJFDAHfxdc
         LgC5xLu7TPLHhT4QR6svOKN2GB9IDG4wP+xJN4UxZ83bEnahU7HQEZdKd3yC3b6CrdEr
         a1Qm5HSYloo31ESYJInneTUdFu781KgXoTl+SW/oCq9LhMe+YZ6RZbX6DIBon2TcqPum
         u5X2Zb+h2PAgvJNhYjkSO/MX3Xza2YZcavctfRJnmFnMv3elOrSbn/+4W94mIkLSIAv/
         8gfdHeid/pVpRSrjAk4dLrAQchlRXlTIv+GGjSOlyD7hfyCHtZ4/7hbDVngLfQt3Evss
         rxrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417406; x=1798022206;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=suUtrSVscPgh3mj6E3QPGrVu0Ifkhy/0nUOkZ+CjHZo=;
        b=VO/y2lpJC/ZuvZDCZDdjsYpA+VUusrCnLA4LdlpVTVwn9FT4qSQ+j52pU49ZEvvnwE
         ryF3FByTvmxZwotneA8heRHqLgReTXvCjkflA4qZwuHk9ghn57hC4FE9UxSP7S6hRJ01
         BTvfrfn15EgliNmzCdj16Y+2BlBCe28esLS6mdyHHS/wCte/9LC4RaMqJSB/JdQLHaAh
         Mrx00qiNpqeWHelhipa4OCgNfanG0tdlPP4ETkcRdIyzNSoGJofDWwHkPGedrraTRHqW
         2xV+3zRJuyfpUM+YakE2IZn7RSevm8lDgKVSJN9LZMIpDQ+StFPi/r546cXYCok1XjAl
         NMdg==
X-Forwarded-Encrypted: i=1; AL+hErF8x4SjXMR9pLEK0hPfNuJX5gGiGDGD1eTOrRp5P3LpYafuhqq0duzpWT1fBuh/XBOoD9bMoSy6ONFG@vger.kernel.org
X-Gm-Message-State: AB4q+uG9pGyyIyN41HcFA6fsxGeIYm2kggHfbuMxqn5RGORwP70b+E63
	gNfFiiHAh1BU2DOb5fkTwOglaQm+jo/1pa3wUwXA0BO6mLyeeJJmUnaV
X-Gm-Gg: AZFdTZdhPxjUY/Pdmd4wW7V/PH6FMBvYL5hTH7Yxg5VhceeJpQub/adVhs68kxdnHvf
	iMf46aKEhk1n7nj5d8ADFL7yCMIIqiYrcYJfxKZ6/LT83yAJ6zJa2FduHdVT4xfTW9cL8t/pF0u
	o7tpKbmDImGG6TCYLSmiGZYyq4WLK449x1H2KP1wcALMjnYCxmZQUal8CUOSCOPKl9sGVlLCI5x
	FPtDnI9lRK6KLO6AH3lokxwv82LZu4qBhQz6D7GgHDdupazlwNSD4mJOvc4bfKWz5i1bBFLd7tO
	Yd8DC+VBg/5+sa6GPDrbMmQXxs4tCJA1V+kCPw/qwYs3ge30FCiqtyxfMMmCSn+4+MRSaUYJ3SE
	FXsCL/8ak19sizApjGcwAfWyKbulxQp/kDtOek3zT7OlNCvvPQUW1UXVNhMoWUkEG91IaejZ1dM
	5yWaEGfo3uNz6WyCeTA9kpR6WTwyEtwKUlfKlohFoaljZNI0Ky5qpU3xTjXPOZvgmcU3IJynJiy
	noIH3WRM9EiMkLm88BIaoKRNJYdT+1n3t6sl1mxQNZcITplJZUtV3YjxCPZ4rryS39WQVjddPcT
	IB3/0T7pySDqA9J2aOV4xOu5ysDlPLvxn77DMZs7bIhkW0aX3ltdsbb7hhaqk2kDQrTuumCZEuD
	gn86pyKNH4FWn4q27x4git/Pp7pNoGea4bXV1ll8J
X-Received: by 2002:a05:600c:83c7:b0:4bc:3acc:123e with SMTP id 5b1f17b1804b1-4bd92d0c4c2mr36407925e9.2.1797417406391;
        Wed, 16 Dec 2026 02:36:46 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm5366043f8f.4.2026.12.16.02.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:36:46 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Abhijit Gangurde <abhijit.gangurde@amd.com>,
	Allen Hubbe <allen.hubbe@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Boyer <andrew.boyer@amd.com>,
	linux-rdma@vger.kernel.org (open list:AMD PENSANDO RDMA DRIVER)
Subject: [PATCH net,v3] RDMA/ionic: sync the page table for the device after filling it
Date: Wed, 16 Dec 2026 11:35:27 +0100
Message-ID: <20261216103529.208499-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ionic_tbl_buf_alloc() maps the page table buffer with dma_map_single()
before it is filled, and ionic_pgtbl_init() then writes the page
addresses into it with the CPU (ionic_pgtbl_umem()/ionic_pgtbl_page())
without syncing it for the device. The device may read the
uninitialized kmalloc() memory.

Split the buf->tbl_buf allocation and DMA mapping to fill buf->tbl_buf
before DMA-mapping it. Change the err_unbuf error path as it does not
need to unmap buf->tbl_buf.

Fixes: f3bdbd42702c ("RDMA/ionic: Create device queues to support admin operations")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
v2->v3:
  - Change cleanup of ionic_pgtbl_init as it does not need to unmap.
v1->v2:
  - Remove explicit synchronization after mapping to map after setting
    the buffer.

 drivers/infiniband/hw/ionic/ionic_pgtbl.c | 41 +++++++++--------------
 1 file changed, 16 insertions(+), 25 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_pgtbl.c b/drivers/infiniband/hw/ionic/ionic_pgtbl.c
index e74db73c9246..13fc925b9b6b 100644
--- a/drivers/infiniband/hw/ionic/ionic_pgtbl.c
+++ b/drivers/infiniband/hw/ionic/ionic_pgtbl.c
@@ -52,27 +52,6 @@ int ionic_pgtbl_page(struct ionic_tbl_buf *buf, u64 dma)
 	return 0;
 }
 
-static int ionic_tbl_buf_alloc(struct ionic_ibdev *dev,
-			       struct ionic_tbl_buf *buf)
-{
-	int rc;
-
-	buf->tbl_size = buf->tbl_limit * sizeof(*buf->tbl_buf);
-	buf->tbl_buf = kmalloc(buf->tbl_size, GFP_KERNEL);
-	if (!buf->tbl_buf)
-		return -ENOMEM;
-
-	buf->tbl_dma = dma_map_single(dev->lif_cfg.hwdev, buf->tbl_buf,
-				      buf->tbl_size, DMA_TO_DEVICE);
-	rc = dma_mapping_error(dev->lif_cfg.hwdev, buf->tbl_dma);
-	if (rc) {
-		kfree(buf->tbl_buf);
-		return rc;
-	}
-
-	return 0;
-}
-
 static int ionic_pgtbl_umem(struct ionic_tbl_buf *buf, struct ib_umem *umem)
 {
 	struct ib_block_iter biter;
@@ -122,9 +101,12 @@ int ionic_pgtbl_init(struct ionic_ibdev *dev,
 
 	/* skip pgtbl if contiguous / direct translation */
 	if (limit > 1) {
-		rc = ionic_tbl_buf_alloc(dev, buf);
-		if (rc)
-			return rc;
+		buf->tbl_size = buf->tbl_limit * sizeof(*buf->tbl_buf);
+		buf->tbl_buf = kmalloc(buf->tbl_size, GFP_KERNEL);
+		if (!buf->tbl_buf) {
+			rc = -ENOMEM;
+			goto err_unbuf;
+		}
 	}
 
 	if (umem)
@@ -135,9 +117,18 @@ int ionic_pgtbl_init(struct ionic_ibdev *dev,
 	if (rc)
 		goto err_unbuf;
 
+	if (buf->tbl_buf) {
+		buf->tbl_dma = dma_map_single(dev->lif_cfg.hwdev, buf->tbl_buf,
+					      buf->tbl_size, DMA_TO_DEVICE);
+		rc = dma_mapping_error(dev->lif_cfg.hwdev, buf->tbl_dma);
+		if (rc)
+			goto err_unbuf;
+	}
+
 	return 0;
 
 err_unbuf:
-	ionic_pgtbl_unbuf(dev, buf);
+	kfree(buf->tbl_buf);
+	memset(buf, 0, sizeof(*buf));
 	return rc;
 }
-- 
2.53.0

