Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796334275;
	b=b+4bAbcIUHAavYNLEpvybMuL7alSVgbOw+yQCUUfxFG5RSo+on6ElCEwsgqHqq+os9Ji
	 AnMkDR7bmieXaHssFTeBl2xFrnD/2qdaTTmpqYKTquJdNypB8OixBp4EA7s1vm8rMBwqC
	 QkIg/ckcuRQjqj1FKqIiHweiYy5ZJ8VFvRbN29Q3wVW946xIZnD4B6eyCJbipVyfH/hx1
	 SN28egAq1DL3bwCZmmRPmNaJrYq9b25eiUjcEEjkWdQa7yRQlkRo452P7XwdyXTN1FrNt
	 b6pV2xn/CuzIPEW6Bf0irmj65+gfNuTe8yBWFBf3STAt6sDnKZRtnlGGqUg0PmqM6hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
	b=FG9rggvT+Bd0SIKVJO9NrwmOZMyu2fALcGLAbXDkuZUjp0XXhVNI2rq5cMRIoFHQApOh
	 juyrD+nxSdUrm//Zh1B7VhVGAsHH23JqZ4Co5u43VGrRVdjFZokX+yyNmDKfoHwV86nV6
	 WS5g7e+zRvIL+zVsTq9QVJp3mIP5EILgUH5UZvcKG7TT0U8Yj9zBcNMgbkrOQQPzUmIcg
	 GDcXFHHSzVFSa9AHNCFlTEu0TQLUXFq/FzQgJEqSGtofN2yq0kA7kMDUUc+sVDgaVAntc
	 7mXkAFOQJJXlB6C65VKJCyK3UjHMQUiDyCsU2vQE7ai0xz6RDSTeZCpDdefn92PHLIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2AB606A32F
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 21:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A2AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=i9lB9qIq
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3LBAC51270962
	for <linux-rdma@vger.kernel.org>; Thu, 3 Dec 2026 13:44:33 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=ziWskGks2Ty
	HbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=; b=i9lB9qIqNS0DE3MQwT4P8FjhnMf
	ampBynH9tM/lbvt8Z5pvCmihCAHZZGvW8BiYROHd5MjyUFJxUpM8mkSTRVUt+3T1
	KTe7eaz4e73pMS4fJiKf6rwy2e6KcXk7MfRyqcAVQug0GvEfRv2QXhZdy4mV9Hzn
	ALQWJGOYCmBcGEZpyMOs0VvUGgT7y2w9UbwtgK8+63fkeu5x3En/uLmdQoSOHlb+
	e1qI0hLmW9vFLXy3AGh8IDQynhyBgwlKZVMMR5l8OcPNHmu94GFa6wkqi8+BLs7G
	0Ct/3pL6AxzLK6/zHM2cF7mFZEJpWLHy5E8ENudJjbHOrv2ZX+XUQN9NPfQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbg4a09q0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso227473a91.0
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 13:44:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796334273; cv=none;
        d=google.com; s=arc-20260327;
        b=lVLTYAKQWr0H2aN2PkXDbbaCkmSkp/oCuBq+mRAW8Tfu+boNSd9Phb4ZzNoL2M3iHB
         JNav7v8b5Z5J832OWJLZV87vuCInfhHg4wW13AbSDiOwwGUf4WIPKmCYMs1BZhhzPcfe
         t35VUudHiUtpct56CeSw2WrzkVcAg04D6lWhf5Biy7+aY0PnvQi9B24ZvkQBS/Dv8g8b
         KVNdLDAkoywDw8jf2AHa3NpUmotfAckAFgCjC/8twQW3TInmZ+9990/BQg4wssiVgaAq
         AI26SwNm2zHU5EQvN7Px1ppHzaseUkPkYPKGhQOAUx0iEnSQ0pwQTdIXF+2DIlFONVpD
         fLtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        fh=64J6HXEae4vEniwW4lih+fBjMUSOtkjuj5BXR4EufpE=;
        b=LP/pf+PS/ngL0S3woDvTx8xY8HIv6WHoz4TwV4INqMjRTUTkVMngeXEtkpyAIjziVL
         TqvcIoTgNHtCO5+e4dpk1vkz+iCvqPXLDzFB4GCuyONI3WmosWaRzyFXR/A5hMrSp+iO
         PwvMKu+rTISIOdnEtPjvOGr2m8H9R9Yx069hfwB1uZPnIPiM2lO/NGL0CJ9GpvcJeu6c
         S+mc//9Nwo303uiI7ke1/WRcrXmwxirnDnA/Ew9wt9sMgREDzK3jURn/LaE7gH3roTpG
         l/PjcbaBf2XV++cOyM1H1aX9E7gQCZWMPzJzvp2eivnaA9Ahz3y0v7q6HDh7BsmraS7j
         IIMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334273; x=1796939073;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ziWskGks2TyHbwHz9ox/lf3PIaCoKkO63qHBnlDcwt4=;
        b=jr9oi5inhktquEmaYcacw87W/XjPU7mDf8gKh+Gt5SN1/1PBnuMu9V0AV9C1qcaX+B
         zgrMboUBCw4dNvQCmokCmkw51gISHlIk3HfVrPdMXZW4uaXVPRUq68fxUWEQQeaKx0tb
         qwqovP1o03cj7W+0QDJycOeECwre0f3+dcJ7FV00pVvZ+H1RaNscgphjIlJ/zpMA2itB
         G0iqzRZXR+kloj0lT+VAv3DSeeEDI5jdIc5AWu/WG3lMrkYsgk2PQFFRWvdW6tibmw5V
         +nDE+XA3uBq2gD4KQxdGiRjPYqK3ejSafhmnPryP0Sp9LkwKDqE8v92pqtqOZ68rlcjA
         SNnw==
