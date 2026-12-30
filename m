Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798612339;
	b=5SnVLP97IZv1ll6cDdqgt+TIYdhDFDpX6gMJNpvoL8m8/KmoL+EUBjmjIeS/AV0Gftfd
	 DSoydeOcGbSJxkEvzQu7LvGmYAvZyX6JbssSAUimG5MPBAhKgwF48fqie0V5MbR+5Q8+r
	 uFC+gpH+qQNQVulm4lJqOsHvTQwX/zJjioMkVVYFLkb5vSOniTBcM+aR1K04//PuS4+Wc
	 wvDMSZRJw76OPZ4M2o976HTZ5nj5W90ofVNVhDWuK3AFDR3Vd4LMClg6fAMFLOBFnFlA9
	 WY94RU8erxFqW39lQQjbgQNxI+iH+czq0SXTvZ33qVhv1qO1IbCgkAsM2UZwZPHnVjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=GeBGwvgRldgbL79xTJK4e2INSrzFsotuPcRVHMNRMqw=;
	b=Z2E5VsvNfvOwc8SzDJLaZ/Z4em4Xo5woBagjcOq9mTwjpq9gZd01B4vcgWKIUBLJEtef
	 K0uj1KpeHplfjFwyaU6LuGoDOcCOjnBOXQLjScNr4149Pph55RADRxg5Afau8c1+wDbXj
	 OoKkmhSQSx2uf9nR2PyHJrJn6+fwyCTmSisaKlqt5ZcPHsgZshsDqw7groJIJZxdg45vK
	 b3QXwCRV6N5sD57pUF9mz1N48lpA9zOmNIYnk/LOspgV3QFpK6c+84lO1MgIqYJYyIUN5
	 BWdBWC1JEfuLOON12Qf5VYGYVdNNuSyucNBb6krphEvDLM8wexhmhE9fmB+Qx4W5dyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKF6RgHv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B35606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 06:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B35606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKF6RgHv
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so10589515eec.1
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 22:32:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798612338; cv=none;
        d=google.com; s=arc-20260327;
        b=XPWut4rpLOWIVjs4oWnLPAyJI7hg/mg/dgHiaBTusvk8Ph+eF3QHxpxV+soji/pYIj
         kQ8+NLVtwCRJM2EiFEZ26tjdl46qI1tWAKVCOCIv1u/VjdieA/JNgpachjEiYvnryvRN
         VEQfwGKEux/0wHK2DxpEydOvfg5ej8+tYNM8cV9+/i+nhGHzBnG/xwl+GLbGtXhcOV74
         oDdpWfZmncNu5jKUNzXLCkYRhD3Zv4k516mFh80rju12KQ2AZVKMRhkR1h39atqCNuvs
         VPnIvZ6ETLoqIrGVMQxaBBt4FO/fRXsiXQq+4gBZLBPXJhT/HiqTQ24uTBqUZwPLkJs4
         6ocg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=GeBGwvgRldgbL79xTJK4e2INSrzFsotuPcRVHMNRMqw=;
        fh=4rpx0+McjirK33jNDDov4BAb7xXN2n1URMn6rAhqomM=;
        b=r3uBd+CB0n+WlPtMwGTMKyK8M8LNeIzMKwS8Ci3dqDqNE7LyFzGsO/ZaXdTy1/99To
         t4eUaZoNrmltcEFvzadquDmxi82e+ejn4OBB0C1ovBJ6fX4ynzjHSEpud7ylKxbn1WV6
         9fnToR5VkJqxyrKgT3Xu3LVHIq2ZP83tVkcGeQLSYGCHTl/wp3o8rcwceMjOI4vSb0Co
         XH54lmC6xC2QkmEZ6gscgTqOaWfMyiYdolG2VFOCHequonJSmGsn2V/j8ZjOIbJixssZ
         UeQdPByWd83bCNv8t6zo24vlyNAKNOgmjDUFOJl3yLbT2ruAz6AUN8yk76WCYS5hZ945
         v2uQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798612338; x=1799217138; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GeBGwvgRldgbL79xTJK4e2INSrzFsotuPcRVHMNRMqw=;
        b=LKF6RgHvEmowT3yObcM4HiA14L+nQY773j/EkrU89iavBohcTu1vIrxVJb8nT6QahA
         PieVNLz9TfoBRKubmiV2QaemxyjOtKR+bowjlfpO0q4UMP3EypPRbwDJDBRWQOHmvhui
         BV8frrvuyruc0G6/scSp0C28SnU3Yj8EBBeQmyj3XbQgFlOAmdk6Xaub7KgwG6+iQrVX
         YYLdjRvYkOsol0I3WmKF1LV4NjPcl0mboT6mnOjcOA+OeDzF4JJHNFvNZnupEf3akvKL
         MUgIrA8b5CkP1/I48M4L4Rjinxs5dbDsFdplnTFnxXGvKPWzzxMiOvjFLSy0Ybmbvmk8
         PdxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612338; x=1799217138;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GeBGwvgRldgbL79xTJK4e2INSrzFsotuPcRVHMNRMqw=;
        b=L2WIFNeaSrocTn2ZdTUepgt9rpBLP4WPYFi8zgi7y50jk3OIMERRS58mq4SQa5NbQ6
         S15ldAoboHDFDUZRO/qLMsx59RVlsG63hJq2CXGeqP8of5o4aMlaTcmkZYwo2w389AxH
         DoPru8FiX1FCUq8ZjRLbkioSU1CGMiT2eMxw2fAyDI2oFiP7OSiirmOXhops5brrmYZe
         YKBPuhvj3ADDVRrpiQUUTZzL5vbUmilzo+/m1glYW64tGCjpQar/i1aecaQz/AIdMe3R
         mX2r0Cyip9iuLoSGrwPduEdLsj2lKJ6drLPRJfEDhwLiNRqbKYgti+gwLsTpg7uSwNxE
         dwnA==
