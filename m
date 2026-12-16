Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417201;
	b=ohofA5E04WVxE/T6CbT1jYQuQyjkukQCyeU7nYriE4ZGS+38sjtKQW5dnXoo0DY3lo8a
	 2nq37O/nc9OVbM3O8tHObBzpnCWBt6a9nNZ9PZ2ETvR+b1IR/z0Pnt4zj8j2lHgVqaTqW
	 ISKnpAINxxRwduxadEUkTMrJk80arB0ANeuy6AQq3fnUO9gErBWI8I71xfH+al+HJ5yTz
	 RI6qVjCC9mLrTfytzLjRYbQ4LwvbesZyVu6PBkiAXu33UVA+J6/FR+NOe/PBoDnLSjHEH
	 zqj+7VLtB4mp+Nd045zPSP3hkqwNc58Spjpo0rgC+ZgPqp7bAGsLOqHM9MbSmxKyHiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mw/s4YLw1boDAjfkfwUKwMttBoz7G4Jj9MTmvhYHsis=;
	b=yHiOQv/qVHjavS5Aa2XJSVl/m7wmVyZVo98rhTkVPQuQ7WIx83rxuVHlWAmnbPpEnxJu
	 p31QVSpnZBW7IvPUAQ4ojL28KUY0JyyI0SG0NAcR2UZAlAxG7Pf/UEVP3a1vTldkkpf6x
	 Z3LdoOplsYMrSy8R4U8U45Vtt2oTmVasyNPUpbKBcnEojCnjF3NXppsFho97JZQzrXPff
	 7ecC2nKXMOhYdFlS3t4dRbmpaXDY+aLQ+GHHut1h+7WutUpofFzbKRVRxGXvrzLk6srQm
	 TovucNJ+cXBAmXrdZd43Su5PsVX5dnkmIstmFMRle/9Jtw3efK7WDmbw2UMs5uaiPFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K90q/s4V";
	arc=none smtp.remote-ip=74.125.225.73
