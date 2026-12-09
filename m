Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846246;
	b=McmMXqstS27HaE3lPPyc4Uq6/1gHr47AJy2+Xo0lRYoNGkrU8+G2dK9cEdELzLRT/TKw
	 QY87YoPkVwv3ZKNWiXj8pKUAQ0yorVA2qaJ4PbTijutQEyUiV1/ZuMXtkhHBILackczb0
	 Sp98TBhQxxrHd0kRsFRCYCc1RG0g7PZ0zJaVPwvgugvh4gjsQLV+x4IfYljDfK8niYukW
	 a9L1coDzahHXeqg9OjwQ5NdtTTYxnn/7Rviffcp1TlIrCGiAKZjGRrxS7Ht3JfNx0hZzM
	 r74ioqO9N3kgtvz6sDOfiZt8Q+UAWchiU4zpZkcsoaLjlqqpRXxW25szR+m9YLZpLng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846246;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=D/IrIaC/BoXzTU5k5L0HybthAkC6DYVzDw5PUo9iJKw=;
	b=TMRQEyUp1PvTYrChb6EZc6OnF/QDIqStk8uUShypHHd0QLl++CfrOV0ejFoknBX/oWgr
	 vMCNa1wIp+/JMah8RFBroILabBB7RjkMHscAYFdP2Sb0kqFw0Bn4Wok436WjnWWXifu1o
	 QIWz2NispO9NQp6MwI9oOd+bJB1u4vcyOJ7sGzPFn/219QofhqRkZdlPJCO2GNuqj4oWS
	 n/h+nuGEDbgSCq3muDrhLJpBwW6ZaFo3YSfOSP80ppQ84Xs6I400J9VBMe6sEfXpgCBLL
	 bxM2yZMq66vjOh1reE7rKa+9OZ8N6f/zdsEegtDNux6kUVkZ1GN/NosAil+py/Wu8tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT2sfj5I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06422606A325;
	Wed,  9 Dec 2026 19:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OT2sfj5I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9EE1F0092B;
	Wed,  9 Dec 2026 19:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796846245;
	bh=D/IrIaC/BoXzTU5k5L0HybthAkC6DYVzDw5PUo9iJKw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OT2sfj5IQKSqtxVBkm3HBkkFURxb5TAwAZnOCof8cTojExkv8e0hwwPbHWuagnC8e
	 pLMkN1iy6gwc8B4I/S/c11oW+wxAiuoBzYgJcwxahV2EW1JW/1YyuEJNKyijzldRDg
	 3zjgOuQ3WVtejqUAbevQOp65c5lZhb8BWwXDzW3zDqDoCpWzqHggVhaqYOhHnaXmmr
	 RJTST4RhzWr16xcj1iHZ2KjptUSGP6uFx8jO76Hl7SwCSmtSVIronT8retoB61hdii
	 +5p7etAMB5vJK3c8bugaW7zOfL254jxe4hjhLTEtHiOkKCysO7I3SLo6HTIKw4c+Wg
	 8rRpJ75p2fZlw==
Message-ID: <615eb1aa-5ee9-4c80-b4d1-0ce5a2b1c856@kernel.org>
Date: Wed, 9 Dec 2026 20:57:13 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net-next v4 0/6] tc flower: tunnel key partitioning for RX
 queue steering
Content-Language: fr
To: Alexandre Cassen <acassen@corp.free.fr>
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
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261209160921.274900-1-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alex,

On 09/12/2026 17:09, Alexandre Cassen wrote:
> RSS cant spread GTP-U traffic between a few endpoints. The outer headers
> barely vary and mlx5 does not hash the TEID. One flower rule per TEID does
> not scale.
> 
> Add a flower key for the GTP-U TEID with a mask and offload it on mlx5e
> NIC flows with skbedit queue_mapping. One rule then steers a block of
> TEIDs to an RX queue. This "TEID partitioning" supports fine-grained
> session placement. In a 5G mobile network, the UPF can place a session on
> a CPU by allocating its TEID from the right block [1]. Any scheduling
> algorithm can then pick that block.
> 
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>       ip_proto udp dst_port 2152 gtpu_teid 0x40000000/0xc0000000 \
>       action skbedit queue_mapping 1 skip_sw
> 
> The TEID key reads the packet as received, and software matches it
> too. enc_key_id keeps its meaning, the key of a decapsulated tunnel. A
> later series will add the same kind of key for the VXLAN and GENEVE VNI
> and for the GRE key. This series builds on an earlier GTP-U work [2].
> 
> Patch 1 adds queue mapping to mlx5e NIC flows. Patches 2 to 4 add the
> TEID key to the flow dissector and flower, with its test. Patch 5 offloads
> it on mlx5e NIC flows. Patch 6 documents the result.
> 
> Tested on ConnectX-7 with firmware 28.48.1000 in NIC mode. GTP-U needs
> flex parser profile 3. The selftest passes under QEMU and skips on a
> kernel or a tc without the TEID key.
> 
> Multiple AI tools were used to test this feature.
> 
> The iproute2 support is posted separately as v2.

Just applied on the CI side. But in between, the CI validated this
series with a non-patched IPRoute2 version and drop it, so:

pw-bot: new

(Please next time, in such situation, share a link to these patches, and
ping us first so someone can update IPRoute2 before the CI tries to
validate something broken on the kernel side. And ideally share a link
to a repo where your patches are on top of Todd's ones not for us to
resolve all conflicts ;) )

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

