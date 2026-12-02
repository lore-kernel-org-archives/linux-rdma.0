Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238987;
	b=bfna+SH8YXxijHUWzYlgk04q4S/AiSAJUcgyWHF5X5K5a/f/0NS82JN3CWQ4ZcuKZaP8
	 C9p8Gut+ekqVvTNIRdSKJDZ6MDzbkHsSPHR9/Uv0JZoqIe36HlXrhygCV/QElLWkLFSCc
	 534C/2xhr4h0LwKwflHGu59Mwi99DJQ9fKF+DKfqRoHesup5Nh6BiXvJ8/OFepCdosYKc
	 UWtvjjsaAaMpl6+DNqoZfL2mZfEgG8DDqFhKbl0MtV70JgVXxSvDaQwLkMnB+gxQHn4ay
	 VREXmaGFPwiXNW06rMioiqImItbb0wJ0TIM8E+jDtitXqTto9aaO96Q/cp2ehildfkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
	b=biqEJ4Rwo8gr9StqVRtIuKug8RNaahW7Lp8+alIx7eedUU9SmRii/9ZtmoS0nNkbmBoT
	 OmdQsS9j0jGR7ASnfq/onPkfn4IUTwVvLhYDCl7w8oLd99O6ciuG2PWMr+z5abs1iWrwb
	 LBw5GdOM3vfEGR8SkPLhWLaheX+hVyfjgD1LtFzes+aj3Mj5xR2I/X2j5iDFe1Hh2CnxG
	 HZRJ7wUAHF0lGOFEJGSOJdZ9oxtfCJH7pAdk2+n7XcM0mrngfzyJnjX5LsEGGqub2h8c7
	 2e6eHJPvxwklOE+VhDzkUDG6t08VioaYA3dAmjrBHPklKAjLAF8PmTBH3nXh1hgU/mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E97606A32D
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 19:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12E97606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FvtYGbaX
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ItYCs2930052
	for <linux-rdma@vger.kernel.org>; Wed, 2 Dec 2026 11:16:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=iFM3oeIY4P1
	tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=; b=FvtYGbaXM7JPfTMCPI988OmpPh/
	6U5BbR01w52gNwzrR4jtpfJchvpLxt2ILasOOp6D4inBl6HD71RQf+sgMVDr/Xtr
	PXwCTG0IwfyokPO77HkD1POQNJ49kruRQm+496/sB6RJNf3tYbINwL1vNKNR4I50
	oMkxPGA33lgnwYHBRByBPT8zZ+AutSkOpmBSncfUY7pbZnwNN53de4omjdaxd7xO
	SLnmEl+YWc7kTzETtSbwazNjgIVGTBF14ASITSlsPrGdBdTlQYGqTTf1DfO3mCNA
	M5xZBZgHdc2cpVlaCK1g1FZpn+/4yeFsj8clTFijO1/2stU5hRKRT5lNHlQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja3801gxw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 11:16:26 -0800 (PST)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b7614e9762so9563612b3a.2
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 11:16:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238985; cv=none;
        d=google.com; s=arc-20260327;
        b=fQJOQgC+xNsCsaMVQYWJnMEOxVtjpd6nnAEnPGxkRY8IBQj4vHZHq1DbPD2cmdZHr5
         TVa7kiVf1rezwxgs3r7gBe9a+aiS+JkrLejXC54yYcYn1zt5Rv65PzAwn26GNQbjHIB5
         mcFgxCZqNmwvY5Ia5M+yKaQQ32871EjjxJVNx6K/tWNes9FGbe5MOWL6Y/DGDP5/AhfC
         8m/Cc8faJ+v7c7AbxLNp5o/ZuoWGHKwz5kS9ASLgaCSQXB2Nwc6KCUoR72NVWqvi8A07
         +qNE20+1t0l8R5Ij4lbAUXm6Z7VqVk6aoPrrybVKYSqQRqvLqGs0I0zAGUL0CNW5hB55
         obxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        fh=UR0qHhu20HiwEgLVJ+XRPuUn8KomtSe2JLj1hkn2L5k=;
        b=r77r6iCTpg62HRfJ6LweY+X8kKNg1OZKkPbGBbh9sRP3ctp6onjZGC0XLU30MyK8l0
         WWR2zvQCwyWuwtlp/aagLPMD39B3DV3SrnNzA5X9Cypkvb7vAC/Qj7DjEIP8KLZvYcYM
         S2CR3PdEpbkRCzrGfMJYqClWrcS3KjaCzrc5StBkNqys76Sh1D1ybvXREBko+FtySPRO
         Th8GgtQ+ODt759ZWpKOkBYXYPrYEeOFxVBmVIqagS8wNHtKeNN0IO2xhjCETOl4c/y42
         ytaOVfFAxBALdJ1qrihzBNjcXuMRY/LdjD0+OJ3Awk3BCl+q33+/NwWahdERtkpnd9Zh
         YBkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238985; x=1796843785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFM3oeIY4P1tp6nUp6LHwzcrfOfZfLPsHDATFibfrn8=;
        b=eKMzNcGZfNeIemNU/vmRHUCm8Kyl/dK8uZkWI6L/QVJge5xGZinZXEHC/B6fDewG3i
         K+UzQen+hmy33QALwXC/6Tn9M7t8GzmyRZMHn9livwHcHIA0iMwgWIUgpDPYoJHtQpOk
         dkqF1Gva0gFT3bNnFAyHcoafGkapC3RhKt93CInglXUoOhQVjBHgg5z/5t4kxPTie5kO
         MHe1uQ5pgjE/K5TAVOQiQunzMUaov+mj2Ig7k7QAtMuZm/JX6wnhi/FYJJDIGDSxPRqd
         aIYSyVCFHNqFzClrBSwKbtddwAIWMqeEBgfkYU8qPxXBhJldJSKflTODGJ/zAo2+GOam
         AchQ==
