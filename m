Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844437;
	b=PEboa+cSr3shK7lgQKRVWn3XdMHtvHt3I1u0fGhu7aDnRPJ+PkDFlHyXh9Lq+WAn3Uu7
	 wu7DGoSiO2T3D4HwgAGD3BynffN1dwaGGMLx+hdAggT+cxp4wlwEYxWLMrZFLQNH9WwSO
	 0k9z1+hvlLrmj60hbRprrDvbZtYAU4p52N67yxQ7DRARRDrNEPcYHw2k9wXvW5+LzXbli
	 pJkdpUlDm9rQ0YY8sc6NVmeKMUkFF/huPa5mmF7i+D+m6juekYbgScAJLhP73leIrfN7h
	 xgiAons7wZPUmY8kZE9I5ks8a9He8dFKf5Fneg2G4bzGbeR9Su1vhMTd+oqPDnNStJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=MoCXg+VCRmERQxaVbpfG+W4fZzing3AlEORtbGG/Vno=;
	b=drq7tP1oHe//17c4OiOhEzz4Q8FV3EFVY9BMXhaxg2m5aH7d7+t1R9aVx02iINuDYhsO
	 71qOPjmdB6wRRSpVsh2ZrHYAoiCKGvRazT+i2OzHHmd0DuI4zqv/h7fjWAVmUzDeMfWkh
	 7ys32/CixXr5Zpg2K7Hkm8SjWPRFMLT8MH7HZZLXXxIpa0gmoLnznb9HDwrB1gC4lUEar
	 BVCFlRG5QQCFKZzXUvF9p5g6RX0HteiOs/zWxLqCEXvH/mDer2coWsqKO8+H39utnOr4k
	 OVHUJhd/sn1mCnxXkAZiHp2pKeBdNy9VUvOQPkYaB96WYEsNKqDTv6K2Aq70p4PwcYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WaJLr7WW;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC32060A5BD1;
	Wed,  9 Dec 2026 19:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC32060A5BD1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WaJLr7WW
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9J1OAn1664261;
	Wed, 9 Dec 2026 11:27:15 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=MoCXg+VCRmE
	RQxaVbpfG+W4fZzing3AlEORtbGG/Vno=; b=WaJLr7WWuMAk5yndRLdc9wzacMH
	b02aam7A5oNFOud3L372UDA4hVdtLhUgnCAWq1kLtrApSYS7mVzHLbTZ1xRSA225
	Ne4JzHa/phSOL3ZvavkXw2GyuR5dKbDz1ZTBID4KUA2horX7GG11jnB4G/Brjdpg
	S1vtgHqoSFHk6E73ZcaJDYMVQGZAwNN9mqEnSuMzcUHKM8OWZbqoWp7BGBP6B2X3
	RDQsKn1wHu2gyls3IzKrKUcIgPKICpsmKFYSfFKRFfO2Me6tszwPhfj66PoAgtnn
	/SiVYOpGtlcnhWYmDqsItXjsLPeUEy1ouoO5IZxj1Iy/oKVAg/sBXnPULUA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jent1237f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 09 Dec 2026 11:27:15 -0800 (PST)
Received: from localhost (2620:10d:c085:208::f) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Wed, 9 Dec
 2026 19:27:14 +0000
Date: Wed, 9 Dec 2026 11:27:13 -0800
From: Todd Freed <toddfreed@meta.com>
To: Willem de Bruijn <willemb@google.com>
CC: <netdev@vger.kernel.org>, "David S. Miller" <davem@davemloft.net>,
        Andrew
 Lunn <andrew+netdev@lunn.ch>,
        =?utf-8?B?QmrDtnJuIFTDtnBlbA==?=
	<bjorn@kernel.org>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu
	<cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter
	<donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim
	<jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky
	<leon@kernel.org>, <linux-doc@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <linux-rdma@vger.kernel.org>, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni
	<pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed
	<saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan
	<tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn
	<willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, <bpf@vger.kernel.org>,
        =?utf-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?=
	<ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        Toke
 =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
        Shuah Khan
	<shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan
	<skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu
 Baerts <matttbe@kernel.org>,
        David Ahern <dsahern@kernel.org>,
        Jonas
 =?utf-8?B?S8O2cHBlbGVy?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu
	<hangbin.liu@linux.dev>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann
	<daniel@iogearbox.net>,
        Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman
	<eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Martin KaFai
 Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song
	<yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis
	<emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>,
        John
 Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Alexandre Cassen <acassen@corp.free.fr>
