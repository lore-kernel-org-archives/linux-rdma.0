Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181661;
	b=whk7D55YpQdQuMEOFMsPEdKLwRNlUeOjxvxpEynsFmitg0ENvTvE00p/sFjVmjTlCktA
	 tGp50ZamCsG2jImz6e6qN4J4CFZqNuMCwPZWuJXTcX5PU3dofi3Z86PnY2OHztj0j2w/R
	 OZqVv7BQux1w8xcHeHgnyIL7DZxLKP6psMjgFBZImmBzwV5AFExTpub4HtfVdh6dQucO4
	 hRyXZ5mddL4CbrvVqPjbjTEQNomhfv1Vhxap2Biib/k1yjtCDu8IZtd8AJp8z5d11C1o0
	 8B7+N/0oDCR4i+6t0S9PeWHmpLV7tqw29Y3I4P86/rhabz9SNwdfLuiZD5Gep79Qf4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n6ZkNpmgspdjSv6DrcLM2Yip//YT75ShCVMhqKWtKlQ=;
	b=m4EvySDInhmdBchnd2xLcTRnytxb1W2qRnw1ka4mzX9wWQ++H0rnWBy1HKDymi9pmjth
	 Lgi0yhAmkZ4bg14VSR+/ueePL4VuUO/CJdrLEHsf6HUehxAo0ojcW0PxKQRqndbTduGY5
	 9LH/gNd7mgNEe7me9FFffQeyAKjeOZZ3y0hGfp2YPrDqtbRvaSG1KMfFBO9qeA1EQtILZ
	 StuJAYC12rDnZgYU+im8UtqI9La1hdImTSiwDZq9m33KIP7ycnSWsgW1x549UvA5Qbe2e
	 CG/ipouka5I3LYficJnbr3mOyrdCDopoPdxMJ6+5vYZoU0xinvC2BVSx6kivnnyN/Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuQLZsIL;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966E0606A69D
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 03:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966E0606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuQLZsIL
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1247206f8f.1
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 19:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181659; x=1796786459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6ZkNpmgspdjSv6DrcLM2Yip//YT75ShCVMhqKWtKlQ=;
        b=KuQLZsIL/dAXGxMSk7NkdTu4QYy+u+Ty7M+DRTTI/LdagSkMS/y/38XR3m87Rd1Psw
         /7LzyfQMp3kl3QuOzMLtCbnLPx6pvFtBchO/8pVQyU0aUFnNPbgIU8gdDv5tkU/Xq44o
         J9r6jIAum+iK9UPPdXDl2kECPdzz625uEnAEFuLg3bBWkjgALdWa4abmLDT+UPpcrWdA
         7c9d6k27PrEyhvA0FINMN4pjPdS1lKGqCPkk7But8XaQlmoJfa4+06de6hylvkK6Zq6C
         HldS7z+3J8C7AW17GNmFNY2sVd0w1JmHAeyF1Vh4Zyf6Xdg98R/RwdufnCzjZ04YftqP
         wfvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181659; x=1796786459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n6ZkNpmgspdjSv6DrcLM2Yip//YT75ShCVMhqKWtKlQ=;
        b=gN1Joy+/XM4FUMiSpEWZ2SoU/U4LlwFBbo4DGKBrZa+wUHb9vk3JvD6s5IJUmByUgw
         AsFzm5eqhX9wOR0LgpFwjKjp9UKSj8Dm6PQRkVHWTRHRJAmrgSRi1cCzrEid6zu7IW2H
         j+oxbxgofDn3JalCnUY+gPIEEuR0sRHcYRCJ6BA7o4zTtEgyY6hdVEydSkPe6exxyYYE
         SiyDlzH6aBrbP56jXOAZPVxzggFtlfQmUxekRxNXsJUKo9wW4P+DsbM6Kturi+VUmTPz
         v4TP8tZNp/W7G6inzaXB3ktvPobT+uZIyBtq6kArNGS5JisLrQ4+Rh2wMayXwy7zeDqG
         pHJA==
