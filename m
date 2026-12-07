Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680938;
	b=ljNY75OMmpXQ1+A2ybX05sHW7+bT+83CejjJK9v9lk4NwUM8aOAMzqdmgH2hsDGvWl//
	 EJsVXm+G3/sBnvPOJACydxtKA5AmO7AcEqQompODHaBrVPoIx22w0mE9WtBDwf46thf0e
	 PhqR2sb3GozW4CFj2IQ81bloSCTFqHOLM8cwpg/hJ4UPBlZ6TLHU+AGvPGWtDgKe05vZp
	 qyR0nbMAMvVDEESI2jAW6rkJlgBxVNpseKDM/CeKzvZdezDVsp+7hGUKno+G919Hmyodx
	 1ta3b0nDiFBI6xpVq0u5zVQeSNNyqMaahnTb6sLGmz1nFDK4czfkXfNNmktfyGfBPKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
	b=btSKV3+FfxKQ90FEgt07wJKAbg69FGPJ3WBGK3hO5r0G2UGWX89sG29VzCuTnqAAK+5T
	 KvA+Anr/SKHbifmik0+2iUZ7DuzrfevvTZrUicOcBn/Z0QGkhftYxjXufYn5peGGvnqMZ
	 ZMq+hnkfznloWLASndFnb8dEiKeRsPzWtHpcEcDP6Pvy5K8TzMvxpbOUcWn3PPHlMev6T
	 3rSe1nRd5upW2ruXz/fvwNMZcHrX3OKGj9eNQFQGRiZiHMgVPvCpqLyoGiYZ9NtmX9mYb
	 Z5x+FroqyPE+az2m/CZ91zOxQPFX4v0/BjpZeS9nh6fX33IW07vJ9xEfc8O33nAnraQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402ED606A336
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 22:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 402ED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=EMd+lKvR
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVsSb892866
	for <linux-rdma@vger.kernel.org>; Mon, 7 Dec 2026 14:02:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ZT4EQiIdGiM
	Wn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=; b=EMd+lKvRZVm17UFfQvxRg1/W9kn
	/joItHbLq7r1YN9SoIRN0GMjs5arbetIHPf1TC1TYkG/IcjY/VJJp5ggLzArSLpq
	sYOIXQ1wlipB9zU3udd6sOieFVQDl1nMcNOaleaLM9/4ylmd6SBg2ogum85M2maC
	Wz/CmhuTkyvuQwWE/527UyJCWlPmlUMfEzsghOt87eAnMj+2BWjoe3FcayAKxyzn
	ilVkW6yQi+aHhMlzBrQfiAwF/1Q3eynt49VxzcWKNY+SkW47tbfkOWiqxLDE+Z5d
	UNfDmiAVrW7hR7lYDdZmmZCw9jFCWf7ij/As00oUUgLU3GsHEK3ByDD3+uA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jd54hhg55-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 14:02:17 -0800 (PST)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so3507891a91.0
        for <linux-rdma@vger.kernel.org>; Mon, 07 Dec 2026 14:02:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796680936; cv=none;
        d=google.com; s=arc-20260327;
        b=nar3ePDv8FUFuIxwTl/tSEmIrgO6dqu/NC6cha2SuJTp0tGHbGAbjnaGNrooIut4M9
         EDPmSKc2cO4ir7YR9g6Hj4fPhbrauLnFaJvvOPy33Y5iA5BDv6N1TTT7ArQ28uGD+R83
         QXSb6uuPIgCOhvL8GYxPMhRxT3SkZ50lZ7Jc2ZjY00yKkeCzGGzrnF2yKqFFsRMBknaN
         rqam+yhwJq7yMC80VhJMYHtLjQqvNcwsOsSbh76zK1EO6kg7vyaGerpIyWDOP1ZXFUin
         qAXl0OamiROdacHVxyUs0A0AdkhlLmIDuxn0ODJO7D/WRTWjPsYS8FUGwGqweB0EK57N
         Czcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        fh=D0adCxzpNlKRuKjmnYGkjNPEv3xMy9+3CiQhP6Rj1UI=;
        b=Q75Knris7jdcvkV3PrOkCMfyinwG8Q93w/Dvpr9DE3FQ2QLoa5mfnsaP+nFnVU7ila
         RRpuY4x0CtRxx71EOV/sl5fbUk41g66cEu/kvErk2b6DkCzluXy5QDbG2v8RVW0gplEn
         etIvtNISfNQsjsTj8LikdMuUzv/5tlZ2oTxPeTd2qXQmNQlQSc6aqFW8NEgyrIEwdPff
         hmh6d2xVq6iGjZQK3Xz1kE1Hm870WQZg4Bm8OTfNgI7HvqkhZTotmpC4XeTKKoUVUGA/
         Tfnx5BPlcCCVmAiMEjrw5t6RsbVzTFSP9xJ+TeRnD95b8j6unNig57lgJhyfFIfVJqcV
         D2og==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680936; x=1797285736;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZT4EQiIdGiMWn9Ask1MZVjbfKDsCGAmHtl8lXYKGZI4=;
        b=kJBPrMKkuW+54cChmMMd8XaJPwyQliUgmqIecOkA8Jh/sx2PBx3pPDpXA6NJnORKaF
         KM4EhJ9q4+IKflcE8a72vRWdFdUxkP1MvKQOs8niSDbGxTKid5on/t8vANBMd2RrOo6W
         O3UuQGvI7gvPn73AlPb9q5/2was3PVz2k3lfIphE61UbHiAM/DZSkICoIIeLr230xmcz
         Tk1UGxC0G5Sij20tTRNz6bggwu2I/oRCNCcJ9Alo2O1Cj5x6j0AxrHCkunz8dblLZRx0
         GNZZg7BNce1AN1l8mhydw6ZZOX533wvpFL5EnPIKVW/yGHJF3maxwq3MkG/xGW2fqaW7
         wEwQ==
