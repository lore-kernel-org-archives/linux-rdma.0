Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796427960;
	b=sD2l8bQnzboq+Rh5VRFacWgLoqhb4lw3mAf1aGpZKqd1YWFc74OcRjjrS/KNh5+oOe7U
	 YJNMu9OMCGohVSQwprCUQ2DGCRAMays3sH4EONvgDWzGPA48cgw5WguWZozzNj2HdAfSh
	 LrH79IpyYX1KaACO9L0bCzO06YQZaBPz9gdV+RKOraDPMR0X4AE5Fllc4a1qYM+rT1zbA
	 q1Uzaw8BiPvF4xcEmW/3P0uoQgQTpoEjHVTIqlcQ5M2fnHKKKP7kge8jSoNK1aVDyZ3YR
	 K8YJuOCM2uRHlyC8QGesoyqO5QTZUfpj/oFnrBMQ63+mQgYOp6MGOtMfXUVQnG7CwTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
	b=Vdhuw9LUXfSbTSxyEWTbHWCFPaN1NQ7wWigxGa6Qw1/i/R0uYrEmsl488xr5KlszZE6h
	 UHNcKC0/M5zIVSBEsw2b6g8bVuVqCN1rLGKT9hF2QWDDgbYiC2idJoHcsnnKxNTgKngwK
	 pGLSUrJZXKndsPyzqnBvZZ71w88HqO6+aqZ4cOj9I2PCFrVKyfPBTU5lzAOLxTABr2oa6
	 5U12mTvyHii8mSsRxd1B5UTt14+SuI29uGUxsMHdR5SL8nV7YqWpwJwX3z9AxfdkuyR5X
	 A0afqKmtyQ1Hqdh6WRlRuEzY4YwDbzpxo7nf5NoOUTVSaMJ/W+QoW++pxK0uh1ooU1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4270606A332
	for <linux-rdma@vger.kernel.org>; Fri,  4 Dec 2026 23:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4270606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4NAhK6237396
	for <linux-rdma@vger.kernel.org>; Fri, 4 Dec 2026 15:45:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=AUXe1Kkief6
	3E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=; b=HAKYsxLmOJM79jNzRy4Wwb1Wwyf
	XVCVFh+ntKq9dqbNKtrZEEZqv3YWo2uA1dhPt5UchFWXxYnmmxnAvRHnlE8ugitC
	9FQY1llVjSLqN1n9Yd7ezWQhkTc+f+z8bgVfeSKxa68NlaTHBqQ/qi5eF/6d9zvw
	Swd+IkuktCSQBoNlKA5rDYDChFvj/PYjTW4g4G0JSGviDrBYd4FeG4bXtjmScAjQ
	NDC9mRb99DmAuzJoAe88whiCNHTUfFUEVlNJTFur2nPAwaeKWQyIglXafRWC9UQd
	Z7lVo59Drl/8S8F2uYz5jYUkg9m6EmUzScICCMb0PI2VQJuHgvvnRpkNTaw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tnsrtf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 15:45:58 -0800 (PST)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a079256596so1061472b3a.0
        for <linux-rdma@vger.kernel.org>; Fri, 04 Dec 2026 15:45:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796427958; cv=none;
        d=google.com; s=arc-20260327;
        b=mJGkpg6TRAozRV/3KNx6uhdd7waPa4u+x9y9AvTtHzEOy3k3xsRXvftqXod9VQHUOc
         n6ajeugRp8GqheOa13TNd6AYvwmLwi0uQzNAZKJScxPwLvGJhUxdX+ubptxWvsDuIJ0k
         ucZzPtmyekfScL3y75RyMcwocZtF0KxjzJPpjSfbkffzOd2bodgZZen3dFExKHpQ/t2+
         7uQA3vvEScTqxQTj1Zfbg9QiYeXj//65miL7CFNZrvjpUJ9XJpuWSfVJF668SATf14Xs
         ot3sg+LsWrsvc9BgyuMzZUKNW5HDaZb4I9ELFuO3R0SszMrewiC8mge989U38Kqp6xle
         EfPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        fh=kkO2KW797TM6X7rf6VGn7DGZLGS3IkHCvst4RIh4gZs=;
        b=H6OPy2/RsDwFvGc+smlCAjVthCI7l/IKvPwWRmzXLEYvTSW67bmWMJ+ZbcFb+NZVyi
         mb/+jkwQuxrqg6OL/d3/i3llABISQEcCG/E4nSIKUa3Uz+2Axi33t0KIM5Zmmb8JG3xQ
         fjvivdDLS9n3qV6yfllIltAQTyfaE/rUVBcGelDfa0Keu6TzAFCXfRZvUgw7DtnLGSoO
         LUhk1ko0FOLm6XgPg9EoMDnnDtHCPQbUrdOnkGa34y4vEmI+u0Iku550daN4o0/7tjjZ
         od35/L5Ttim+56tQxVlLNgEuGSu71PPeA6QiB+DJIeuw7pVUa5B5NMqeBKRpkLO0+tCy
         yM2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427958; x=1797032758;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        b=2jtZ/PXzp/xG1XxEmGuWM+qjNSB7v6ynpqfoJ6LyuoBmDqQ5tEv8jLE/vaOfNcxHF9
         /jKiTKQz5aFsXZe9KCcpi9BtcoqsLv1sig2htiIq0lVS8W9/f1hvBQdHJWnSbGvTmB9o
         hsXPDuOwh/ibeUuczHZ2usutrwdAMHWr1WvT1kdeVIs3SqCkdpGwIg6aoKg1Ilzed6fp
         A4JWkpKuO0jO59Nxgt0YPo1jgoHVgSAO14L67Gur7W+GZtCMK7gb41UAArjvIAeWPCeO
         xGBwuBsWBnx8qM7Ai1s6hsr3b5mLYg4OaBlp02AKZJouhTtd2JqUhuw/UE/7LnlaD/Dl
         U6pg==