X-Forwarded-Encrypted: i=1; AL+hErFaI/U5/iH7ZrsEy1Xc5Y171mMHvTV0LfzXTCwJK4BIrQP82iscysuLaUORHJTDplGr8gN3Q05boGaO@vger.kernel.org
X-Gm-Message-State: APuU4Z+/iqqcqXtQ7BUtyQ/5k9+hs3Z6rdYYUdiA2BMgsVzRb29IvXnr
	q+D77jrJPzGYPIHHu5jhnjlfVJ8VfHzYnpw7kMZIls+BagC0qGb2ImL8
X-Gm-Gg: AZFdTZeOGeFG30VousjfxRjsAQzzkyBd/iBZ2OhBHrEDMcL6BBtokyN+C6sAwZqXX2L
	XHjVJ77FbO0Ag+LtkurNIWUWAk4tTyTB1z36OFk72MggjjWC+ggpKoLXT9wsHVL+X3ePcC32DPv
	qTr6631oq8P+Xk2H0Tu68dQMv2/yxbolehEBShr0kiiT8cEXmi56NP2Ifrj8yORf5nDKIUz8KEI
	l2GCVnYDsJxIaFnd8mJjSO0UWpljQt3BuFgFOR92g/v9nKEbhLmq3xCVu87liumM+v3el5J3xaE
	LAO02N9dlvgH9DQiNX03t9ChR6azQJxgP8HZzLWZcwCJBmkPzTfwc1tiJztHbk2YWWVCEzHc1r7
	Nqq5/COZ1XMHmucM75bUMS/9rJPk/cYv+Yqx7A13OyR3qnfhXZjsq/kw27uYhaeZwsGln9Eqvmk
	3m0KqAOxX9CeQIBePYrw9JIDxgy88GIUAZwSwn+NhUqfm0JPlRbj4Q6FgGwCRI7hkXhMfkW840l
	yGPfpoToeIcs3M7McSqEq8rnlmPkLJTnrsGimKP5Hph2pVoytSvjMELKhxXV48be3dtOkQJm9Ex
	B2zyffBLBKNRZMShBDQYMWddJfKmN1NMgP6+Kg==
X-Received: by 2002:a05:600c:a05:b0:4bb:5e6b:49e with SMTP id 5b1f17b1804b1-4bb88807c0fmr777546645e9.6.1796181659045;
        Tue, 01 Dec 2026 19:20:59 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067a0e6sm571874835e9.4.2026.12.01.19.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:20:58 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Michael Margolin <mrgolin@amazon.com>,
	Gal Pressman <gal.pressman@linux.dev>,
	Yossi Leybovich <sleybo@amazon.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org
Subject: [RFC PATCH v2 4/5] RDMA/efa: Check EFA_CHUNK_PAYLOAD_SIZE against PAGE_SIZE_MIN
Date: Wed,  2 Dec 2026 03:17:40 +0000
Message-ID: <20261202032044.1705331-5-ericcurtin17@gmail.com>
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
compile-time constant, so it cannot be used in BUILD_BUG_ON().

Check that the chunk payload fits in a page against PAGE_SIZE_MIN, so
that it holds for every page size.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/infiniband/hw/efa/efa_verbs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/efa/efa_verbs.c b/drivers/infiniband/hw/efa/efa_verbs.c
index d56eb132545b..1c27484e5b39 100644
--- a/drivers/infiniband/hw/efa/efa_verbs.c
+++ b/drivers/infiniband/hw/efa/efa_verbs.c
@@ -1478,7 +1478,7 @@ static int pbl_indirect_initialize(struct efa_dev *dev, struct pbl_context *pbl)
 	struct scatterlist *sgl;
 	int sg_dma_cnt, err;
 
-	BUILD_BUG_ON(EFA_CHUNK_PAYLOAD_SIZE > PAGE_SIZE);
+	BUILD_BUG_ON(EFA_CHUNK_PAYLOAD_SIZE > PAGE_SIZE_MIN);
 	sgl = efa_vmalloc_buf_to_sg(pbl->pbl_buf, size_in_pages);
 	if (!sgl)
 		return -ENOMEM;