X-Forwarded-Encrypted: i=1; AL+hErF8SicI5LB/dUXECMtBAdIGkG5XxJdj/JCbpdQU6WouYlX+swd2PHK9fj4avfPpCoeu/zv56WgOblMk@vger.kernel.org
X-Gm-Message-State: AB4q+uGI5gG1zDARPPD64qh7WtQ5dyKHlFlYjoRbaKRePtOdykAzTmCp
	0WUK0sbe8sx35n/ad7CnEo+a/6bZ0u10Hj0xY0/UBv8UhnpHoKOvirt8tAm/zdSxt4KRVWjsbte
	Meni/p37u6qQDdUYdwU4y2h3w1kvf7jLQRrZIE/SH2JAR9z6/AMw42N1UKuM1si6pbwciJ3xDh0
	fyuy3pBWRm35snspxyPNJs95HgeypNpyWCl3rn
X-Gm-Gg: AZFdTZcgC3+qHppacr6HJ9+HhP51STXcz2wPWylX1bFi9kqiNy857GDdUIEianf7G47
	4o5nhd+AwtF8mlCfoBZHlTQbLpA9gj865V7xG9L48MVMKIf4rTXmB4l3l5IFl8Se4gdLPCZJBGz
	KJFYj6F2vXiW4Ifzj//dX85qp9Z9MAn/xszeX0w7nPSoC7q5vQzTU+bt+KeDkoLsKcVhX5F6Thr
	E7CErsFh3SZfRv3/hVIhqdhZvaMIniaGLXIpdBVggeSdmdlfIA=
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b5e064b515mr9733563a91.59.1796680935971;
        Mon, 07 Dec 2026 14:02:15 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3b3:8094:3221 with SMTP id
 98e67ed59e1d1-3b5e064b515mr9733503a91.59.1796680935375; Mon, 07 Dec 2026
 14:02:15 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-13-toddfreed@meta.com> <179591023298.3135.1979599296882627953@kernel.org>
