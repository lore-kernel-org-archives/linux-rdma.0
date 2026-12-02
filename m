Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236210;
	b=K/0h65Cb6Vl2v+uooBLgLyiZ1saP4hFn8X3cxr1Adh49itkSXg0m1pYXqH+ImpaDDVzD
	 YoIpdn37tIS6qRhfBs5/HqTHqSiK6c8Ap2rGigyEITcSHQaW1eEK9Dbra/qm79oD0AVeI
	 Bl8r9lQU4L0ShaWrqSi0phXBUX5BQPQ6Juv8c/bJ2Qnl8BTmH/KQomg56ePhqYRh3oEpg
	 B6JZOGSrmUxGinWKXFUD9gfJn2P7Xvt2WkYTX00AiU3NAAvh0RBLYkyqqjj7KnHp1OR+B
	 u124AXiinPIV8Zy7qjooZPcpGxpQnkkdvN0IlR44SCyhoasSqkk7c9CPHU6mTRB7nzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
	b=tR26FRh+fNdL27b+VEmFxJCP8K+VhSHkA/btyI6NcYvHu6pJWSjODw9RGbbj7V+IgaOH
	 MPa8z3FBHuRBCQ16BefhMcaBhsfpedIWO9bKNGthJ7HdtTe9yVNmt1C4vXuc1fznKtuQQ
	 zZYN6umhYPBgfN+qrP+PlHiQPSGSZ5txn2bqp2zx85bC7zZzBJ0X9VhLpZC/F8297Adan
	 vCs1ZU4pdHI7ejwxvsfBrIBoqBeLQ06Gb9/naS7RGPtTYICzsCQJDFFpTgohjS8husqG0
	 EMMtw/Snh4F55PbIBBMWI/v2Cb8kO46DlpX3qcCkpyuvEbgTW8y1l1sfBLuM8ABZ95g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C24E606A6BC
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 18:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C24E606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FmziJgxN
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I6ACs1901384
	for <linux-rdma@vger.kernel.org>; Wed, 2 Dec 2026 10:30:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=GMQzdwE1v37
	3nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=; b=FmziJgxNLdiqtTWRfr8wQxHhHUL
	gMX1N/AYm+J9DEUXVZo584pj4bQ69g8dAhs3yYIDXEzey5DgrzwWiLRk8LAIojOK
	Shp8DOhvMccvOW7g50PolwhcSDdNYI2awG0RIVNeC27fvI+8+RpwUAUBRGghYV3H
	2iSuIRYRjC5YyQf0+Y6gGhrU12wQO9Ih9RDWw2QygtHXOQiMc3s56VWi8eXjwCpS
	VfGTnuCiFFnSSiIvqiJbtvkHbt5yahfTEXNK7psY3tJdTAPJIo7gvNSYKyyNgq1E
	75nOjexaNeJRqpxffdD4SZiT5kT762/azMILArhoxsYlS+7aIIvRCxDiuNA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1cgt50m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 10:30:08 -0800 (PST)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so9223930a91.3
        for <linux-rdma@vger.kernel.org>; Wed, 02 Dec 2026 10:30:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796236207; cv=none;
        d=google.com; s=arc-20260327;
        b=ExFI+LZbMI6CDN3x4QevnPnS00EEua0nn+DK/labeLB3KAyzTY9/Ah0bXbeB/HOzmg
         Yl4W98seSrsGbn+L6wHow7tqAA7RDLrwAcJ+G452O57nGHd2fzyxlqwZH4JS9+wHVsxp
         7VjBFsYoQRSRU3U5auqzSB+FQKRuAdThVc04ekLo9hSH2oELNTXgFyIl72ed2NVWTZsA
         /+ldhXqWN1zyMGBjDvyjJK4UdpLe7ZQk9/kJvWEMt5FbeZ62r52YxGY2d2uN4Nlzd7Zg
         YlOCTlOxPUPVGZhGgvSBvu4BdEaxi+ivWM+1yMgjaBUw+wokIRzAHOdg0/ZR0aWOcqQQ
         okOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        fh=86is1TKev9MPDgd5XaQn/d6OYdIVUWugaad4o7sZobg=;
        b=EI8e2yPYEBgzWU0138chMMUBOINXKYDqcpI2EsgNqZ6TDe/Dh/mlvbQnnpxA/zh9wJ
         ib5Ji1rcFMk9GSDaeUxxw4Y2CWQMOudRojHnkgpTt9eTm74nxxo4r3FHxnnstujWjuYQ
         6NCEnNSSDB5qgyfwfvRpVLZ7sUd4s7r/a6Unj9kPwr14dPZpoYA3Sv+mFqZfwsjIuWfK
         Z7Na40cWeumV0NF330PjLHju4k8OmuSEM5t10nabimuq69WDHK9BpWo5U6NtNLlQ81Ja
         9WaW/7mnvmR15FZsfD+eF/nD4lKimnc0ndWQyoN2WOTvGGk9/zv5vmIsjTkYNZuElCqB
         B9nA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796236207; x=1796841007;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GMQzdwE1v373nVidVam4jPoBbT3SWZV629FXl+Iw2sQ=;
        b=kd573gIw6/rGW55FD1HgpRc0dltiRBfLZD8brxWnr7QkN8dOf7ybVS9sjUei8jBPPx
         /QxWVi16qGyRGt1mcqbOPc2vLqhe7I4bnTCsuxClmZyFY7/XsR3uK5Z4Uhu5aSy3hjqd
         Ji3NCWbWk90R9Fvm/8veXiyLv/4c7o4txx59d8EnEka65byj5EQUKvQ/E7mPFW/VAPGt
         9rBeAfI7rq3WTT/jRRIo21agVLHj6VL1ZfLs4P+BawfPRI6IZbaP+paHm9cGkI3kF44E
         CRaiizRHX/E5SCV1kwuSPwNBkfS20JOZJaFBMewR0jxo1SyCfH5VcBKznuy6qzzmqcg9
         ZT+Q==
