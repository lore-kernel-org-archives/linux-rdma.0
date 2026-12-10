Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918111;
	b=ZEHLyW45dG94ZcsNQDX3IByhtg2FKgXfU9KV7y9ZEe/PHnPRdI5xoM63ee2G7QgxOihP
	 Sluq+wj9q1WI/XeSFUcNXvNhTFvY/ZS6reM1eIKUCCQWr61XUZ1P0aWPDwKF07iGV/mfY
	 oysbc9RMoJe8LPtKDA8h6AuyDosqGcUpitx2XeOuIlMei4eTBLOov3nf3da264K9viXh3
	 c9w1ToqafUvLy52lqld+B2V6aQ7IV1AZIvqqz4e23mi2KOpR1HRXUsKZiBhfO7WLSd7Py
	 KewQ68jrvKmsXVL1ClDTQMOXhdT6OmMv/WpHUREnYmGiaSM0ulF47VNfuk4uKqJRzMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918111;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=FQIpZgFtxBhrB74lINu/w9g2E28n68A/gZAgzg45B9U=;
	b=tYVax9x7YiGBdWd+8jBao2/HxHf9GdtXVaC2o5iHNjFeTkjjt6x2j98RgMhmTolDgQlj
	 CnXkoojV1+dsTDWHeycxC61vEI8j+Gu3p9RkJBlzPKxbNNPu9vhAX2w/R4ogGc4/fd3Tb
	 nZX1aQCjBnZDwlXF/dXTzMAz3xOb1kevYYuw61jllO7OMxM97Sw6c0TwNAAAaToEI2GAt
	 Xghf24UVHPTLRN6e4eZFjqYJ7maTnk/PUUNjTOwiMOaQAKEmk2NSwB81rZbX8SQLvztS3
	 zjn44yFQs/7IFAu/k7dTe32M61Ozz3LB57fkulq7bR98puz3ZFAd5ZTuq1rnEFUtzFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=M6jiC65X;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE31606A31D;
	Thu, 10 Dec 2026 15:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=M6jiC65X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796918102; bh=C/RQ09cHtRsSzY7BqrmPa76+1s5wlphRg/iR4mJY9nY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=M6jiC65XINtDEKDGOBGHvR8x9Erh87H+WMHBoPek2Mg09hCaPTfUt63jC0D7Lx5/Q
	 6IRPuAFs8Ay4Y5PFPGiTPClgeQBKh0m0d5DsWlvKsQCwHW0a/Y/tqHKBhpQInzV0Qj
	 nQtA/KvL4G+oT1yTy4aY7sfHc17UtYVyhIixNiH78hITQf3I4RAJhFHVs1FBgpvMKe
	 47qW3z6tz8s6pNRF65Hl4G6fkINc5RMIV1Xscn+9XMq1Gs+Jf0VVhQJCEcK588RpG7
	 8vFmSs46z3zl8ECC55vO/ylh18BrwKasjItSCBkld3OrywiZCSBQXxgFyKoPruGmBc
	 sBhz2l9yf8EAw==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 5279B44C0278;
	Thu, 10 Dec 2026 16:55:00 +0100 (CET)
Message-ID: <58e2c6e0-570f-4e1e-97ce-0497f2c5c8a9@corp.free.fr>
Date: Thu, 10 Dec 2026 16:54:59 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v4 0/6] tc flower: tunnel key partitioning for RX
 queue steering
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Jianbo Liu <jianbol@nvidia.com>, Donald Hunter <donald.hunter@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>
References: <20261209160921.274900-1-acassen@corp.free.fr>
 <615eb1aa-5ee9-4c80-b4d1-0ce5a2b1c856@kernel.org>
 <86427485-3b36-4a81-9e37-eac2253455e2@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <86427485-3b36-4a81-9e37-eac2253455e2@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello Matt,

On 12/10/26 10:03, Matthieu Baerts wrote:
> ============================== 8< ==============================
> + tc filter add dev veth1 ingress protocol ip pref 1 handle 101 flower skip_hw ip_proto udp dst_port 2152 gtpu_teid 256/0xf00 action drop
> + tc filter show dev veth1 ingress pref 1
> filter protocol ip flower chain 0
> filter protocol ip flower chain 0 handle 0x65
>    eth_type ipv4
>    ip_proto udp
>    dst_port 2152
>    skip_hw
>    not_in_hw
>          action order 1: gact action drop
>           random type none pass val 0
>           index 1 ref 1 bind 1
> ============================== 8< ==============================
> 
> => So the "tc filter show dev $h2 ingress pref 1" doesn't show anything
> matching "gtpu_teid 256/0xf00"

I think the test skips because the CI kernel does not have Todd's 
patchset, while the CI tc has it. PSP v4 is in changes-requested, and 
all the CI branches with my v4 were built without it, up to 
net-next-2026-12-10--09-00.

Here is a repo with both sets of iproute2 patches, conflicts resolved:

Just created a repo with both sets of iproute2 patches with conflicts 
resolved:

https://github.com/acassen/iproute2-next/tree/flower-gtpu-teid-v2-psp


my patches alone are here:

https://lore.kernel.org/netdev/20261209160948.275391-1-acassen@corp.free.fr/

Tell me if I can do something else.

Alex
