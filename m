Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415864;
	b=BzOm5grmoMXfKizRsoGXoXod6u0WIm5vaYfyp+/GosIKf0ENPjJxdw7DEk0o6Eb4/Nce
	 qNRPzcD8pE4VRvvmlytlZmmoT1EE4j7iw2jbd4q501j0NTmIzSjPZ5eoRgxoxUE8Vpp6P
	 w+avSUCgG9MY2+n8x13KsFXOAkjRqFSIAK7VSPxzQ/6hbEnCHeiS2pw8s6HZpDTogKY5K
	 RSQa2SEHtl3jXJsZVCV/+b061NyiuxR3oU8mBbVfPbDn94YZSkuKzoye/soUtLXZolFM9
	 V4ngB73s7ULJxHWsVHo3FvDuEkHq2OxEzUWKCbVlbuaxvbA4xrWMqJFVx7tP1f1+ZCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xg6UckwJobyHbN0m0fAGrTYLoZVOM1mpRhZNkY3vQrE=;
	b=U/AvNcI+h1RtcFbFN8s6qUbM5x2V3g8Iz5rrMrhE6b6KZi+nYXxeXX64X9TOxrJjgPQ/
	 UcQlWSO/GTReE93GrNkV55fuaQy76yfeaKDeHYd4L01f9fzFCr+DXmH04K84G6q4/F+y1
	 p/Vmlcziorf8D+PRCS4xfeYruX0RhbULIyOGo/jWQ3zcP8gDVrmwUshOsODK7fJDnlmbH
	 iEWIDhQ0Nl7JFO4GL3pLdQcMNzIH766DJ4w8uAwsHoASpsGDoM6/1XnedzTgzp97OJydd
	 Pm2s2YhTBAHsFIJHdwDKF2jx4lk6ZzZ6WAdeEBYGTMAS3nyVR8RtwHlLfxf4/yQjELQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dc+gJmz9;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A99A606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 10:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A99A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dc+gJmz9
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-49d611f6938so90969f8f.3
        for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 02:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797415863; x=1798020663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xg6UckwJobyHbN0m0fAGrTYLoZVOM1mpRhZNkY3vQrE=;
        b=Dc+gJmz9OPJqk/AjF4Oei3d0R2ZX7OdckK2Cv2mTre0uo5fMYRHcrl/nEJzDSvPc1w
         6b+pv7Cws7s0u33GgR/4eDaJR0ZNmLUEXViZaP3tkxsoBOxqbZ5DlnaOPuZCoeZym9Sm
         w2t9Eoa2yeBJwlpcTXJL0Bj72sd759JQNPU7A/Ov/SrqCcywaAWMOrRbCpAiKlf7Rs1D
         TXDt1deT3au4v+4gk3LXlZl2J+mQ8efvba0Wmt7T4wjzLSjSz+IS6v3TER9jmxjqhlUG
         26svv2yDmzTgNUZYltl+DHxeUyU/L4vVQGDQAwcsS8YpO3W+048gaptU1VcslPPEtsmw
         S3EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415863; x=1798020663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xg6UckwJobyHbN0m0fAGrTYLoZVOM1mpRhZNkY3vQrE=;
        b=mMpwAq4vqug09PM2o29Nelpi/ZmuUzpkhWSlEoJMz28xfBrYgIgun4ipD6FkCFoZGG
         0OijuUJAkESCUgI9T6veVeC3hWhDkg1G/fnoinRoa6xpKgAiycbl1xIjf939+p1GKVb4
         z96bFZia3F98sIgryuYqo9oWeQMCB7LDG3QFG7YYMsBajcAAcwuaGlmTM3Lvz1XgQQZf
         mqEYmw4fMPeolJOmG5bv254g4gq5ljR5MkNMOI5DDmnKggLwC4tfMn3sTfIYRD/45Pv9
         yf4xOKMXP8Pfz+ZLZW3h3tGY1VFuyXt9qUwylidDzWKU2JIPHTI6f3WcBvjQIJx28shi
         z7vQ==
