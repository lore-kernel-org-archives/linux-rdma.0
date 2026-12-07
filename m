Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681586;
	b=eBNHzZsQyKV3hmX+Ib/CQ2Oi1Md/bTDQJQAvYDiAbTh/s7VyJ510d3JeIErXqd0y151A
	 aduZE9lRoMkUW8N+OUz5Lu1K69O6JNSZvFsqNdUOp58uEJCSEd6uAHGMcZ2JHFIqrYLns
	 z1P6ZizAJcWjK/cICJs7iE0NQr4f3K9n2AwXXZqfqe8MOY/4eAiRIkHyfgxmLgIfmq32R
	 vQPu22tvamJWossFtx7rmYRzOkjJuwThtw7bWrKgbLzz/BxcTbiLc/Jt6xHym2FLSyRms
	 rRQzHt6ABrQG1z7Y6GUf4aP9bwmTuZiz36Ig295Hqj4x1U8M2dUgPBmzqIKMfO9XVnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=t8wXqYYCDcHVTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=;
	b=SbPPhgTruFd3tpuJ0PsDI4wY195JiLXOmOt5S0nesQ/ocBxe+EW37BvRpnuzbhk8pS64
	 ROAQpqTUUv5WjISx+70iY8e5JGFqHwzfRf2L3F2gEQEGO7UoIn83hQ8syLUncwK8FW59b
	 dmj2vuBHT4EFXKXGVI0fezALoh2IZSwZGNAE5H/FKcD2Z9zb2zSHR88jlUSiEmi8O6f3L
	 OM+2qP52usRuc/Nicg05MW6sT0euRK63JSz8FsTQsNoS+GnqrMQRq8n4o9zD9pSbPhIDe
	 pCdt/mCGUJGi+gNExOe+GSeNeiaaisourQT+m6nuVDeRvxERryMwDALFSJ1LgIkC5Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GH47OoMo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C577606A32D
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 22:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C577606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=GH47OoMo
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JWE1q1637318
	for <linux-rdma@vger.kernel.org>; Mon, 7 Dec 2026 14:13:05 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=t8wXqYYCDcH
	VTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=; b=GH47OoMoth+o9imKuBvRvo8LiDo
	+s5iby9ddhilKzYbVLtBcpkrWmxSUgBUBnUJM5E5fRrR2mqkznxur0DyhrwixkEf
	crwcD8a+cvpXHkWgMsfxcAvBzbLHRcUyLdCVks7v7ygiWuOOa7rTt2aPxlhVn3JO
	QtdU1iTD4peBRwSaY5ZNijW8hlAe/yHnP619ggufAMltT2aM6Hn+McVqRchjsig+
	glGq7eIbai8lLt8rl2PP4dUS5zDTnyZeSyBJ7BkxSfuAYHcaxpZnQHAg4kcoAfjZ
	3lZXC+sco7mByzHkK5loRfDCVbLtq9D73CPLO7SdxLeeQ+uq2B31CZ2/F3Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jch61vg3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 14:13:05 -0800 (PST)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e1b177df04so1087775b3a.0
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 14:13:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796681585; cv=none;
        d=google.com; s=arc-20260327;
        b=k0eCAq86Fqp6+HFSvEqUVweW2poZfgECkO54O53nQBmFl0AaaQkNuaf6JLCEwfgttv
         iqECYoi81j3I8NUZJpK6mlP3AVE+NpE1Z80EdbNiBX+hX6inH1obJEWWd9H5LrVOWMc4
         DwGLLZcM7uUUV4axfuEL+9Y6Okqgj6/cM0CsqDtzdgx+PlxnxW5d+4Kh5FGKcAPHA5yz
         PetYXHcoKr9BO2G+WPy439mTgT6W+zb+06FGaIuiye8m7wg0VseBsrqVQi7XNmpZOjZE
         a5yKpY6CHrjdXFFGkUHt1h6heh8fch9jVF8OLiNAne0Q3mr7DK3LJ60pvg5HhJbotSaA
         gERg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=t8wXqYYCDcHVTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=;
        fh=hVpOB/H+Wo6OlonK1GGSrvbmkRe5Zng6w+TlY8mnbsQ=;
        b=XzYpIW47NjcKk56VhZoMBcQHqi69pPJuRff79/b7L8wQ1NA7J9bIY2+GGLoeTphCTk
         YFODCkQJhaxwShnSF3QmJ3gCGkL/yn9ZvAOFu9r3xgZzGhdri1eM3nAUiiczIftGWmos
         F55qRqUKQywWPzLNDhr0TcIyr7cvdxKUDpYm8xSTbeUgf7SbiW7lXL4e6YpTpQ2EWKij
         5esMYNpTCcN4DChDfG7oQRvNiQtW8uqGrRpaSIDMb0hBTJ6of5m+7YhYGJ104QrMcFD4
         1V0M0ZClXqi6WttcpxuDVeOvPd1JISwhuSNTxsDR2gJOqOHN6LP3MLyCZeiNDsyxAkEB
         Ccpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681585; x=1797286385;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t8wXqYYCDcHVTgXXS8Plac7x2NI4aMysNKLzrqLeI9I=;
        b=SZ4I0KrZjilWj/eCY7XdHh0wONpbnL9dA5sOyaLLve1YrmFQ3w+LTu/aZLb6Qoz1G5
         92ow+hd400qltXFRhyP6DNzqe9qgPN6MUSwskZItSNgTCicICQZjdBI8x954mYwlw7ng
         tSu8ZMS4h+xyGG2d8Y8c8qLVLgrAHcGgd95QrdEREzRdEShMoHipOdhnwFFwquSXiTVX
         SvusL1cnv/t0YaPm+Xb8wO9D0XtldXZKzBIbi1S8aIcSkz6I7cTJa0T3JhlFc9SOcb5j
         q/tGxzdG9g6/IUPp9wRomXDsr4bnHQ2adF+tXMOtEgwurSLCcLxeNheskVaj39Lr8McN
         DMvg==
