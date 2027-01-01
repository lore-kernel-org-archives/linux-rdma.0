Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762544;
	b=SKXGOVMB2PSV0c2wPiscvyWDgp4Q+QH6K7cIhnob2MdsJDjnxOBNn37rPo2MEe/+E80k
	 32WdP8X3Z0Xi7vBdPRLLH8fGKF7nCDqxc5dPzXcNezmKTNr+UDoZGFtESej94jU0Ko0fX
	 vMn+UTe8IadDiwEnTuKqE/chqn/KvDd07GTFGZaNtREfCE5kWWu258dtCW2Gr7UCUQHLH
	 NrBh3fVKZIWVSVZt0LbXGWMwKa4gm1DGipuhkb/98apXxix77oNSoIzwN1d/tuVZZcLpl
	 NXeWOqmnNITvPAQpVyBqcSW38Wwc9MP1CoL+d43Ycf/Gnytfk1IDrbs6U/kaLWyULTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YnVyeHrc0vH50Uh9PMvs4HMMHumCfeCDXYpeYiCgsgI=;
	b=UttxOyeX+cynY4WeqePSy3DLaHt23tt1t/aSgcADQqE2oshhYyXF2O9Xv+aEKlm5q+Pd
	 EqF5ANfoztxtKkZ5A5EzhZ1m2OfEdaVvXE6B0b0O52kjhzPfFgAitU5gNeo5jLL1QZCAv
	 3Q6cY2mRRIpEPaAxI9PJBLGSODhOsiXn5XSicL1IvDnaBK5J1LPeTB7BHczHGKP9Cgnl7
	 kvNa4B72TpA1WYNU1vy91QyiBP9jNNCVW7PO5tchojabUjIs2+v9HTw8wLoHKxb7heUkj
	 LACKj0z5ReLrHcK++otS0pYYW8QI6s1nwBKjba1naB/UnlBz68qVUhGxWLlVgYXsNPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKHKgQgn;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D8B606A684
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 00:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D8B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKHKgQgn
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so54486355e9.3
        for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 16:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762542; x=1799367342; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YnVyeHrc0vH50Uh9PMvs4HMMHumCfeCDXYpeYiCgsgI=;
        b=kKHKgQgnCDw5kL28/7r5NBnQm4o3A/jJFGyWVOREu7SGkmIj33F0lqKEGu0dFvPCTg
         Q0+QvjIlv2fzurR8WvnulNONd/wtfsq4Y9w6zNEqqYEcZrykYcEFIQ3DoLeMjzN3pVWP
         KlBe8FZKzjdfnrEAris6/g9h6g6z7WkUnxl3DjvUU2rbN4WcacILkA1aUNLV3njmRoCW
         fu5JH4DPfJGjlkZIlccCydIyn4/B8UqawApWfa2MVChLhVe+i8WNqgA8lRxRQogDKstX
         xQckMvb+08OgoWbYe5QGitxVlu8zEVi9ntxatfgl2sKKTSqUdvy1DxQqTb1bCuK9dcb4
         IRYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762542; x=1799367342;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YnVyeHrc0vH50Uh9PMvs4HMMHumCfeCDXYpeYiCgsgI=;
        b=byHdc+J7eLaDYC4H+/Knz5Wdd9ug90XmWJ9vEAh2olPkl21jY+btm3ycEwLNCiIUuL
         atIu0AKCoYB5H7GHnV1XcUA0YHN0MK4ZPxXLPiE7JV9pij6Y7rtXu+/Z2lwZ8BlBkZgH
         wMon8JHjdev7kJZTd3CpGzbCU8Hd6jp9HbcJtarbxFuHaB0GjZ9KmWRAdMNjJKrp0ikX
         kETHvyMIcXu0P6WlT3uGeamB0ntbcjut6kzQb07ZY75qrtesS0GrW8DslX6kX6AQtPmI
         yDutdG3gL8oFHipMwjBU73W/N9zzStAlc+ehZyQ1/oS2unEj6AHcDnAp2adDPfdvt1D8
         LzPA==
X-Forwarded-Encrypted: i=1; AL+hErEGGndH8YXhBSuPl2qFufN1SC8eqDY2Gx6qrHDkM8ynXvEy9DBbALqjIphrMsQSfWc81s0XMLDNwcVa@vger.kernel.org
X-Gm-Message-State: AB4q+uHN9SXXTjvm2jHSDOaCN1LJ9RS8Sfpm8JpJkvRzd2aBSsLivL21
	Th1BSJdIkp5cOeQyXEwli+bidzp3VoESb+9c+0iqFbK6jOTfCGAVBjM0