X-Forwarded-Encrypted: i=1; AL+hErHo9UUKAhij7bsjD4uxBSZ4fvk2QFUaFNuempFBjZcrg7ZP6533XdsNnTC6/ksQoEKrUXcnbvdRxvYJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHl/BKRmOZ7vuTc/IVQMxofnuDjmPgAMXDTVhtIFMCqykg0vlP2
	iTEOEYUFqt4oT1c9qUSgyYDjFoyZNjLABbAy9MIly2x4B5xIqbeLJFjV
X-Gm-Gg: AZFdTZeSupjjHRajC8LhIscZjG04k9izC4vlbT5x9vIVI8YS3izU/R+mvSuBeXSUd9z
	Khqfb1IfRp/TlGxuCONOvJ2LPnayL+whGaDt8DsV06mfHhQPvy1dSgZhIZ3TknCnT4czwy3QtWT
	8f2UUMk4lSBeNeSf30713sISq94uUXf45AjWNN29c9/fydij/WAqnQb3ZZQg+qYFCIWlm1JzMta
	wLO2o+lqkVaIoOIiSinlgKUMSG+h0IZvMKBELNDVvMcLn+O8vO3+nB9gdSYKJ6YzUkR5wNcOffj
	6G19Kz9VXJSRrlWgOgrMDOG18+dUTwmME3sYiM3VomIKG8NFOCbPsUG63v6uMX7l3sl/OR9uB/Q
	j+9+qyMucZhm/9PLiNKDvx6E/nUUZYBul5ggC0Hzd3HbeU/H43zxo/ZLeJ2hWVczpmfa9L6QNKh
	efc4oa865wR8QA9NR21SWUE7hXtw+oEDAPVzzB3J/mcFJZHGiQCpyvjwJiWLbkuUi4Jpq/ITMtH
	dHygYBEWXpWQrFFOpLPiuBaJffvgSV6GtjKg/jrYEyDA27VfHPfL/UOTpgxgThgu8O6YdIYof6o
	CjUTtnHl3OTw5XRTVk9iXxGmjpQqp+aLq+v5fdHnOCFf85s3XE+LKF/Dn+0p6k2+i5dR0S6AghJ
	6MikgTVXaK1Beap+rOC+gmo9n+L+21bg4cd0bs5Rn
X-Received: by 2002:a05:600c:c109:b0:4bd:18ba:406c with SMTP id 5b1f17b1804b1-4bd92bfb575mr30705925e9.0.1797415862670;
        Wed, 16 Dec 2026 02:11:02 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm193014755e9.15.2026.12.16.02.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:11:02 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Abhijit Gangurde <abhijit.gangurde@amd.com>,
	Allen Hubbe <allen.hubbe@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Boyer <andrew.boyer@amd.com>,
	linux-rdma@vger.kernel.org (open list:AMD PENSANDO RDMA DRIVER)
Subject: [PATCH net,v2] RDMA/ionic: sync the page table for the device after filling it
Date: Wed, 16 Dec 2026 11:08:05 +0100
Message-ID: <20261216100808.174468-2-fourier.thomas@gmail.com>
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
before DMA-mapping it.

Fixes: f3bdbd42702c ("RDMA/ionic: Create device queues to support admin operations")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
v1->v2:
  - remove explicit synchronization after mapping to map after setting
    the buffer

 drivers/infiniband/hw/ionic/ionic_pgtbl.c | 42 ++++++++---------------
 1 file changed, 14 insertions(+), 28 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_pgtbl.c b/drivers/infiniband/hw/ionic/ionic_pgtbl.c
index e74db73c9246..256f442340be 100644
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
@@ -91,10 +70,6 @@ static int ionic_pgtbl_umem(struct ionic_tbl_buf *buf, struct ib_umem *umem)
 
 void ionic_pgtbl_unbuf(struct ionic_ibdev *dev, struct ionic_tbl_buf *buf)
 {
-	if (buf->tbl_buf)
-		dma_unmap_single(dev->lif_cfg.hwdev, buf->tbl_dma,
-				 buf->tbl_size, DMA_TO_DEVICE);
-
 	kfree(buf->tbl_buf);
 	memset(buf, 0, sizeof(*buf));
 }
@@ -122,9 +97,12 @@ int ionic_pgtbl_init(struct ionic_ibdev *dev,
 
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
@@ -135,6 +113,14 @@ int ionic_pgtbl_init(struct ionic_ibdev *dev,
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
-- 
2.53.0

