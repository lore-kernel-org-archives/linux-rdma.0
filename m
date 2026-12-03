Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796319751;
	b=ShbrTjb8rKEHHXmof4KvzrDdT3kW8GTfrKii1Dy+zNPtYrdHUi/7qCAMcfL8ij8CR1UI
	 IVRuLSmRvCHCTGrJbBVgoHtOolI0fnRfuXLyXEm4YYw9DD5IHD4BajD8yW4cHBkfG9cRx
	 Bw/kaIPGTsxHQjS9b77Nhg62N7b5uBA4U7O9lrNM9tqmdildeWM4wzqn4cs3emKTWg3I6
	 EeU3YsaS8IEZHBfTaS6XosfyjkjM7xoPQyQm1QtBXp5VYeMVJp4dVS9sbNYZ6B7/dwvIB
	 G7g3YusFOlC6bmItqcEm9FI7SSqeFPjo+R/KkMQuCb9useAET404hHuaVjNKt/3mgVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
	b=uOuxEriUB4fC5jPIhMNCWUX1743s2mE2MjLdB61Mbv2PAL1LAz5nwfoOYCojsImo0RJ1
	 i/Zev9mK64BwiWwgSJgCE0Xm7+Z7oKldB2yenSkoXgHcZNE5UQAUCZd9mORuYSTJK9+BZ
	 k3AsjHwncBhmINZeDielAUJsE7bzOT+AmyyalLdOgW4cxBOrCxUtOqECtrtnnb01S95Xf
	 gZnvxQjq4BypAk3ZaO2UyXuVWRwpx/mhSmiNu2EhxtWasEXL70eO1RBYVCn/3E8P72XlV
	 huc55KtxSVAditmA1GzVQlJNkmcpDR46Nv2cY/DImVdSCcekdi7KBbeb+6cCYu1+jVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33CF606A336
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 17:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33CF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=OSYttEht
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FoUdA481433
	for <linux-rdma@vger.kernel.org>; Thu, 3 Dec 2026 09:42:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=/JYjsgtB8L8
	sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=; b=OSYttEhtPBu+0mORXboLe/VwYbN
	DXE6yw7xO8D9/ddb70i1grk7tH6mzYfiQ3jWN/kehVOJgY4QsXwsrwi+KFLmZAoJ
	TPINRS/uwO6ilgmp8AzTkMXCZv2rGzWzhTtvbVhoDCOJB7HWEY74ZcmVZXYNYZak
	FW30EKI8fEEWtqu85JCF2TJNv/7r1/ynC3+KFD6fc8DkFjBxEQ9eh/xBzQrbvpZN
	Og/Qph0xSmXkK48lkI+9U4cIQimyijOz681rDG5FzRUpKF+eGeFYfg8lpg30aT19
	aRunnNga3Lb75+4EmYVziv0vxsIhIchAzOsf2l5EHqZfoh1zxvCiQomN65g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jahhrau8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so1385435ad.2
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 09:42:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319749; cv=none;
        d=google.com; s=arc-20260327;
        b=BRq9IlRQIQxsCGGYFMqJ2y2jZ8cBS9+4k4D4CY4bbzxoMCdPrEIdXMj41PNhQYDZa/
         O8Sun+RvK/l+QWEKHst06z0PmVRvigyiYKf8eBFT+hmX5V4G7aRogSJU1E61/by1wzyy
         VA4lfZk1CEgs23KQLnEs0X98nDhHSYpq42IZucTWkiGg5879WU+jHe9uBrIC48lR9gGO
         YwRjDxfB2Tw4sZUvZ3XLYnOM5EJpOXWl2DqkUMNzSilbensvkjut4O30j7yftAIf8jQL
         vgAWaTQyOIlfJna0yJFiuUtjoSifbvxBsYf/9KVucU/e/GiwuqpueVi78GTV9kmWdLe4
         w5qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        fh=7d4+aLDnq7p5FIahLwbk9AJl/jeLoMx3+SSYjSMw+Pk=;
        b=THwKE6jlE8dMVoyVig1wc5dVRXd4fIgPJ7sQaHcqrQOsD/aOCc2kxtcVdwaiVKxCV4
         CKfm5wBTP1EI3lqWswv5a+QEWrhNMm7DouqkOUbciPEcq0WjeDRxl2OEGMNFZdGc/r5u
         g/c0sMHhq71b9lEPTeKfB8+igr+7y0kQG4DSEhWLPzyK99aK1UX79FrqdUzZ947lgwZC
         b/VR7A2QumSxV3T1Q0OjKOLixf7pVpgJW1cPGiarx1nIBZgbhiURzgDAWpPdxb761bsj
         ETtVOprqwQuSGI0Wq77BMu9lYNBpSc4YoM2/fsuTbwIQVo9bykTUkEVyB/ldrAfCEV+I
         fZcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319749; x=1796924549;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/JYjsgtB8L8sTmM+nxuhNhEUFTZhdx6oQtDqNulpcz0=;
        b=mmLHWeF2ODXdGSgeYO+qiSC8hdUZcZKrqMOqkzIbxR8muWWt67I0ru8TFm3k9pxVzg
         XbvuQbs27gC1KA6s0sOQgWQzAXhtcpjOGX+kuwLW3lzBzSdFVwboNvozh0nUhrJQhwuv
         p8aD1eoKpQYUhtrNdEZ765RDG7KJPXpheW6IdBCysv9hsXlq3BxuXPua2SbHs9aSkN2N
         mmWEo7sJo1W1mNBM6iFzZz+mUO80Oc4DNIu9/fxCw+4O+Wcy4a6pRf7zWQZtwdf0QJIx
         enbhw9Q1Kw0jXKRY9+7hGqiAtxnAdfsoZMBEu4AtBJw3GK2aYEqnImE9G84p4JgAizkN
         t4Hw==
