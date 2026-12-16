Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413887;
	b=punWJs1eSMuzV49m0XDKQ0jTNuiTYfGDUkjLDEDqDS2qksjuBXGfIDKKzF+6kNUKIpD6
	 1pTORKo691u4v6ZL/zp7MvUg235xfQAY5B6K3T0CT6oqKTYwFfLJl7Gaw+hYW9onq+i4U
	 ALvtsUsIlZf4sHSgD7fBKhbATqEeZrQ21i57ofc88LXfwy5i3FwgBiJTD3jPcxRPM2bJp
	 Q7xM0K7xb0X6GwhnxYxegOkpnJfue8rbkHQ5QEt3B34nj+MjKQgjlR4hKYmIFshI6caqs
	 yaE7XRnU9k5wiohh4kJjDliEjy/a/2CI8l9Y0z1zxVxR1RCL2Nevadi6E524PCsC/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u6X0LpHqILRHA148cksUbtFFumbSZUZRqaj1Alr6neU=;
	b=Iw4GD5sM+WdkfsMiekiY6zaestyxgaFEYOHIoTDuNUsy3WSDRl6KAl3b+r3Vh1ePw9ct
	 JNFrqTHwJPsw7/vdkAVzsHbYSDft5Wb0JWfp5OhaTwgtDSEkej3GQVKYd+Mle4pT338gc
	 HHnLQv8jzj2g5fag8kk+7dV7nPXq2DX64RLd1o+NbGc/gpqPl+UeFlly1PeimdLzD5XrI
	 WtUjthO4w4cNefedLOTh0LVhedw/KIwUlzg4YREELQudWoz56fcJtGK9eINZJNBWiT1YA
	 6Ej/PNKAtz1u4rr9vnULazIUntQdSZ5+qYJeG0rcSIUNMPakZCGP290w2VhDqwlfHIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdQayGcB;
	arc=none smtp.remote-ip=74.125.225.72