X-Gm-Message-State: AB4q+uGztCIGj+HNMlKzLFW0q6mPs4HeoQhJ081LMGjaZO08TYHT0KjA
	svp5moUl7h7Zd6EtMw0nztrjB2JmRFLtuy+XQhs1RXKWAcaWhGtGAfjULE0fRkQ20snaa63HT7z
	3PwRNd0NokLpUSosgwMK6SVWM90UIcsbfldCTn2KGDQ==
X-Gm-Gg: AZFdTZd+vQVVf0ToNql3wJv3FQebc/kLyKwrPzt+AmbeDnTD4sMUiPxRpgKSDejSLLW
	GYGV6tMmAAcWfdYxighG9dSv2qISFFhg95chHEvpMcYmfDV9VxdyaKt6zQuN2Umkv84591WWkEa
	sfcfEexkJYcjBJQFQeDLMqZiAyOsvw38n4incMAS6cYNIWfCUMOyGUfVCzWjgIlvPCa/QeiGthc
	igjWwpmYd1k38yoYON+v+X67vs9a6Ak7l7LAbewCqgH9Hw4DcEyQYk4jOa+YrsFnXwWwHV2v0KF
	egoQFNqel51B0yHJqJ/HRtMiYTGq/eObN88t5PCMPqCvbViLmb63C+OY9uMH+hyRTXANyNu3lZ0
	fvI2mXJS9OAt+0cbvic9kFUJ2f8AT7SP052szuIlFKrmutYMSaDmfr1ROjg==
X-Received: by 2002:a05:7300:2149:b0:386:b070:6f1c with SMTP id
 5a478bee46e88-38b278e4026mr41098442eec.21.1798612337625; Tue, 29 Dec 2026
 22:32:17 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?6K+46JGb6I6r6b6Z?= <942vip@gmail.com>
Date: Wed, 30 Dec 2026 14:32:03 +0800
X-Gm-Features: Aa3M54p1SeXoyA_0eyD-s7Vm8NEmfxvNaGtWF8RrKFb0htzJVNyIttFeTlWYJn8
Message-ID: <CAJ-hSb+mC4LOtAiHhoNWdmbsacB-mvj_0s=UPLawXVgERRVKsg@mail.gmail.com>
Subject: [PATCH] RDMA/mlx4: Fix bonded RC QP port selection
To: "yishaih@nvidia.com" <yishaih@nvidia.com>
Cc: linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From f83d6689f5e048a458f02c7f557d910056096483 Mon Sep 17 00:00:00 2001
From: Fu Haichuan <942vip@gmail.com>
Date: Wed, 30 Dec 2026 14:22:51 +0800
Subject: [PATCH] RDMA/mlx4: Fix bonded RC QP port selection

Bonded QPs get a physical port in round-robin during RESET->INIT. The
address-vector setup then forces port_num to logical port 1 and passes it
to mlx4_set_path(), so the round-robin result is lost and all RC traffic
uses port 1.

The same logical port is passed to rdma_cap_eth_ah(). A bonded device
reports only one port, so the check fails for a QP assigned to port 2.
The source MAC is not read, and the RC responder does not send packets
back on that port. UD was not affected because its path replaces the
source MAC later.

Use the logical port only for the GID/L2 capability check, and pass the
selected physical port to mlx4_set_path().

Fixes: dbf727de7440 ("IB/core: Use GID table in AH creation and dmac
resolution")
Cc: stable@vger.kernel.org
Signed-off-by: Fu Haichuan <942vip@gmail.com>
---
 drivers/infiniband/hw/mlx4/qp.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/hw/mlx4/qp.c b/drivers/infiniband/hw/mlx4/qp.c
index ebc0985..f96c9c2 100644
--- a/drivers/infiniband/hw/mlx4/qp.c
+++ b/drivers/infiniband/hw/mlx4/qp.c
@@ -2271,12 +2271,13 @@ static int __mlx4_ib_modify_qp(void *src, enum
mlx4_ib_source_type src_type,
  }

  if (attr_mask & IB_QP_AV) {
- u8 port_num = mlx4_is_bonded(dev->dev) ? 1 :
- attr_mask & IB_QP_PORT ? attr->port_num : qp->port;
+ /* Keep the physical port selected for a bonded QP in RESET->INIT. */
+ u8 port_num = attr_mask & IB_QP_PORT ? attr->port_num : qp->port;
+ u8 ah_port = mlx4_is_bonded(dev->dev) ? 1 : port_num;
  u16 vlan = 0xffff;
  u8 smac[ETH_ALEN];
  int is_eth =
- rdma_cap_eth_ah(&dev->ib_dev, port_num) &&
+ rdma_cap_eth_ah(&dev->ib_dev, ah_port) &&
  rdma_ah_get_ah_flags(&attr->ah_attr) & IB_AH_GRH;

  if (is_eth) {
-- 
2.35.1.windows.2