X-Forwarded-Encrypted: i=1; AL+hErF5O7Tx0Qj6Qj6x/I84bZQicmB1mN/d/kNOSgWBY0phU2GFnrJ8GHQ87FGvnTJr8yBsYZQCT8rssdHi@vger.kernel.org
X-Gm-Message-State: APuU4Z+8hkM+omxGhTDyQ0DRxwnx5eVUUgKqOL6o0IeeW24dLN1qducw
	Nvq8O7GlRRRZDWkSoGQSnD48mquFLfz4tN9VIDgkzRapt21DHFeX43KejfDbTIpG7iaMP2Rc7Qi
	uvHFWsnJBDsjB1J5tNhKhimIsu8mewuEHjsMcKfhTIDyL6pbwe7enox2wHXatpCtGyc7t3wTdKp
	T2Ys97AlM+vGaqI76B59qPQDZPuLrTjpvrePvI
X-Gm-Gg: AZFdTZeH8sXtdaxCnNU+o680pg8cpBQPvC59uXwXVcLiokYNPVoxnHTLfUs1JWrwxSo
	O5FO1gE5GYM7fhRJps1oPrScvixBOEXY+RpvZlJ7Ah8utztq291vKpdXcB+S+OGIALkh1eTBeRr
	4AmYoT7kjIT5x3Rsikl1G7MoObRkN49LTnmKK2430kQMPb7PbqANfORMm4GZsu5s5Du6d+73D8l
	rf6fOEeAlXIAtWdbUtB7w5X2YdlAVBe
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id adf61e73a8af0-4014d964b2amr39415916637.60.1796238984977;
        Wed, 02 Dec 2026 11:16:24 -0800 (PST)
X-Received: by 2002:a05:6a20:ce49:b0:3f9:9897:4ac with SMTP id
 adf61e73a8af0-4014d964b2amr39415881637.60.1796238984466; Wed, 02 Dec 2026
 11:16:24 -0800 (PST)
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
 <87cxrriqcl.fsf@all.your.base.are.belong.to.us> <CADh2yMw_kqHtu_WFWFjT8LZr8_cNa2vC_qHGtbNMyYQfnAfS9A@mail.gmail.com>
 <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <87qzg0olzj.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 11:16:12 -0800
