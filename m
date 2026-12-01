Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146391;
	b=q8Wc6IaULxVbKAk7jJFyIBzh1oysZtocKXWsSt3meeaPNQEJt1mVmho/NACwv7d9LuTX
	 onmVZTeP8KvdTpquZTW4MRX/z2mDjjBPAybZ8l9LiWieWgcGQG4Pe4qrlO1FPggfGi/js
	 bpWc6ByMaz00l/Hk/0U0evddmZo0fxhxkgXCbZpKiWWGOpWZSbYKWMcAlj+xs7BxinoxP
	 6covnjTikSBkFUp8VdJteuy5uxkMLiNJ02YAHDis74w2DAMSQ1zyAtDa0U5uUkpONMwme
	 MPzaS2avwtgBzFAy4E80Xb4zMPMVDg+c3gWBZi1Hy+8PjXkm1fGPB0IXlAceQdgfuBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
	b=RERb7jNarvcsHXknVKXqfis4hC7M2mR6wvKMTYt/78qhw6awHBqaVI5tr2xe3u7QGcnz
	 ezQ153Ofd7mk6v1JslWt5kki8iJ1djjOpSJUND42G7tS/X/zMliGsrAH8ptbM+rYyFe8t
	 AUtT4mezNg2EFJDUEKpCb1MmIRAgxK8HHmWj4Nmo8m3wQTNMF83ZQT30TXYzBtYGnnQ0k
	 DXHfoXIE/h+c8K0Md/lM5jilxdg0ThJDTl+68jAmJjWhyVKQ2TMwyX/yz2oXilc0RBucT
	 sxdoqRz1/LZRy/aMxbzLLwrHwPqrSeBPddsY/NSmFKxpjfAVuCVbGUpYHLibbMJobIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF59606A329
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 17:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF59606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Hc5RqoEI
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F761W2843248
	for <linux-rdma@vger.kernel.org>; Tue, 1 Dec 2026 09:33:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=YfDl0USvTEn
	8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=; b=Hc5RqoEIQAwFyIT+eF9/ZpNHKn7
	ETzYFZA2Rdx5WppG3HZCtj65c2H+k3f27h1HpV6R3jwEfsc2Ucbcyg82Q0gZxzzz
	k07ald8e20YthuOlSQ/z+UEKn1u5vrFP/QOS3wy6EUIh1gfXGREEVbp4CVy1RDPF
	YieCTR7DlTvQc4fAp2YZy6Kgg1CYpMSgrmsmfW2XlxAmOs/j0FUZ6hTowYZ/KLQe
	c/fHDSlV2CJQbEPGNusdmafHVCfi8xQwFsHTsNTtR8M3oyw+ea310oWaFyexk5nX
	t9CU0wt+jv7T3vEi67zFRPpjZJs+i9yPoz/aTK2aNNvYiFPH1ywNKOEs5Dw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7u52u18w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a08903566dso8608462b3a.0
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 09:33:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146389; cv=none;
        d=google.com; s=arc-20260327;
        b=gzkvcO9prUaEhqkE4uTZmRB9TTrJC1TLR5aDKbnH7sjXS6pgeA1kBfSs8qwgwdl1Fq
         bqYFagOQnjCi51nZMyPeVB5dbB65pC/pqTUup4ahXHJyale4JDSnsKn4a5CWKoEuvBsX
         USKWlcFLa2R876aHLQPCtU24kpiByXL3KxoMRtYFL1PrCiw/0VDZPoV5G6qlbDUz7w73
         gwCAOUlW1oURxwi6eJXuiFvwxClq+RvRJY4qJU5YQj7VBLmgdnI5duGpQYeMLziFr2fY
         XsgnOi24WHAg97VCJLgZqG9xFJj+aSVYSEseGk5dhnOdUcSrDHZL8hFcvSPNr8X7HpmB
         /EtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        fh=k3Rn3XFLKdnuz5VWXR2Zu5dUOkPe44Gpi0bnWf7gswE=;
        b=bigoLIHdCvQ5I697+jP2ufVVqB8LpG2MPwbVlZ2NzDVWG4g7JYk+0+cUUTSrk+bTeZ
         r7vhVcPa5NXx6XDUNk1GPb3px8TesIEWQ10qN0OAEaoy0UMk7PEAr/IVmht9rR6ba4x+
         Xb4WZ+Hsx3fUCpPcVNS0T12EgdAIUjxlmnDT8soG0dsTRyBr+ZI7wARQw2KJS8K7bH44
         AF904HL842VtD/qtyJuO+jGxiryobryLzvWXIzH3OsATAffovsIbdW64ZrNpoJY3OwEW
         g3/cifJwdlw9zQatI3CLbVrT1XCuNQ2kAzQ1lb2uY4zWEaM/EGTmpMpsUuJ691hQI9s4
         h6gA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146389; x=1796751189;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfDl0USvTEn8qtKtUPJxt6k2S7qK0189k/6iYqGjMro=;
        b=LvVn0TXmJWKWuDIiNYRORW/WHkm9xeV76jBbGOOkp8FlScjAqzC0f3cZmZ63LSuZIX
         4oQ8aqg1zE2h4PFJt0kM7/aX9LuEHjG0R6D1mxpfa/KKlja2sw34ABx5VbEQc5D5PfP9
         AjpKyARUYKW2lE2p0ZTC6nO6TXE1bRQC1bzs3gXa+4DlIxpmiUL8JjBjNtp3vZYnUZIb
         JIIq2RBktRbIQ6QNRPvleHN6PxX+1OkptqMUnODmWHLQYHbjZA/yOrVkUvAUoNnF9fJj
         S6DJL5W3vUdPPzWrGkSYSRIRK5VsqM6TBBa1Emy/fNZCIiEZp0bLIZxrzUkMU6VwBoQU
         mUqw==
