Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827912;
	b=3njuBQFUEzLlOsULfnAiAi8kG85996jEtv6fdGF41eavfcQSUCYqShyWbjbCVx5MMdk2
	 WBGbW1qm87KM6FgnYMdTzQefUYBP7QyaUP1zifvTvqmdN+9iK9VmwhNQYoblEoK5kyer0
	 iuNHVKxQQ0s70gqjnCUkye7FzFfVg4fUgTeuXqzYNlJm+8YfTCh9LlFj7/V7+iznRLmZR
	 gwIBhpVEdhQRYEDNdpjLwyTIE6sKjyBJipn0yqnmZe8zABc1qpLOR6d42waronB+HYBni
	 JG0YG9Tq/bof/kkM4ohRoI8qAlX+lUzEbYJRREWt+JrTRn3LgWUprra5KQyXRQr0GMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tgzGLNerGRcZ7ytR+mR5VB6z8VS/TSdVv47ZZ5z4uiE=;
	b=ZB5K0W9S/4soB2jMxeBt+PPQ+AjxWioUlIDoW/NOmV/UB1dIbP0rSrl8EKDhTLPTKxfE
	 kNdCbSBZ+L7Fhwo2um3CRazDK7u0t/0/RjyFo2obM1Z0MUshd117nm+Wr/gmr/0Gcdn6S
	 G+QRumlXwdmaycFs9mYzRpqnDpWoq2HnbpfsAZmF3mfLiuxIbAuO6L4SRcVidgEQWwjso
	 +YM/yOCuBTaDam/TUI8alVTj80hFo8L80Bd6/GhxxlgVP+A+2CCi5JmIDYs6xeBKiId0N
	 ooH7x59EfWYJPbq21dLGQGLXDXzOmku9yYonoRXWZ6eKVkJrv48tYum0J8ZoyjtQywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVXfo9kr;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AD1606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 14:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3AD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVXfo9kr
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so1374605e9.1
        for <linux-rdma@vger.kernel.org>; Wed, 09 Dec 2026 06:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827910; x=1797432710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tgzGLNerGRcZ7ytR+mR5VB6z8VS/TSdVv47ZZ5z4uiE=;
        b=xVXfo9krwHMJal6ypRUtTk3kSx2x3qMUZSDb8c3GcCRnxKm0o8f63FFyEn9+Os2xUO
         acopwEkboSeoMZIevVzkxR4nfccdugHtzL41gONjtKwNp3B6QX+jpyF2gtoKqxme5wYt
         OBgSUAe+gTDAsqyH9VZZrO7N9NzWJFj/BTzTNrmPRYxmm3hfQNlpxAsqvyZSxBqz6Tf5
         Irr2W6zXAhY8IF/2SCj2nF4HvMbtpQtVvnGe8bOXOLSgnIS0zZgRuOMbgzRjzaJymZP4
         P2wBlQUrUsla0VkpYJ4fxv3ijbCpsDVXUzoy5USu/+P9be+91krLxgQlYjAnRAJ4w50/
         tzDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827910; x=1797432710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgzGLNerGRcZ7ytR+mR5VB6z8VS/TSdVv47ZZ5z4uiE=;
        b=adNw9rT+h+tv77gQwG0bpeln7ter26AEyFaqFH2tAdmJzED67QbV+a52/o6UcZyKj2
         /wWt2KJ0lejRJSQ9u968K5FL3JF23frGBwNgTYpFZtcaddW2/5G45EG53g7rlVqrgy76
         0Mb0Uq1KKQxlDuSv+2fI6Ta8/6JR9C2qGM8sJUj3VTi9ms9QdM1Qu6/3hmNECFWYoIth
         wZJ4k0u5S1YPgYub6gcUEHV/HGkwg++kcpXLNG23B8+HhjirLEzKpvh7meBEEe1JUjEw
         KTxeWm9Zo9oQ6aIPqTdWeos/cwYD0y1rlaDZh5cEdsXfe2uOWvTyePd7/FUsoyauwuTU
         khog==