X-Forwarded-Encrypted: i=1; AL+hErEKJglAGlJEkBizy7pW/GfLxRWE14b3xomBSbWXmP6GKAYW7fzODbWs66KqCdZkZMtappT3g6f8QLQr@vger.kernel.org
X-Gm-Message-State: APuU4Z8vMZld22kdNuFFgeecmswzTcLVgkajb+y24xbrd1V2CSAQ2dKm
	l+ObquXM2X2dnYsqRYvGFtaw1/ksadIYl1Dr0fDvO5uYr4hIeRfDfG0dA4LxmK0CMAsRu3R5VYd
	VUjbFHl1eB6XcSL1STidn1XC4wxwI0Gm/mBa/pkX1rmVgmj+MTT8o07s24t6mNy+95h87PShO3n
	n4h2fmAAdjPmJdMUDO5UAGu6ulzx+osGuutmZQ
X-Gm-Gg: AZFdTZfjdsrKPuc4DhvcZaQC48SfNG4EFLGwUqrfGlwoPO2goDoIMZir8xwpkHllJoh
	SZr4Co67hQI/mZlZPM2Lw71weTreQfVX60PBGp460c6BepRIMOG0G+B7MMbCpfaM6kSxUINE1U5
	LuTTv1XE/YWs1oMRRDu8V8nTYKQYfAjUzpcOvZzPa0s2LUKjdafpG8JE+0/Ehe5QNHs+IppaLYl
	W0kcS90ecVEJ1rxLKoLCkYuFjDifPqq
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b41c938935mr42426147a91.37.1796334272434;
        Thu, 03 Dec 2026 13:44:32 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b704:119c with SMTP id
 98e67ed59e1d1-3b41c938935mr42426127a91.37.1796334271948; Thu, 03 Dec 2026
 13:44:31 -0800 (PST)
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
 <875wxjipfb.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <875wxjipfb.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Thu, 3 Dec 2026 13:44:21 -0800
X-Gm-Features: Aa3M54q_7NYNZjhoK3Q3i5z86TUPqpjUSp6HJZPLIxvRxfXl-GrrdddLQt_JfUU
Message-ID: <CADh2yMw+9qsgjmhsZNdpHTgtGW6VVhVc6rWo-APtjrCoQXL2LA@mail.gmail.com>
Subject: Re: [PATCH net-next v3 05/12] net: add METADATA_PSP dst to carry a
 psp association on an skb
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
X-Proofpoint-GUID: 2JMMreaA0RCYoCEu4SRlq9PlptSN2HW5
X-Authority-Analysis: v=2.4 cv=ZbWIpcVA c=1 sm=1 tr=0 ts=6b11e2c1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=90P11HVAEgPWT-inH5gA:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfXwz6mbgU4KUtw
 Z9HXLVazUG5x2Zcokt+wH3qDyjEurh4EyqM7FFOwwKIoriPZu++32J5UB55b9aOt8IU9bznVc9p
 HpcahsIcs2tMbN3r0Kzm1R9B2ZPDCi9T7O2gGX0Ht16+KGJXTz1BHuVIV+dRMm3Lq+jF8CtrUmZ
 XzEIfcrXao0abtNMkx6kSJWE359Y1bF5aT0I2CMWZXZBtR1qUktfk/P/gbPq/15ll0lWTCiO112
 PxfwuQfZzIzsm9cWH65ubLm5qj9uHOaKrcvrTuPmPn2OHzF2HN4ORvPaLpct8rLWdh/haXEiccE
 kPLLpVZr00yXNNdhCBwaD5xuFY00dTI0DzZBycvAbAQfqfkRDDScom+03v4SmWx2kl6d8xaZYAD
 rx7HjYNqPVt1EwABnYQcCzB9a8Ka5iao4LCq6VqXGMZrMi6GG61LASvKT6ppacsf6EhxEpH6YJJ
 6A+bZRuqW0MLEih/unQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NiBTYWx0ZWRfX0PlO/sni2ceM
 z/SAArxGkUk0tzFC2qlB8a86UgZvuPX3MQKtLdqWtgursiWiGkP0JKYH2w+k5J2Xa+DEgVVgZAp
 9yYz1cDzDXKgkuWbCWw4n+/JQFiG/Vw=
X-Proofpoint-ORIG-GUID: 2JMMreaA0RCYoCEu4SRlq9PlptSN2HW5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01

> Performance thoughts. These two functions (__dev_queue_xmit and
> sk_validate_xmit_skb) are in the hotpath. The static key is globally for
> all netdevs. My worry is that packets that doesn't care about PSP has to
> touch more cachelines during ptr chasing. Cheaper, less instrusive
> (flag?) per-skb check possible? (Or proof that it doesn't matter! ;-))

Good idea. There is already a per-skb flag for this. Whenever a
METADATA_PSP dst is attached, skb->decrypted is also set. In v4
I will have the lookup test skb->decrypted before looking at the dst.
And skb->decrypted is in the same cacheline as mac_header, which
__dev_queue_xmit() always writes, so that check is cheap.

In sk_validate_xmit_skb(), only packets of a socket with its own device
offload (kTLS, PSP), or packets marked decrypted, look at their dst.

I measured this on x86_64 (AMD EPYC 9D64) with CX7. One thread
sending 64 byte non-PSP UDP packets, using perf stat on the
sending CPU. To turn the static key on, I created a psp encap action
which no filter uses, so it never runs. For the key off, I created a gact
action instead. Alternating between the two, avg instructions per
packet,

  without the series                  6768
  with v4  series, static key off     6765
  with v4  series, static key on      6771

I suppose we could add another bit, psp_decrypted, so that kTLS
does not need to look at the dst on these paths. What do you
think?

-Todd