Received: from mail-wr2-f8.google.com (mail-wr2-f8.google.com [74.125.225.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08155606A320
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 09:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08155606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdQayGcB
Received: by mail-wr2-f8.google.com with SMTP id ffacd0b85a97d-4e7cde520d4so402930f8f.0
        for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 01:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413885; x=1798018685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u6X0LpHqILRHA148cksUbtFFumbSZUZRqaj1Alr6neU=;
        b=UdQayGcBzZ+AVMGUmc5090iU140ip95IHAszg3WDV1AN7O/7I8aIvbyaNDeukOPd7W
         B3Jmfd4m5xT9j8z0fC7kkKr190TgMa5fEXhITMd9EjtiGdIJswjGt/gT6n8qWVPjBAhz
         YkIfvY/cYv4GyobYumfOTRomU7GQNGW62DvnOjKUIqVyGyfOQVnhqt02EtZUXUuQP8AL
         XaID2ovuO9ssWalDKu4Rms6AuZX56nlXC0cahbiWOVG/UcCA45QVkmWhd6Xgf8FzapYj
         +QQuu54V7JrO90Zomaqr63yNFbCvnI1ksMyNNmNVV8XUVdXtvoW05JdlMJcVBVSQHBSy
         P6bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413885; x=1798018685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u6X0LpHqILRHA148cksUbtFFumbSZUZRqaj1Alr6neU=;
        b=PsiUyaW0oK2ugaVNb9AONMxzu+aybgkK67Ype9E0EyZpMLoPVeWuWQeNVM5CeqZs7A
         e4fpfj4u1xU091bB7VC1IZRCiSHnMMyt+VX6XTNcpWL+0u6tYPuCYk5FfKNnzo+0OTaU
         GkzipciB3ETrXrj+JVyb34Kr/MVDtw14FC+i+w3dorHiB9kme6RXeIqVNlA9NeQyDYrt
         au/e4fOFlAgy5CdKO2lxiB0rfhFqyXQW/JDiZzywPqwE2q7gQ41TDOsr430hDnuRkpEJ
         XcxlSS8kKVM8JGfTMiCRTrSAlyb2W8BiAveizfqNugrX93N6oe0/QpcpYV0M8jnfQxhK
         VPXQ==
X-Forwarded-Encrypted: i=1; AL+hErHEOGZUCvK6ifWsR3Stgq5niyJjlUHAXLBl61NVPbz1rfbAihMYsLUrCYftcxKYUB5an6t0hXSNqmAn@vger.kernel.org
X-Gm-Message-State: AB4q+uGzMNAw3wcMHqqt+5T27EZqtOfp/tl904fKC64aRK7qc+a4jYej
	jas4pTs18ZFwJbPPZDsTHtYsTZC7OcTwi0UwvwTVfAHw5wMye2BcvgBj
X-Gm-Gg: AZFdTZdnVONc3VCN2afuCobLBrPod017RHcaxA7D5Z1tfMax7KbkZf4GA/5X31HWud6
	NcdRnsnqONfjWh+jlkqpXzZAqIlPooLlEc7yiTUltuXF+VAcKpTU6hehS9j1zk/fVCdEo8KPiK3
	pNbL0SGGfNM01TMYO+SyXg2Gf3jsxgDPpMbW7fUw4azL61SUaFn9rFX8bJZTClhGWfTuxlIU92b
	WJXJKesCd94h5soZJZTCXKyYSxfjbj2JtB+jSvD5T6Ai63yoZs7xvejzrynCwASRAWh5gE6+llt
	brGSZIcjPPC/DxE2UiSef0QylinXov+I6aprLpduuhclPGX3WcfBOHjMHojEqtlLxF9vyUeojCH
	VLW2B7p/OZvP0p/6kWgEN53JICYcoVNyBMKv1YVD7F7wTseSvGJJMF1dErCBMUOApVr4XSCM708
	pe/dgKZBgXflLdVUlsH+67s8bfJ9rkpzVinahR9pNp3HNWaU8nkU2ySoLpZoEp/4cxyC0MM0rHZ
	GdKlxCNKHfFKMBAC+pCm8Tn56YS4nEfaYoqbdmhxcZqsBRnqX/xoJcckOgbUnvyY4eAKD5LxrLJ
	n4d01XcaYOsQs6tVU/xzjM4DekNfmSt4SfOR2+DmMo5h+6fB0UFjsPztVgQ/nTlQgA==
X-Received: by 2002:a05:6000:2389:b0:4e8:34e2:b2d7 with SMTP id ffacd0b85a97d-4ea5bb7e2e6mr3864895f8f.20.1797413885216;
        Wed, 16 Dec 2026 01:38:05 -0800 (PST)
Received: from serhat-ubuntu.home ([151.250.47.192])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm4894554f8f.39.2026.12.16.01.38.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:38:04 -0800 (PST)
From: Serhat Kumral <serhatkumral1@gmail.com>
To: selvin.xavier@broadcom.com
Cc: jgg@ziepe.ca,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Serhat Kumral <serhatkumral1@gmail.com>
Subject: [PATCH rdma-next] RDMA/ocrdma: Destroy the EQ when request_irq() fails
Date: Wed, 16 Dec 2026 12:37:39 +0300
Message-ID: <20261216093740.33240-1-serhatkumral1@gmail.com>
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

In ocrdma_create_eqs(), if request_irq() fails for the i-th EQ, the
function jumps to done without incrementing dev->eq_cnt. Because
ocrdma_destroy_eqs() only cleans up EQs in the range 0 .. dev->eq_cnt - 1
before freeing dev->eq_tbl, the i-th EQ's DMA memory and hardware EQ
can be leaked.

Disarm the EQ doorbell and call _ocrdma_destroy_eq() for the i-th EQ on
the request_irq() error path before jumping to done, avoiding
free_irq() on an unrequested IRQ.

A custom Smatch checker reported this issue
by tracking create/destroy pairs on error paths.

Fixes: c88bd03ffccd ("RDMA/ocrdma: Fix to work with even a single MSI-X vector")
Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>
---
The checker code includes AI assistance.

 drivers/infiniband/hw/ocrdma/ocrdma_hw.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c b/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
index 35049d3497b1..7306a105fbf4 100644
--- a/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
+++ b/drivers/infiniband/hw/ocrdma/ocrdma_hw.c
@@ -3101,8 +3101,11 @@ static int ocrdma_create_eqs(struct ocrdma_dev *dev)
 		status = request_irq(irq, ocrdma_irq_handler, flags,
 				     dev->eq_tbl[i].irq_name,
 				     &dev->eq_tbl[i]);
-		if (status)
+		if (status) {
+			ocrdma_ring_eq_db(dev, dev->eq_tbl[i].q.id, false, false, 0);
+			_ocrdma_destroy_eq(dev, &dev->eq_tbl[i]);
 			goto done;
+		}
 		dev->eq_cnt += 1;
 	}
 	/* one eq is sufficient for data path to work */
-- 
2.53.0