Received: from mail-wr2-f9.google.com (mail-wr2-f9.google.com [74.125.225.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B1A606A6AE
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 10:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B1A606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K90q/s4V
Received: by mail-wr2-f9.google.com with SMTP id ffacd0b85a97d-4e359ab6325so371175f8f.0
        for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 02:33:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417199; x=1798021999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mw/s4YLw1boDAjfkfwUKwMttBoz7G4Jj9MTmvhYHsis=;
        b=K90q/s4VvXO8y39zc2ZSkPgTJMHz/OPJMx/Rs4tzUT666uZyTNcYoAC1Ua8LToVv4t
         vKeCf7FTx6uh3hh50Gij5k9E5T+H1upRStvS7k1oTjwuHptqmvCX6Gol4W4LkNEdywBp
         OwpEPamz9PFupZLdnAOBRYgRaipphQo7lk2rHGwZ3cqgXNiSpqa2mBE8PlMya3h+cpLA
         rylToY19J648msHOrA4G65kWGD/ti5Sk7DjLTVq+ue2mf3lV3YjtM4THGnLr1F1JX5pj
         JcFr3nfynPy4KOSIU8d5vH5sTGeNI6qNVBJqcxPEyS80SBgrA25uh8c53S/vqST6wMwa
         NO4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417199; x=1798021999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mw/s4YLw1boDAjfkfwUKwMttBoz7G4Jj9MTmvhYHsis=;
        b=yjLDRvqplFFz4mwIuOM/KO31674YAeBRORA+asswycX/BYb6pt6sFPJaKJJvaIsCp/
         fRYtbrWzmzi4sQBLnG3i3JN1GsWrbnUUEg7cuvm8Yri+EqTjy2FZZ5egDfMnTkqJgrD+
         y5nBYRZhbrqJvl/z3dQ3QfO8qEJDMvHG9UQna68kjshN5fzGfNsXN99TPw3KPmiNoqI3
         EAL0dodebvhH6LuaLBPeLAlp/Y4p5sX2gJfkrtMoxt5Q98vsq6JsKgZUisZ2Zla7SH9F
         8jTk/P7zb8ZNdCXoxqrS4vtoarhicu76PUelYxdN8u/+U98Duh0n0+zo+FAhoF1oVwmM
         tq/A==
X-Gm-Message-State: AB4q+uFV95hmATUTDzvnZwnFrxcV9jK2wUmlGNwtVuKEaYqw3Gd5Gjsa
	L/2MjQbggSFyNlZJLJzJ0B8d4NjDM0Vtk5NIAgODiVD9ZZfrGN2cZ9rA
X-Gm-Gg: AZFdTZeiBjEJ6+j9HfQHCmohCfa17+lRJzT1E6NIsF/LnyxpHXRwXDCJF3BeRzKRyPl
	EQaCgwfRUE1N5nP3fTroUip/1n3Gw6GaEdW4+KM32W/dhWrg6aCoUjHeUcmmQNuX6AyB1IVj2CH
	IuMks2huWzuaL5l6mCi8fSlHEmh0d0pA0LgiUBbQGoq2+YePs4ucygnjbDnkzNbf44MtNiHcMgA
	srInxPCzo36vp8YKW1KhUTvuiWyApxslCyBvj9SpOeghtjb1xjmHUU7v2uioQLjKCP1yd/5xmcc
	qB2Esvgb4qH5U9jqK/yp2VEmbweY0r0MkLVxbVNtJ4qu8BJTIAExt++W1DhDLNiV0/djCi12RUb
	ZbcCvEtkYzGz4LMkpfA6ZJEgT8Taip1GybJ0y9Cqk5MosBAS7xbdWBUmh7NqUJPprWzFVxElwbe
	LByVziFTkzWYZ3SAFsS0g0Ms05i/S3XcMtwbhxVX7zqDvUhUgx0oSH6D1VCPoDxMabyOAlVAiue
	zknhzSP8jVAzeJDwnuXjULDFw0w9tNurtsPyI/AlHMVT2kQ50b82NQyUnPsZRKnpwASU+qDTwGy
	A5V6v4+uV9gRX7gKXH1n/1weAVvSvGiMCQpzMdVTBhdKM+GX0y/uk9Omb5lO5tBu5g==
X-Received: by 2002:a05:6000:3101:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4ea7ebdc9eamr3623430f8f.17.1797417198466;
        Wed, 16 Dec 2026 02:33:18 -0800 (PST)
Received: from serhat-ubuntu.home ([151.250.47.192])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm5647678f8f.29.2026.12.16.02.33.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:33:17 -0800 (PST)
From: Serhat Kumral <serhatkumral1@gmail.com>
To: selvin.xavier@broadcom.com,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Serhat Kumral <serhatkumral1@gmail.com>
Subject: [PATCH rdma-next v2] RDMA/ocrdma: Destroy the EQ when request_irq() fails
Date: Wed, 16 Dec 2026 13:32:53 +0300
Message-ID: <20261216103253.13501-1-serhatkumral1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093740.33240-1-serhatkumral1@gmail.com>
References: <20261216093740.33240-1-serhatkumral1@gmail.com>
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

In ocrdma_create_eqs(), if request_irq() fails for the i-th EQ, the
function jumps to done without incrementing dev->eq_cnt. Because
ocrdma_destroy_eqs() only cleans up EQs in the range 0 .. dev->eq_cnt - 1
before freeing dev->eq_tbl, the i-th EQ's DMA memory and hardware EQ
can be leaked.

Call _ocrdma_destroy_eq() for the i-th EQ on the request_irq() error
path before jumping to done. Use it instead of ocrdma_destroy_eq() to
avoid free_irq() on an IRQ that was never requested.

A custom Smatch checker reported this issue by tracking create/destroy
pairs on error paths.

Fixes: c88bd03ffccd ("RDMA/ocrdma: Fix to work with even a single MSI-X vector")
Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>
---
v2:
- Drop the EQ doorbell write

The checker code includes AI assistance.

 drivers/infiniband/hw/ocrdma/ocrdma_hw.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c b/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
index 35049d3497b1..e04e1e0d7e6e 100644
--- a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
+++ b/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
@@ -3101,8 +3101,10 @@ static int ocrdma_create_eqs(struct ocrdma_dev *dev)
 		status = request_irq(irq, ocrdma_irq_handler, flags,
 				     dev->eq_tbl[i].irq_name,
 				     &dev->eq_tbl[i]);
-		if (status)
+		if (status) {
+			_ocrdma_destroy_eq(dev, &dev->eq_tbl[i]);
 			goto done;
+		}
 		dev->eq_cnt += 1;
 	}
 	/* one eq is sufficient for data path to work */
-- 
2.53.0