X-Forwarded-Encrypted: i=1; AL+hErE7KN7gn4y21NyedQPnBnR3ZuL2oSZ/DzJnm5gPrYW2RPE0AIo16or3sqPvQz2oPd+nGAL6nSyuEE5f@vger.kernel.org
X-Gm-Message-State: AB4q+uE0jM8/tv4lzxjqzev8mEu4GA72924v2DX+A0gpUQsA4qJMsifb
	2t9RBJL8rxKxtnTpQrfR7I74jaCJ78MOvhV7OdQ8LmsRCeAUFWS3Hv4h3C+2i3d6JAtslB6uJAR
	/++ApuUWQ/Y/FchapT0HHrtYSzR+RPxAfnX7eBca5GlncDzb1pLR+KU8+3i/bJWQRw9mkR528xd
	IXZFa6Umnr9en/Bzn/QDFy77TSSvXRK8qoKXBB
X-Gm-Gg: AZFdTZcpNaBbEaoX6xNZaFbSIMXHGhDv+0ZYjBOK8JEKAgL4dgt/w4mWAw4D5GWcny9
	PIIpN77PvB9j710MgQLTOiJqknR3o0NWkUoU6lEoChFmJ6mu1wZGW1D4YxwmUZEYhoJ3Ygm3/FV
	YtKjVncNTxmOFetNMED1ZyGLrtY6ZRYt5Flmcbx5RVYc53lvcHCcw094o/LQnPZPFAUQyHgPbNw
	ZqoX1RU20Q9W7OC16iKyoGOD/1IBoJ3/yRulpA32nAspR7bem4=
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b5e061c180mr2692727a91.14.1796427957722;
        Fri, 04 Dec 2026 15:45:57 -0800 (PST)
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id
 98e67ed59e1d1-3b5e061c180mr2692689a91.14.1796427957224; Fri, 04 Dec 2026
 15:45:57 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-7-toddfreed@meta.com>
 <871p87iojw.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <871p87iojw.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:45:46 -0800
X-Gm-Features: Aa3M54oRyg23rPAwpKjCMwP9dE8sc_ZTdz2-0zZzfTWYJ05s5tkdWn6pqkqc9zE
Message-ID: <CADh2yMzq1KdtsTUx5HczsnigZnu2ag9mLPRFp2fW80EaH5wKyw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfX6Fp2axZjV6LE
 9OBnnJL3UKLfldiEHK+yZybWeZnv3jokbUnHL0RnHjj2c2aqd+tq3zVK9FiC1xv/2kiOD2LX1su
 yuB5WE7ZN0gD9av0s2MH1cboCpwXAzsnW7Ux9TGCGBKSIFHTddD/uCWStPEd6nINqCrgJf0d6Z3
 WJ1EUCw6S9pDOQRS5nGfvtflUkw3bCvb96ThQERNJ5DboQfysBKVgQzU9HOOWGrtHr35PIpTCw+
 kdh9MFEV0VUEI1dr87Cta/BMkfSWq+Ma34uvnByv73aK8PxmuGngVsS49ju12OZhinPt44uPHPm
 py8qTr0tZl1g/6RMm6oUBOB7/appfUuW4i9YFxX0HSr0YYclC49e5ENTSCACtNghK7g1Qc2pIG9
 4hAhXenVoHBOT/XbRMCElWksh3cVkbMpautkLmZT0cGUwgz6hR4+hqeoOEWr0n8VOMzUCfPMUHJ
 +oxYPaHPR4mXFnYSuug==
X-Authority-Analysis: v=2.4 cv=XsZvqlF9 c=1 sm=1 tr=0 ts=6b1350b6 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=o9-aMwXUQpbz1PAJKCMA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: w0FOeF4WDPwSfs7DK2qK0U15YV54dgNp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfXw9aqqJQyQLNE
 ww8rM6sw1jtbAyyD/as0EbZR/zBdybdk23tXsitorHjKdRfmrirrv9zW6cOoskeXdf3hhdx4YKr
 pBbfdEzSpgCuAh4YHc64YfukAU94XKU=
X-Proofpoint-GUID: w0FOeF4WDPwSfs7DK2qK0U15YV54dgNp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> > +             if (unlikely(skb_is_decrypted(skb) || tcf_psp_sk_offload(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             if (unlikely(!tcf_psp_set_transport_header(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             skb_dst_drop(skb);
> > +             skb_dst_set(skb, dst_clone(&params->md->dst));
>
> I'll continue my perf questions! dst_clone() -- potential contention
> point/cacheline ping-pong for multiple cores sharing the assoc?

Yeah, definitely.

I implemented a percpu METADATA_PSP dst, and it shows a substantial perf boost.
Measured this on x86_64 with CX7, with 32 threads sending 64 byte UDP, each
thread matched by its own flower filter:

                                       v3 (shared dst)   percpu dst
  all filters use one encap action        10.6 Mpps       14.0 Mpps
  each filter has its own encap action    14.0 Mpps

perf shows the time in the dst refcount: dst_release() at Tx completion,
and around the action call in tcf_classify().

In v4 I'll have the action keep one METADATA_PSP dst per possible CPU.

Each dst is 256 bytes, and with a lot of cores and a lot of rules, that
can eat up quite a bit of memory.

I'll note that, as is noted in the docs, PSP is primarily intended for
use with hardware offload. With hardware offload (coming in the next
series), and skip_sw, these dsts won't be allocated at all.

But for the sw use case the percpu dst's are the right trade-off.

-Todd