Subject: Re: [PATCH net-next v4 00/13] psp: introduce socket-less associations
Message-ID: <axmrkbkP/RFd83Xq@devvm71050.cco0.facebook.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
 <willemb.1e312eb5c5e68@google.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <willemb.1e312eb5c5e68@google.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX+o6h8Z7BWX8T
 zjOKSeDBpJYmtu8fD/yLX45Tb3XySt+uycgJrvGKxZQikkd98QpxSyjyg2ytjpLAXQyyaEUWr4m
 DlyXLz748SmFtZmS6qkrlN+7ZEgIfm+2bRxPkd2y0ADr/Kf4H7xLxFyXHpyMZAM5xAFHzXmS6p7
 KuCvv7wF8xcovjPc7/GN80y66O3ZU0wImO0Ihv+hinQoST8XCJgJSlhB3QfqLNynBcbGN+g4lxW
 pmsYeQj4U2geNQ/T9tExJWa3DYYxNreW3rA5Mh9XWL2W/suZPwCqSeGPYCnQkFHBZO/9oRxbeG1
 SAlL0BQ23PNDpVtOU7dITHPo2Q4GvvXzMOj9UFj4v+Hb0e0HKnWd2CnHxfNxKfRwUXfR4JXK8uT
 YcbMBTfB7GIjwrw0JGbvzSspSaRsw7cT0iU9vFgNFWmpEAP/y33WYWfyfbEx35MwQmAe3UsXpGs
 ziMDHDTQdMgpTbTg8VA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX1wk/PaXIuHoD
 AyaXbikhNZ9K9jE3ahf/0m+0hhTiXdu5yuycNVwo9IaFxK7t0NrD4vXejePshwJjxcNHRi+Nec3
 0FRPXee166oshy4I7FFfwRbJWyxZsHA=
X-Proofpoint-ORIG-GUID: SFKLEkQEFyHN9vkcTbLTrwRP51qVfe97
X-Proofpoint-GUID: SFKLEkQEFyHN9vkcTbLTrwRP51qVfe97
X-Authority-Analysis: v=2.4 cv=Eb9d0/mC c=1 sm=1 tr=0 ts=6b19ab93 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22 a=VPQWRKBjVaYbyqFC_ngA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

On Tue, Dec 08, 2026 at 19:50, Willem de Bruijn wrote:
> In general, tc offload mirrors a software path so software and hardware
> behave the same way (e.g., for exception packets and netdevsim testing).
> This series adds a fair bit of core stack support to handle egress
> transport mode in software, yet the planned switchdev modes (ingress
> encap and tunnel mode) would be offload-only. Is the sw path here
> expected to be actually exercised, or just for testing / tc rules.

The deployment I am building for is with switchdev mode, and tunnel mode
rules in hardware, with skip_sw encap rules on the representors. The
follow-up adds offload support only for that setup. So, the sw egress
path here would be for testing only.

> On ingress encap specifically: in switchdev, a VM's transmit arrives on
> its representor's ingress, so the tx rule is encap on ingress followed
> by mirred egress redirect to the uplink. Patch 6 notes that software
> drops encap on ingress because IP routing would overwrite the dst
> carrying the PSP association, but mirred redirect bypasses IP routing
> (similar to act_tunnel_key set + mirred redirect). Could software allow
> ingress encap for that redirected path, and only drop if a packet
> continues past tc ingress into the local stack, rather than making
> ingress encap offload-only? (which also breaks the sw/hw parity which
> questions the reason for implementing sw egress support).

Yes. I had blocked encap on ingress in sw to avoid packets marked
skb->decrypted reaching the local stack. With the tunnel device that
will be substantially easier, since skb->decrypted is not set until the
tunnel device transmits to the psp device.

> On tunnel mode: skipping a virtual netdev makes sense for transport mode
> only. Once tunnel mode is added, though, there may be outer headers,
> routing and neighbor lookups, fragmentation, and MTU to handle (unless
> always fully end-to-end). Other protocols (like vxlan or geneve) pair a
> tunnel netdev with tc for this rather than doing tunnel encap in an
> offload-only tc action. How do you see tunnel mode fitting into this tc
> action, and would it make sense to work that out before settling on the
> uAPI?

I had tunnel mode as offload only, with the routing and neighbor work done in
the driver when the rule was installed. I agree that the tunnel netdev
simplifies these areas.

Ok, given the above, I am thinking about restructuring as follows,

 * Drop act_psp transport mode. There will only be tunnel mode.
 * Add a PSP tunnel netdev (ip link add DEV type psp), collect_md like vxlan or
   geneve in external mode. It builds the outer header, and routes the
   packet. Decap rules go on its ingress.
 * The psp encap action becomes like tunnel_key set. It attaches the
   association and outer addresses, and packets are then redirected to
   the tunnel device.
 * This gives tunnel mode a software path, which the offload mirrors

This series would add socket-less associations, the tc psp action, and
the software path (including encap on ingress). The following series
would add mlx5 offload, as before.

-Todd