X-Forwarded-Encrypted: i=1; AL+hErGU2uUfFUiIs1nPNFAY2FdoDSnsf3aj59qGm9m4jjrMsZIlL7KEQFSQXKq30kWRIjiQ6zqW2AR8zO+L@vger.kernel.org
X-Gm-Message-State: APuU4Z/7F05wXFlee9ceIycTsrg98VRQHROKWAgCKM3mSxzFzukR8ct2
	wPYwm5tf6z9i1rN9SyqZIkioSbgqCS+/4hphvUQWQyVjCep+IFD8yeeaBASGyK8CIEcDeiIX27u
	XJOW/QfuBapx5GHx5s2ta61kbY50IxXXBvJsFyWXZazk5HxSXZJOee6hIchSDMyP64GpT0r8H0G
	LqDHnUX4+s5LVkhCBDtZeoIAgshQpyLtZp7np0
X-Gm-Gg: AZFdTZen4zP45OKbN9mS+pUfB2ZCgt9juhcU2HLgAzqWO6NtmQFnUDWqgedBKlY1OnC
	UsxH6Sws++yjtGBEmOezlHqE07zxBrmV7weJFM9FKPzdVm18n72IwX5ucuGOULf5j/QXjiiulXT
	l4TXlPZtKf9u7VSk0H4NBCBhQmJwoHuvpnMERTAC/Df8tuFV2IcOETeuLvYz9EDyE95lcjBVp5w
	k7cpTppMJJEHtGfV7bTFeBddI6fPPAD
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr39866686a91.56.1796236207197;
        Wed, 02 Dec 2026 10:30:07 -0800 (PST)
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id
 98e67ed59e1d1-3b41cb235d6mr39866637a91.56.1796236206648; Wed, 02 Dec 2026
 10:30:06 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-7-toddfreed@meta.com> <179591022206.3135.561641643662591036@kernel.org>