X-Gm-Features: Aa3M54r5u5UHk9a2X0-zwb039Bq18dboqISzthpaiIHkijEuM1DiLMAUoNkLwIg
Message-ID: <CADh2yMzHgbR5SoOKs+xJ2kgw_9MB5aFhJnhWrF+idaEK+LY0Wg@mail.gmail.com>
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
X-Proofpoint-ORIG-GUID: YWlzLkl3sPMFi_5yeSeKVDGPmVfr9uqW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX1txQQHpz4u5r
 SJCR9hF90J9TGAZhPsnz7saANp7SWxcUwJzQrytodTA6oMN0ZmGwEoSDo2WZ076c4uNto7svLsx
 psKmgX5ZwGyDZCylan7Q0F8OkMqRmRd9hlemRc2Wb7rVwOBRmFHEmxtk0zj+66GgR7bZ2RQCemx
 MJO+WoI2WwCkyjxYGp52EWnJD2XpsVVB5RqHKMAlMS9KAn20eP6GO+VdfBMHu4VyuIJmanPzFba
 eMbP7hr4DuiOg3A0rPY3rfaGYOvKa0czE56Kh9zMBbYKK6mk4uKwQFOFh42qo2yu8Spxky9Td2J
 +lUcfKzQnIEoetcg4QeF7MKLqV7v6lYUGm//6oKdpSE9wFAyiUilM/pJj8moFiaTUGkmJZ/X8mc
 +Q2fzZgIeKthRcUiXVmy4PeaXU9Y5EcfmRMymzcmCEO8UjlzoCK+8fbn9fG989Sd5gTN2qvP2Xj
 eT6S3gNoMPq7C1b2ziQ==
X-Proofpoint-GUID: YWlzLkl3sPMFi_5yeSeKVDGPmVfr9uqW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3NiBTYWx0ZWRfX5Vdotip+2QT+
 iVr5SGS4tNtGqkrHkA1pFQxZ1lRPQagCq6M3VDWsKsjOVOD8mbIWTmpovHv4QCLNBtCN6AXbQcD
 7e5so6UQ03/ifRQwgs7pPjI8RaeHXJQ=
X-Authority-Analysis: v=2.4 cv=ELWTQFZC c=1 sm=1 tr=0 ts=6b106e8a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=k5Gl4aezDf-GuBWZa-sA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01

> I was thinking of the generation as part of the rule's lifetime. Could
> flower remember the generation returned by rx-spi-alloc and still
> program just the SPI match on the PSP device?
>
> The rule would stay valid through the first rotation. On the second
> rotation, could the PSP core and the driver make sure the old rule is
> inactive in hardware before the device can hand out that SPI again? That
> would keep the generation check out of the packet path and avoid the
> window where userspace is reacting to a rotation but the stale rule can
> already match a new owner's packets.
>
> Is there a hardware or ordering constraint that makes that difficult?

We had some previous discussion on this topic in v1,

https://lore.kernel.org/netdev/CADh2yMx8MPjcH7Bpj72rNNd_tT=6uSC5Ow9JyGjTMjFgs499Pw@mail.gmail.com

Originally I had rx-spi-alloc allocate an rx assoc object, similar to
tx assoc. In that model, the rx assoc would contain psp spi, version,
device, and generation. A psp decap rule would make reference to
an rx assoc object, from which it would source those fields, instead
of flower matches. And that would allow the kernel to take action
on key rotation events and deactivate or delete rules which had
become stale.

I do think that's doable. Daniel suggested to keep that complexity
out of the kernel and make it the job of userspace to delete rules
before two rotations take place. That has some merit, too. At the
end of the day userspace is controlling the key rotation cadence.

Either approach is going to work for me.

-Todd