X-Gm-Message-State: APuU4Z+BFBHvZkT1DumhUPSRTkmsQaulICCkgEQM0AW4ODlvR7T0W9gs
	bpaKak5Xm/iYMfIf96f9cNUOsp3o8dvxMYVVlN/LMx+3BIoJkBw2J/ldLireuDexRAI4s362Upo
	P1iGHEnnICt6QnFNemWIdN8K6ezxNXtaGW7dn4AO40oReEvBz2Xm+p0cB27XiV6aCHjVI4SBhOf
	vu8YklhEzdZKCDk/HN9YuYRHfpJxlXPltNdS/bBLldrcja
X-Gm-Gg: AZFdTZcoq0wtxIgx16zuf3YTDdCtntoYBP5vakZoqFRXncQygWEKd7IXy6E9BnjFyk0
	huogvQAc8zder1vnXe9olNiv83dBD3Uu2mDOKFBOG8M0m6tFtzwZqgDbYRg1CMIdhQLWSpM5b3L
	e2enAuEfLq6L5P9Zz3ItIkIbSdzpc6bJFEcVbOW+07vvCGn5ClMzfRKU9TlgRF+luLHpSPchgqH
	MU0OOYFxSLCEvwEeWS4wyQ61v9Mha5yY6sjSSnEduxAzt3b+kI=
X-Received: by 2002:a05:6a00:448a:b0:874:705d:f659 with SMTP id d2e1a72fcca58-8de2dd004e9mr10755776b3a.39.1796681584932;
        Mon, 07 Dec 2026 14:13:04 -0800 (PST)
X-Received: by 2002:a05:6a00:448a:b0:874:705d:f659 with SMTP id
 d2e1a72fcca58-8de2dd004e9mr10755753b3a.39.1796681584453; Mon, 07 Dec 2026
 14:13:04 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-6-toddfreed@meta.com>
 <sashiko-outbox-234240@kernel.org>
In-Reply-To: <sashiko-outbox-234240@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:12:52 -0800
X-Gm-Features: Aa3M54ry1x8atUJQlTXfNppHfh1QbIVh2pnKqaHczfdFn2hN8KIK7DzFuSBjK9w
Message-ID: <CADh2yMwB8XMWA9eEPHC5azH715uYVrs755ZrM5t4=44r8sehNw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 05/12] net: add METADATA_PSP dst to carry a
 psp association on an skb
To: sashiko-reviews@lists.linux.dev
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfX2mfgXnopoDlN
 Uj5hNgPpdlndlkpC1jgA/mBPai238MBdavBec+YceAnuW2zkuwCZVyrzndV1kukaPdJuIuiQhRw
 DQKy2j4aF4WzsuTjEa1z2GteBWG8tTy0nZ4UKHB/TJMe7AfopJ1CqI1REa5sNGeUgzE9+8wR0sh
 Gq3JcnPl2NjtCeojdeJKDOyBXg3cQzxjMWJU7161HlBhKrekeFE+9aActv10lqSxuYnfxQmEf8y
 lMp0XOTpESAaEh0pG7RwLTYhbojF++Z+puBwsI8vOLjOEQRQgTF1Qay1VZUjmq7ZQzsX3dLBmTA
 dEPH48YDZsnkfZvO29Vz1w2jprBdRYFg5KzzhFdEwF+t43TXHpCQWDkPqoiRlZNvi9IovnBiR0J
 XXTLrZSu0SuMU5zp9qqv+cp0JXSgjdR2ljaGQRoNy1dWvFWjLSzA2sksQ4lxlzZW/haaeO6Kew1
 ARJ6MUcroHShkFA99Lw==
X-Proofpoint-ORIG-GUID: _Kcln_EHtTOanAmlybmzhSkSEgpYauce
X-Authority-Analysis: v=2.4 cv=aoQnmiZV c=1 sm=1 tr=0 ts=6b172f71 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=vqANru5fHli3wIeMlGMA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfXwM8aEAIVzH2a
 HnnYuJozXYitFO3SH/wPYAsO2ciwq3oeffpQKyrvOS46NWKFjlWHQkgLrtk85tbrrTdRHGVAbyx
 0kkua02q2WJqIOhI66pYSd60VhBEx8g=
X-Proofpoint-GUID: _Kcln_EHtTOanAmlybmzhSkSEgpYauce
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> [Severity: Medium]
> Can a packet carrying a METADATA_PSP dst bypass sk_validate_xmit_skb() if
> it is requeued onto q->gso_skb after initial validation?
>
> If psp_dev_unregister() runs while the skb is parked in q->gso_skb (or
> skb->sk gains its own encryption offload), the subsequent
> sch_direct_xmit() call skips validate_xmit_skb_list() and hands the skb
> directly to ndo_start_xmit(), where the driver (such as
> mlx5e_psp_set_state()) retrieves pas via psp_skb_get_assoc_rcu() and reads
> a destroyed hardware encryption key ID from pas->drv_data.

I agree that this looks possible. It isn't specific to socket-less PSP though.
The packets of PSP and kTLS sockets take this path, too. This series doesn't
try to address it.

Also, I was unable to reproduce this on mlx5 (what I am testing with), and I
think it's impossible there. mlx5 unregisters the PSP device in
mlx5e_nic_disable(), after mlx5e_close_locked() has stopped TX queues, and
dev_deactivate(true) resets the qdisc and purges q->gso_skb.

I have not tried to repro with other drivers.

-Todd