In-Reply-To: <179591022206.3135.561641643662591036@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Wed, 2 Dec 2026 10:29:54 -0800
X-Gm-Features: Aa3M54oQw4HAXTIy3XzUz6kf4Q3Nx2R7H2uEDtdK8BAaFUz-Jf9zQxH8aY2jX_o
Message-ID: <CADh2yMyEQuGuWDm4rdgciu5jmdhg7YC59Q-yrQqEyuJKVwAd8A@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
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
X-Authority-Analysis: v=2.4 cv=BtkIUoX5 c=1 sm=1 tr=0 ts=6b1063b0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=VwQbUJbxAAAA:8 a=RUGQRKH_EixZywuEZssA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX2T32o+SQzWJn
 IvGwPcT9QxOwwCyXWfEfoCKR6kdaZDYAQbTnQbmJCIii5sS18AhW9qwCHWfaKCiAnzUmRR95bOC
 UIubjPBluBOM4HGMbNbepklU1R55Xrw=
X-Proofpoint-GUID: wjcaHaGpGrTwgSImoHZthryLF5u9JcOQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX/rN0qK9Wuhn+
 Zi8m78u9CWqoFgwCwogiW2CI0IBkCiPhFAnCrcz4e2mlOXCqFGnLfWphrS3IFBh8UXgjrFQVJly
 S2EDpwB1rTlwJ9Z5GFC3kQmOfbolS5jjIYWbCzRX6k5XO+BneM8SU1HZnoe9m46dAq50WoUvJ38
 PXrNj30pyNBumfPliAvclX6BAvyXDBBDYecQTc8MA7neOWocRPA/Hhk0051/KzBKfDbj08aPhSy
 IlFqjpFRklIPiQYS70sDJ839gMjmKFlcbIay4uhFVbF3pbFw7GOHWu6t5mz1gmvlPUL4P1zuP1q
 M1GiMNmCdSAhEBqjW1tT3CgCICz7ldVIh7LrpZEY7knJ9TR+ZSiA09N2wU6IyR+86n+g+HjLTMg
 bPPedODeEi/+A2xs57fGmyYJgMZqfeeeMS4dQKyqZDBGzVxGOhrp7no1PfYqWoBF04RakUKfTZ6
 3ym3R46+NSYG3p/PDxw==
X-Proofpoint-ORIG-GUID: wjcaHaGpGrTwgSImoHZthryLF5u9JcOQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01

> [Severity: Medium]
> Can a later action in the same rule move this skb to ingress with
> skb->decrypted still set?
>
> The skb then reaches TCP with decrypted set. On a kTLS socket using
> TLS_HW RX offload:
> ...
> Would the record then count as already decrypted and authenticated by
> the NIC, so software decryption and tag verification are skipped? If so,
> plaintext chosen by whoever controls the tc rule would be accepted as
> genuine TLS record data. That plaintext could be a frame built with
> AF_PACKET or rewritten with pedit.
> ...
> A later patch in the series, Documentation/networking/psp.rst, says such
> a packet is "delivered locally with skb->decrypted still set" and calls
> this unsupported. The kernel still doesn't prevent it, and the document
> doesn't cover the kTLS impact. The code is still the same at the end of
> the series.
>
> Reaching this needs all of the following:
>
>   - CAP_NET_ADMIN in the netns.
>   - A PSP association that the netns can access.
>   - PSP hardware.
>   - A kTLS HW RX socket in the same netns.

tl;dr - before this series, if an skb that originated from the network
had skb->decrypted set, then it definitely had been decrypted by the
device.

The new psp encap action sets skb->decrypted on egress, but the skb could
later be redirected to ingress.

Thus, you could now have an skb from the network which traverses
ingress -> egress -> ingress, and is delivered locally with
skb->decrypted set, but which had not, in fact, been decrypted by the
device. I reproduced this with CX7.

Note the previous discussion about egress-to-ingress redirect, here

 * https://lore.kernel.org/netdev/20261118182729.21bcf5f5@kernel.org

In this case, the concern is not about preventing cleartext leaks onto
the network (it can't cause that), but about preventing local delivery
of unauthenticated data.

I am going to address this by adding a new patch which drops packets
redirected from egress to ingress, by mirred or bpf, when a METADATA_PSP
dst is present.

-Todd

pw-bot: cr
