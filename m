Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117808;
	b=aCReAgMlgFMIVSP6EiAaJbBT86U8aHNY9MHae9YLerf1BLwUcdgb58a7RptakhUIFGZt
	 YDui1UQ5rDpUsFDTJKZo6vQfHVqk4n5jZpPxb1zdxLI0Rx1IHG+pPBLxh1N5DsyDtFY6S
	 RjObVMJdqrf+tjeEJnGE018pk+z9pd6XhaTTijkHVVbBZilCz5GY0iw5VVLXZY/ktgDye
	 etnVnfG1qHgddrJ0ypNXT+XDeoAwgvpMECVrTCP+mHJwrGEKolvjDkBhqVQ0bfY1+zWia
	 dr3VXOLpEobxsuMFFIP3eqwgYsC2sQAGk7OCfgzGcui6ItmOjqg+v6LF5+pEIx3yVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+A8v/7WnojrqmayHlT3WR/WdrV5XH3Ou+Vr9sG98oIc=;
	b=n4l2G3D5QV20b7qBbm3z97oqbbDwnjRPGIZ+7yaGO5TV24PeO/SCY9ptNW+DvXdJn37g
	 LGNh2ND/l1dvUqJUhKHt/fCn+Kecd3WnAzJ9RzFx33THSlM1QWdunpYoBbQ0liECbW+3y
	 WB74Uskh/rxqlYYtqvxhm+0h9YKhoD1H5LniH8X0fTWy+Cov5H+LnSGLT09vsiTqyzmfv
	 ZkkQ8rYZNHiXhtTcnQrtSl6VMX9uMgVYa+PBSP/U9GDWGPd2yrdn/fR0OFmQRse6Uym4K
	 53noXMlR7BclE18aBohHMfp30ErmI+MTojR7U41HhwIzctscufLvecFJUKfJmjy1TiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1JhI6Xy;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CD9606A31A
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 09:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3CD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W1JhI6Xy
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49d611f6938so465929f8f.3
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 01:36:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117806; x=1796722606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+A8v/7WnojrqmayHlT3WR/WdrV5XH3Ou+Vr9sG98oIc=;
        b=W1JhI6XypRBw8mGhhR5PgwqeXKEEX6wFjEqpvrt9Aim5HzWb0OhqSl6mdeobejHv7y
         2Iq2+ATQw1e4rjjJ+PG7NJGrMazfpBGkGVIRVLJ+0W5mr2o3I8gIufHMH9y8vumG5mKq
         JbL2b78wgltkVsFpQE/N3zrsuQ0evOGG3ylGr4cd8eOFWoYU2JbrbaNTBXgy1JIP/8kK
         d4UgLeKrZg0IvUedkEpswTcNxB6UJxST0hmdrS05jItZtGDEvFR92w+VEaTdAsCk/Z3I
         lXQerzEIbC6EdGLT+LYpQf1KBB+jPTV8INfEtFqhM6prvqGTZpiA+Y7pK+BjMGMEKeHX
         d+Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117806; x=1796722606;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+A8v/7WnojrqmayHlT3WR/WdrV5XH3Ou+Vr9sG98oIc=;
        b=lo5OEFmI3TKTYGP4tzAz8PXnw6vVS/cuUwEBBnVhHsI4oVLpsSQu1dVDlYjAAlSrgl
         I+MaGJyiLOAow1Mu2Qf9xH+0MgIXAgwdk5uqIDJfQiwRTVflXC3wxpOGxnBybX4Lmta2
         Pj7Dc+gRIBgTACQ7N87AZjId3fiFu2IZAaHD/hoC5/95NkLUE1YmMUfZz08hcxYdy+WS
         EbG9Fs14VoqIrV82wXOt7MxJ9DIUzVzDaBCxyHaKKJHjw67Fb6/hJ8ShKDDQ+GLglY6i
         yio8DkvRrTTaqjG2lyH1BqD6jGjnX4ZN8uqfFBJczsNWTv039KrhvRt+16duBMa6GXcV
         UZzQ==