X-Forwarded-Encrypted: i=1; AL+hErHT0UNFhi/9KKv4e5Z6npmvGaFSkORpBGHfvC98eWDYr6sqjss8EVHiL+tYmtcPnsOGs9nde1dJuPdM@vger.kernel.org
X-Gm-Message-State: APuU4Z/uRNkX72UXupCck5zQPviRZW6VTSv/7xLKaTCBscbJQSSy0qq8
	GQbEbPTMiMfCvbPErGBWZVabHt5CXwvAd25Y1+GwWtFVOhmoDNf7sKsd
X-Gm-Gg: AZFdTZe1YNPWI1xhkZG9+yWvEkXgVOgKe6VgqnTRFbxuFAWzP0MosR1M5PrpkLGdCY7
	gfLa8jntlnEFKq4xs0eYA+yfNIEb0JhxZc8h7/K8GEdtmPllXobRbwh7wkc9RAMCdyAaPH6jlh7
	lMu4ZSAX9bErQp+VKHeSUG83tF3gotZ80eHlNx9PmsQngjg8qETng6PhwBjJZRKJfDA4f1s/wak
	1DvuE4m2xJHMJUfMGJ3IoJ+P3VvNr7XO5nYJCI2aT+1jN+ann1JuQqtIWRbVxhPIB8GAFqSzU0D
	JQFnngF2D7yHLo+Ul8HBFpn13FirJnmJZBfYHkMQS5VAidvFUzy8BE3MZLRiuAJc1ypxtlnyi83
	SJHkJ7/7pFKBKyv1KmRG4pWlM/bHqmkbvYHl9LyKc48D6S3Q03HhWHUehX1gc8pWGLmLDrlEZwx
	5Gk9wGl5QSHSMAraWRHRRRZOXIOQahNw3pZWPuwZgeQ7RPs8PgYjOORviMVWQf1J3eOt7KCb0xM
	DAoUlW/30zAV8uO60Z0rYTHoILo/1mIIVxR64Pz8liduIwrViN/PjyEe/OTAstC9iOsdb1JUTIw
	AIM63//TmKVP8I81156BIIbl3kHc02UG+vKWLlWvR8LAO4zSHgkT3JKTE6v2PmkNqKE7sok+NdV
	jKYF0YxcfSeSsoTMMyYM=
X-Received: by 2002:a05:600c:5343:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bc11e2c971mr20732055e9.0.1796827909991;
        Wed, 09 Dec 2026 06:51:49 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99d2dsm43859445e9.8.2026.12.09.06.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:51:49 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Abhijit Gangurde <abhijit.gangurde@amd.com>,
	Allen Hubbe <allen.hubbe@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Boyer <andrew.boyer@amd.com>,
	linux-rdma@vger.kernel.org (open list:AMD PENSANDO RDMA DRIVER)
Subject: [PATCH net] RDMA/ionic: sync the page table for the device after filling it
Date: Wed,  9 Dec 2026 15:50:27 +0100
Message-ID: <20261209145029.96219-2-fourier.thomas@gmail.com>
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
uninitialized kmalloc().

Sync the table for the device once it has been filled.

Fixes: f3bdbd42702c ("RDMA/ionic: Create device queues to support admin operations")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/infiniband/hw/ionic/ionic_pgtbl.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/infiniband/hw/ionic/ionic_pgtbl.c b/drivers/infiniband/hw/ionic/ionic_pgtbl.c
index e74db73c9246..86dd621223e5 100644
--- a/drivers/infiniband/hw/ionic/ionic_pgtbl.c
+++ b/drivers/infiniband/hw/ionic/ionic_pgtbl.c
@@ -135,6 +135,10 @@ int ionic_pgtbl_init(struct ionic_ibdev *dev,
 	if (rc)
 		goto err_unbuf;
 
+	if (buf->tbl_buf)
+		dma_sync_single_for_device(dev->lif_cfg.hwdev, buf->tbl_dma,
+					   buf->tbl_size, DMA_TO_DEVICE);
+
 	return 0;
 
 err_unbuf:
-- 
2.53.0