X-Forwarded-Encrypted: i=1; AL+hErGaiL/EDot2X3uxo4TEdZJ7rA5wY8iM0Nc9QFBZCSH/rAvd27X0FNpL03DB8JALjVyCvyJ5pb1pOmxt@vger.kernel.org
X-Gm-Message-State: APuU4Z9ojK4gCGmNJ8i97mn2+NUa6FbMP4H9FgvoY1x8j5/KfvtKmaL8
	rludJOmNfTWKAWQJWXr1srWjA+96rkEssSARZlw0OOVDhKzpPyNOeDLfjH6va4QAbCl+cQSbuT+
	p5V8hgNrCigHJXblhauZmw4Rmiwkint2wf45Jxhh5ILly0SetZ8B9lUp7aZaliYTTDft1PRomZX
	6vu/OGb/wV+BWgynI3wuYKPsh7PryFcS5ZxAwR
X-Gm-Gg: AZFdTZfA4dS1wQkohQ16bn8XmZlgElL7OMZ/86E/2VYsZFMQcSWJtO+w3ZBRmAqXoRY
	wuRD7G0JjZvFyBng0IkqdqoypEzUs4u14rvChGFMJayul24yNY7h7vnq4K9szxxI90YVHyyYAvR
	Ro1yXk17EnuOGuPHrB5eEJm8GwYZYaduDDqyUK3P9vmX3yVZYvk0XWingui5rrdvy9dgcXwoL3M
	RMJ9VlXTjTQj8sHeQt8wnOWqvNp8CU2
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id d2e1a72fcca58-8c87c57b67dmr25887555b3a.12.1796146389041;
        Tue, 01 Dec 2026 09:33:09 -0800 (PST)
X-Received: by 2002:a05:6a00:3c92:b0:8a0:44b3:1063 with SMTP id
 d2e1a72fcca58-8c87c57b67dmr25887502b3a.12.1796146388466; Tue, 01 Dec 2026
 09:33:08 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-5-toddfreed@meta.com>
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87cxrriqcl.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Tue, 1 Dec 2026 09:32:57 -0800
X-Gm-Features: Aa3M54rBP9hqCqQsHgjWwXkusk_Z7mbHHNEFCyADr_EXF3VOXDGT9U5HDvfiQMg
Message-ID: <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
Subject: Re: [PATCH net-next v3 04/12] psp: add support for socket-less psp associations
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: w7swDQYZECXjYoS4eqHd-IqMjoCsZ31z
X-Proofpoint-ORIG-GUID: w7swDQYZECXjYoS4eqHd-IqMjoCsZ31z
X-Authority-Analysis: v=2.4 cv=eMmGH3p1 c=1 sm=1 tr=0 ts=6b0f04d6 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=vlGnPyIAbr8upAzxxF0A:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfXyVJWVd+7vexv
 SM2AVHpGy84DogIVjO+j91DOAVZMG0MB+vvH8qgqcCaBRhWD5ZahbZXiF7Qp7YKU2pFUREuf8Jq
 ALvyGYZ6vOuGTAymg25sFLTjdZLrKpu8S6C9Mgc8j7oBckYmHvkxYMdFbybYm4zvLpIJE/EVRQ/
 w8xuQK3uTdi0XpdrCssleiEgPAqS2fsC3dT8ELuWt5dw7LUOwN2oj39poWrFLhVQRmc3AiHNl2+
 Ks+4HDGME3rjlWSZXrh9+uHEPxfILHkDAOh6nQ6CEeKvB7azYMuIUMaUAkSLJuK2C37xGk1hBQq
 SAHtPWLxD01txuSSdhZVQq4SCT/stCWQV7PYyzqABqMXmd+a8/AGjzRBZDORf4ghUx6njmInBHx
 iWnMNihOEglEAZwzEymUWwqkmHePkhCCygL22ULo5yS/EispBLKE4aP941iGNDGIqUh6KeAkPPi
 jLCt84imIsdi9hUxPEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfXzohJpl5Nnjyp
 Yz44k998ZcETKzzlfxNLVe00HLkt6ViGJwu/w9q5BybEVXkwxzhTDuMqbxlesI38Xn30PHN8A9z
 LbyynsxIA/Dy0gmf/f6vuoR1YOA2KEU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01

> > The kernel doesn't enforce key rotation for socket-less Rx the way it
> > does for socket associations. A tc filter which matches a SPI of one
> > generation will also match that SPI if subsequently re-used in another
> > generation. It is up to userspace to deal with this eventuality by
> > removing such rules in time. Userspace may subscribe to rotation
> > notifications for this purpose.
>
> Could you talk about the rationale here? rx-spi-alloc returns the key
> rotations, why not make the generation part of the flower match?

Thanks for taking a look. The reason for doing it this way, is to enable
hardware offload. The device can check the psp spi, psp version
(packet fields), and psp device (it won't be seeing the packet otherwise).

The rotations counter is stored on the psp device object (psd->stats).
The device would not be able to perform a check against that.

-Todd