X-Forwarded-Encrypted: i=1; AL+hErFVnjuxDDLwHIval82HGllgwoJTF32s8wJDLiRHmX8shTmY3A1PvmavOIZqaxuOs6pSJ28xccBuKKdZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/KrC6giX+smR6DOaRVHp/USt9mLNQzh3Fj+mNs/46cR0pPpAmN
	y7sKjDIq9mQQDabAs8wgaCDY6TPMGT4TrFukgqNVYOTnQUbPunOUOLmnKZ4O9KrqIa2nouuHna3
	uX/oGZ4XMH9m/MEBDRHJ7d0B5j1Yw6Tg8Bexj0VrEni1B/VrZXai2Cx1+eqhuHvxdGPAzduz7VT
	Zyr44MoH1BfusSltBskpBia0ZloUSaUhjxl8Co
X-Gm-Gg: AZFdTZcOFiVA76h/1OdhkXYxJWM9ZqCZYVHw1AReBHtqy+dUMLbk/DIBg7JCNKd3X9G
	UoOXkDwvz0hi/E9P8PTF5cZ65mzc9bi7pjTEBVJhZ6jq+bP2lYJfm64rh1HOzdRmjHQ0Yht4n7u
	paHGBF8O+HHSN9ItGoKRPOH7OemEqovBbmA8thlcvQYYlSTeOg5k4G+7UkcrIMkFr+yf8BqJeBh
	nHdBU8sAyFE7vKHV/Mi18Q5fI2uG5BV
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id d9443c01a7336-2f03f11e6f1mr512741755ad.26.1796319749222;
        Thu, 03 Dec 2026 09:42:29 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2f0:25ea:8fca with SMTP id
 d9443c01a7336-2f03f11e6f1mr512741315ad.26.1796319748735; Thu, 03 Dec 2026
 09:42:28 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-3-toddfreed@meta.com>
 <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87h5h3irxp.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Thu, 3 Dec 2026 09:42:17 -0800
X-Gm-Features: Aa3M54q_g--J6H480WA3seYmeKulgHGLCW-V3VFuVVljCdWpjJ3roA5df2MOPsk
Message-ID: <CADh2yMxyiawg8M_2UhB7fgvEvtDZVkeRth8BfvTVO3EybyKbZQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 02/12] psp: take the psp nexthdr from the
 packet on encap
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
X-Proofpoint-GUID: qszZ-I7LLz-QC1d1PhjiJ__MwUmrbUDe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfXzWq19YtsOIH/
 gEd68s2QeYwxY/8Cg1OYOf7a7d5IKNbRTpaAI9o4ugHJ68v2XfY6Hyakk0pkYpNDKGTM57T3WTO
 3ai/PqIR9k0k/wjgJOUWx8tLC/1UyiQ=
X-Proofpoint-ORIG-GUID: qszZ-I7LLz-QC1d1PhjiJ__MwUmrbUDe
X-Authority-Analysis: v=2.4 cv=XJCl2ghE c=1 sm=1 tr=0 ts=6b11aa05 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=8elwO82fXORLTBIkMd32:22
 a=auHeJtuZcnMSZ5U2OT8A:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MCBTYWx0ZWRfX/Z35R5fyTals
 z4yGQKg3c+/HejMGSZEJx2LVQGkdl0f0khOTmZEV/ZRh/mzJQNGsUs1XGrtEzQhqAeQanWJIUrJ
 m2RhNHsCeo9a/kjtlHLwTh2F/QcCY2kqZmcMOMFhuXUvJIBosCufsqp7MCaIKpx1aURCyrjmCLa
 ONe0lPcOxLwwmbFczx1HIh515xSLjkjohAF62xnJVGtXwskgA17lLZXp/f7XvmEe5/M5adFMfN1
 pecQel8gfVfQOuJRHzhSmtvD4rPK/UZmoWkkOFFEnja5icN8tkISO8QuHqxCInWg/pS2tdYMOOT
 vxqUOQLhW3m7WFbF3b5T7dBXjfyhTYZ8I04YSIHj9nHvdi8yvpQ9DVK73eL7QWXRPIymeajr7pO
 Yr8GTSFQ5OIpGakYoncp2SdbVkaDRrmZVFUABkmO3ziMz7yJQObgLNbZal2kdZs6CrTuBZZ+xj/
 GCdt6pFjcygY54yZ5Mg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01

> > +     if ((skb_is_gso(skb) || skb->ip_summed == CHECKSUM_PARTIAL) &&
> > +         mlx5e_psp_is_offload(skb, netdev)) {
> > +             if (skb_is_gso(skb) &&
> > +                 !(skb_shinfo(skb)->gso_type &
> > +                   (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
> > +                     features &= ~NETIF_F_GSO_MASK;
> > +             if (skb->ip_summed == CHECKSUM_PARTIAL &&
> > +                 !mlx5e_psp_l4_csum_ok(skb))
> > +                     features &= ~NETIF_F_CSUM_MASK;
> > +     }
>
> Hmm, that's a large check in the hotpath -- maybe it's cheap? So the
> cost for small UDP packets with Tx checksumming enabled and no PSP don't
> blow up.

It's cheap. For a packet without PSP, the block reads skb->ip_summed and
skb->decrypted without looking at the dst or the socket. Both are in
the same cacheline as skb->mac_header, and __dev_queue_xmit() calls
skb_reset_mac_header() at its start, which writes mac_header.

skb_is_gso() reads gso_size which was just used in
__netif_skb_features().

I measured this on CX7 with 64-byte UDP with Tx checksumming
(CHECKSUM_PARTIAL) and no PSP, with and without this series. No
measurable difference in PPS.

-Todd