In-Reply-To: <179591023298.3135.1979599296882627953@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:02:04 -0800
X-Gm-Features: Aa3M54pL0_x4mokwdpjgRX-mpXKU9sNEVf5PEFml3x6kkPaoBFRQN4zp9z2x6xs
Message-ID: <CADh2yMzPvRT6BTAs1PbRwMExXujPZU1jLVf=C9UGeuL55JEBkA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 12/12] Documentation: networking: psp:
 document socket-less associations
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
        bjorn@kernel.org, borisp@nvidia.com, cratiu@nvidia.com,
        daniel.zahka@gmail.com, donald.hunter@gmail.com, dtatulea@nvidia.com,
        edumazet@kernel.org, kuba@kernel.org, jhs@mojatatu.com,
        jiri@resnulli.us, leon@kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, mbloch@nvidia.com, pabeni@redhat.com,
        pctammela@mojatatu.com, saeedm@nvidia.com, horms@kernel.org,
        tariqt@nvidia.com, weiwan@google.com, willemdebruijn.kernel@gmail.com,
        kuniyu@google.com, bpf@vger.kernel.org, ast@fiberby.net,
        qingfang.deng@linux.dev, toke@redhat.com, shuah@kernel.org,
        corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
        matttbe@kernel.org, dsahern@kernel.org, j.koeppeler@tu-berlin.de,
        hangbin.liu@linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX9URT/iNFM4ka
 3G/iGO8cu/UIqhhu8Pgj4bREZ5LQq/qJHUT1H6THhNO8vRIgksmm8GRQEnFJbgiWQ/kRCjSqVOK
 RCA/vTwLrxU/7AOsPhULZqbwJH4I1s8=
X-Authority-Analysis: v=2.4 cv=b/YncdGx c=1 sm=1 tr=0 ts=6b172ce9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=cNNLaiVbheLQIbeXvW4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX+8h0vQdEJ2/l
 +1s1XzB920N0PIlaeu4/MClzkeZWu/1a7S9pPmaehGgGi0sNejr9K8/34SC/PTHYAljU91S8GNx
 JPTL/7yXYQv7if4bYkgYbFh3mdKdPkheuZUNbMIx+F7L58jtMtkl3VAhgC/3RiQKvKWpSDEwHIL
 QeYRzvwE4xJIJI9GAUwblsJikiMBC8MqSCEA/IzvK0UPJFW91h5rkkaislsQeQCTU8OSYyQqZY+
 5Lu9QYKq2ZaEqvJZh5PZfqBthWxkBl8+B/L/MeOEew9MztoLhYbfLtLp+XOQImo0LQybFj5UFmw
 ujoyOJASWUu5eEMJmzbB1QjSJsyv7fULwOukaTqueoX/6cJfZ8By2VpL5BaZmy4iJmSIvZbJV3G
 bqJqecaxKztgJTIFE7rpfcqOsUAbQISWu/eiNba4cZSBGzcZA35n0YM95j3uBz7BKvYhRdQfEov
 fKVr5MbxzbASjJ5GHVA==
X-Proofpoint-ORIG-GUID: ejrtHTTAc0evYC5nsmBOaff2gTF06EWQ
X-Proofpoint-GUID: ejrtHTTAc0evYC5nsmBOaff2gTF06EWQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

> [Severity: Medium]
>
> This text says a stale decap rule can match another owner's traffic, and it
> leaves the cleanup to userspace. Is that isolation model safe when the SPI
> space is shared with rx-assoc, which does not need privilege?
> ...
> So the following can happen before the rule owner has handled
> key-rotate-ntf:
>
>   admin:            rx-spi-alloc -> SPI X, installs psp decap rule for X
>   any CAP_NET_ADMIN holder over the device:
>                     key-rotate, key-rotate
>   other process (possibly other netns, no privilege):
>                     rx-assoc -> SPI X
>   its peer:         sends PSP traffic to SPI X
>   stale rule:       strips SKB_EXT_PSP and skb->decrypted
>
> Once the victim socket has a Tx key, would __psp_sk_rx_policy_check() drop
> those stripped packets with SKB_DROP_REASON_PSP_INPUT and blackhole the
> connection?
>
> If the stale rule also redirects or forwards, could the victim's decrypted
> plaintext end up somewhere else?

Yes, if userspace leaves the decap rule in place across two rotations.
Note that key-rotate is an admin command, so this scenario is triggered
by actions of the privileged user, not the unprivileged rx-assoc that follows.

> Could the kernel tie a decap match to a key generation, or keep
> socket-less SPIs from colliding with rx-assoc SPIs? Either would avoid
> depending on userspace reacting to key-rotate-ntf in time.

v1 had rx-spi-alloc create Rx association objects, so that the kernel
could act on key rotations. Previous discussions of this approach,

With Daniel,
https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

With Bjorn,
https://lore.kernel.org/netdev/87qzg0olzj.fsf@all.your.base.are.belong.to.us

v4's psp.rst spells out the key rotation and SPI allocation more clearly,
including the expectations of userspace for timely removal of decap rules.

-Todd