X-Forwarded-Encrypted: i=1; AL+hErFLV6B5Ws9GCCy24jHJ18qjOANJyduPODlvFUoo8d3Gvk7zJigOf092O3hvVl3wgUigoCPV6eqE+Zok@vger.kernel.org
X-Gm-Message-State: APuU4Z8eVYTUdUU7MqYyu6ojr6LnlJPEoBMWZJ3bTysBbYLKEqhaSY3j
	In2rlhOlqj29zxkPUs9By+fje7VhMHg/2eceFCDdlLGjGGvSf8P0IvrR
X-Gm-Gg: AZFdTZeb18dYWZCHB8HXTs9gkMkJJ9T0+znJxZuyo+VsJoTdBMMBRMDK9HLfLAAhCAd
	+J+H+0PqdfWpNknvwWbEYDIlQf1+4OlK71eAvSIE/u2lvWSH2KAHc0I1QAAmN9D0IngbnKgwjRh
	d8sCaZIq2rEAEDsdVX93qPepItB0yjkePfbPGVcThPHMaeZZhfEr+RauYP+pgwbiis6raKq8ol3
	VNND21Wnq0EZ9m7Hzi2+KAfi/GE+RwddKldh361C+7HaYDLSBqv3ArqmNPm0zL6PBNkf0dBGpYF
	ZhvzLfnCXewTsugeaknsEHxe4HI/HLskvoyrpT5clsrLp6vrShcospgqS+QxkO3b4PtJ82EQbvS
	D0jKc9L+HaKtji9Oy/JtlmrQ0wagV5a6s+7ddjUs6OJphMtHwpQ3qUsbmBCHhkD0knQjTWWMD8U
	Z2C77CTJjFFmXEBfoxmTEkysk6WOCsrx6GN1koObV1KbOwHkxEeOzIcwZsmWZndKjqd4T4cVBkd
	gMtcW8CP1RBrxutrVdKoJBsSXMYi+HLTILA6yxRqJPFBeppr827t4tHU4sJuucIh1iVkBB9aQ05
	ng6BAtODUHn2ShDuPZx1OVgJIUElUBCKurnLyhTg0cYUbrOFHVA6jUC3cXLRmmNHS8O5/Vd4Mfl
	/yaVnB5mu9FXZMLbdjjU=
X-Received: by 2002:a05:6000:4a15:b0:4a6:9f2f:4151 with SMTP id ffacd0b85a97d-4aba57e9972mr64046158f8f.0.1796117806057;
        Tue, 01 Dec 2026 01:36:46 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm68083177f8f.30.2026.12.01.01.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:36:45 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Abhijit Gangurde <abhijit.gangurde@amd.com>,
	Allen Hubbe <allen.hubbe@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Andrew Boyer <andrew.boyer@amd.com>,
	linux-rdma@vger.kernel.org (open list:AMD PENSANDO RDMA DRIVER)
Subject: [PATCH] RDMA/ionic: unmap query QP buffers with their mapped size
Date: Tue,  1 Dec 2026 10:35:41 +0100
Message-ID: <20261201093543.6922-2-fourier.thomas@gmail.com>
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

ionic_query_qp_cmd() maps query_sqbuf and query_rqbuf with PAGE_SIZE but
unmaps them with sizeof(*query_sqbuf) and sizeof(*query_rqbuf). This may
lead to leaving part of the buffer mapped.

Unmap both buffers with PAGE_SIZE.

Fixes: e8521822c733 ("RDMA/ionic: Register device ops for control path")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/infiniband/hw/ionic/ionic_controlpath.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/infiniband/hw/ionic/ionic_controlpath.c
index e85c382f9140..a6f8699f8d2c 100644
--- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
+++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
@@ -1801,10 +1801,10 @@ static int ionic_query_qp_cmd(struct ionic_ibdev *dev,
 		kfree(hdr_buf);
 	}
 err_hdrbuf:
-	dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, sizeof(*query_rqbuf),
+	dma_unmap_single(dev->lif_cfg.hwdev, query_rqdma, PAGE_SIZE,
 			 DMA_FROM_DEVICE);
 err_rqdma:
-	dma_unmap_single(dev->lif_cfg.hwdev, query_sqdma, sizeof(*query_sqbuf),
+	dma_unmap_single(dev->lif_cfg.hwdev, query_sqdma, PAGE_SIZE,
 			 DMA_FROM_DEVICE);
 err_sqdma:
 	kfree(query_rqbuf);
-- 
2.53.0