X-Gm-Gg: AZFdTZdWUBK16CKfWSlOBDzjpnRYVaG0oyMFbojZQnHuoXv3ZTqtE9QmGwOYYVSzm3s
	02tHL3Cfxscw0CliAr1F04kXramwqdFdURDXMH46KN7gs1PDFFnTchR1S3zqYH9FwEbTTAVBVjm
	uAh5IGTfTG9NU3+8FwMG2XLxGpe4A3VYfXfk10wslcaN+eCx1Bhoh3zHS9p8yIk1oj21GFTLwCz
	tvTaugStqcBkADokrlZ5+hLRTI6Er6ovtSiVnt8T/Is8lqkcV/5YIhvXg7SKblE8zIXkFvmOZ/d
	efEQYfPrt6eysMklSsAIYbqpOUsXPNl5V5PPhR8pKjOUWr3u4HJCx1MjARO8nh4rV5fqJ759HA1
	foUhPT1LoslU4NJYMs4Dmh4UrA+oW4WdoW7poZZZSj+3BpWxUcGgWASro9nyHKEnpTvNvCZHDD3
	wv9CztK92vvlDHzBz2jIXyw9B50Qc6WsdxVwSl7x1W97PY/cE0vxDquqo3BS+R/tgdbybuvRYmU
	Qi67I+ioIO2R+O4CBfR3OBbpghKUNOJAQKFf7614PqGrirWnAPatmJfhsmcH1gcpyTF5DrPYjJY
	UE1im3TLdWFYfvMwDIeH8TvsERVvfCgHX0hX9TTQNT7DFPZAXs7fK/T8rw==
X-Received: by 2002:a05:600c:3e0b:b0:4bd:b730:83b7 with SMTP id 5b1f17b1804b1-4bdcf891a75mr492266135e9.5.1798762542116;
        Thu, 31 Dec 2026 16:15:42 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm151289835e9.13.2026.12.31.16.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:15:41 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:15:35 +0300
Subject: [PATCH] RDMA/irdma: pin legacy queue memory writable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-irdma-cq-ring-writable-v1-1-5d5863600419@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTsJLQrqVQiL/gwwRitMUUkId
 6fC8lu8t0AkYYpwzxYQ+nLkd0hQpwxcb0JHyD4ZdK5LpYscWfzLoBtROHT4E56MfRIaq67+cjt
 X5DSkeBBqed7HdXM4fuyD3PS/wbpu1zyacXoAAAA=
X-Change-ID: 20261230-irdma-cq-ring-writable-ab18d5947ec2
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, 
 Jacob Moroni <jmoroni@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Leon Romanovsky <leon@kernel.org>
Cc: Yishai Hadas <yishaih@nvidia.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762540; l=2812;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=vxCz01NxlE8SHK4QNGskQuLhH9g0blP8mzXhRK2IrYI=;
 b=aqcwm6ycBNla8hN4gRizieqoEI3+SBXfmHiowKMp+HmA96enYpnCacWVeIatSqXpkctIXU/79
 m/ib2CfQ+nVD1sXkqv8Mjd3QfjnEFxzghIkUDVmtdqaZ//vwsDx7mHe
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The legacy QP, SRQ and CQ paths register their rings through
ibv_reg_mr() with a driver specific reg_type, and irdma_reg_user_mr()
passes the user's MR access flags straight to ib_umem_get_va(). With
access=0 a CQ ring is pinned without FOLL_WRITE and mapped
DMA_TO_DEVICE, but the device writes CQEs into it.

Without FOLL_WRITE, pin_user_pages_fast() can return a page the process
may only read, such as a page cache page of a read-only file mapping.
Without an IOMMU, or with one in passthrough mode, the device then
writes CQEs into that page. With a write-enforcing IOMMU the CQ faults
instead. The pages are also not marked dirty on unpin.

Force IB_ACCESS_LOCAL_WRITE for all queue registrations, as was done
for erdma and hns in commit ba3472ed6718 ("RDMA/erdma: Pin CQ buffer
writable to match device DMA write access") and commit ce29f6e74184
("RDMA/hns: Pin CQ buffer writable to match device DMA write access").
Queue memory gets no stag, so the access flags are not used otherwise.
The UMEM attribute paths for QP, SRQ and CQ already pass
IB_ACCESS_LOCAL_WRITE, and rdma-core does so for the legacy path.

Fixes: b48c24c2d710 ("RDMA/irdma: Implement device supported verb APIs")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
This is the irdma counterpart of the erdma/hns fixes from the DMA
direction series. rdma-core registers the ring with LOCAL_WRITE, so
normal users see no change; a process that calls the legacy reg_mr
command directly with access=0 can hit it on the CQ ring. Based on current mainline
(f69035c81d). No reproducer was run and I have no irdma hardware.
Build-tested with LLVM=1 W=1 and INFINIBAND_IRDMA=m.
---
 drivers/infiniband/hw/irdma/verbs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/irdma/verbs.c
index 8e19f4fffc..3d540113cb 100644
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@ -4070,6 +4070,14 @@ static struct ib_mr *irdma_reg_user_mr(struct ib_pd *pd, u64 start, u64 len,
 	if (len > iwdev->rf->sc_dev.hw_attrs.max_mr_size)
 		return ERR_PTR(-EINVAL);
 
+	/*
+	 * Queue memory gets no stag, so the user's MR access flags don't
+	 * apply to it. The device writes CQEs into the CQ ring; pin all
+	 * queue memory writable, as the UMEM attribute paths do.
+	 */
+	if (req.reg_type != IRDMA_MEMREG_TYPE_MEM)
+		access |= IB_ACCESS_LOCAL_WRITE;
+
 	region = ib_umem_get_va(pd->device, start, len, access);
 
 	if (IS_ERR(region)) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-irdma-cq-ring-writable-ab18d5947ec2

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

