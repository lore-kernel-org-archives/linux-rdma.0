Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465727;
	b=hpnmRMruOcrKksHMqWsDcI980Y1JkOT4LS8evhv7M6oX0Hg0CrEQX+Nbtb27WBCD6BGe
	 L7vfLN9XMR4Va6FkHaMYXN+0AyJT1+fG0HEaIM4PsA1cOP1tVPHusFwsJJcAj42s/Z1kl
	 Kwpy7St2M3UcPWkK0pwb8Pe6e+oMn2niBm0Ht6BITtvCNgHQCrN5tHlLY0x2GHSNDbZyc
	 I6bvi3Fj8TbUTaPcFeM4iWdrKbSunHMqbvwSj4EHeHyCjZZQQ5yqGS/EwFbKyBWpduIZ9
	 BOdbZOP24lyHNEWOtdLynnJwkcLJcjjt+GG0q+PixZ9doArwn6LikaSR04zfHVxL5CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465727;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H+Z+BlZKwq0c4ncoZARHmHVmqK7nN/uHijIfnF8Bs/U=;
	b=qv+74M5rTDPvMVFk1evebwdKHkNJJgvJg7KfiMsgxwJH3QKoNubi3RNVBl4/0x5hVTY0
	 bKVfL6qPtdeoy70O9Nwzn20XBwYU11dz3MXQDkV+kIWtMb/FoTY2JOpeM53KK3O2Qh85P
	 SasbHZ3mfp9NX4x5Fg/JKQ0XNSaaUliD3B+Ogn62F8yPJhDRH22f215KS9ET/WxbNqAPP
	 42zxs6crHa/ceSOiy9IArKHBG0L8rIgsF3ImZAvedovMsFnhW9mfgmRk6nG3B4WLV1NSr
	 /ovtXeKoPN2MxoQrzddwPKziW+WZe6rfSCrSm1erkV5HsIDn+D7ZWZugg2p7E5Pncgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0wqsSh2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E93606A32C;
	Thu, 17 Dec 2026 00:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0wqsSh2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8F071F01565;
	Thu, 17 Dec 2026 00:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465727;
	bh=H+Z+BlZKwq0c4ncoZARHmHVmqK7nN/uHijIfnF8Bs/U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=T0wqsSh2qK5OZStZ6G3SekkDgdwT9Lzc3Aps12vK1abeUukRoYhi0vV07ZlCvMHNA
	 E/lKvoTcB5oBEtnDFQ7IKKaXIuGdfvnQ4UAKGrF02U3cZsOUEqLGERLYEJBzhTdvNG
	 hdmr2ZqA31OglS/BBINNWlpf4B2JgWS1ScIw3PlBfFomXns5LMaJf4DhIHilXT+bxo
	 OSLQAyzglnYEg+3qH/2KXjlAeHKv3OB2dZxaF9sjLrs7q1T6xZTl+DA97UA3k21g01
	 Zz2b7xEiEILFTiLpBaNa/7KzOk4YGBrgt37NkZHTVpOkvtB7QMcoeNwmO3MQKwV9EI
	 3oYZk9PtTAYsw==
Subject: Re: [PATCH net-next v5 6/6] docs: networking: describe GTP-U TEID
 partitioning in TC queue filtering
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 00:02:05 +0000
Message-ID: <179746572519.3147.11250434692377343016@kernel.org>
In-Reply-To: <20261214180145.1290933-7-acassen@corp.free.fr>
References: <20261214180145.1290933-7-acassen@corp.free.fr>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The new GTP-U TEID section in Documentation/networking/tc-queue-
  filters.rst lists what the gtpu_teid key needs: UDP destination port…

--

docs: networking: describe GTP-U TEID partitioning in TC queue filtering

This commit documents GTP-U TEID partitioning. A masked gtpu_teid flower
match steers each block of sessions to its own RX queue. The doc also
covers the UDP port the key requires and where mlx5 offloads it. It also
notes that mlx5 drops the traffic of an RX queue_mapping filter when the
queue's channel goes away.

> diff --git a/Documentation/networking/tc-queue-filters.rst b/Documentation/networking/tc-queue-filters.rst
> index 6b417092276f6..d33148f8a8ff7 100644
> --- a/Documentation/networking/tc-queue-filters.rst
> +++ b/Documentation/networking/tc-queue-filters.rst

[ ... ]

> +  # GTP-U TEIDs whose two top bits are 01 go to queue 1
> +  tc filter add dev eth0 ingress protocol ip flower skip_sw \
> +      ip_proto udp dst_port 2152 gtpu_teid 0x40000000/0xc0000000 \
> +      action skbedit queue_mapping 1 skip_sw
> +
> +The gtpu_teid key requires UDP destination port 2152. mlx5 devices offload
> +it outside switchdev mode. Their firmware must enable flex parser profile 3.

[Severity: Low]
Should this paragraph also say that mlx5 does not check the GTP version
when it matches gtpu_teid?

In software, __skb_flow_dissect_gtpu() in net/core/flow_dissector.c fills
the TEID key only for GTPv1:

    if (!hdr || hdr->udp.dest != htons(GTP1U_PORT) ||
        (hdr->gtp.flags >> 5) != GTP_V1)
        return;

For any other version the TEID key stays 0.

In hardware, the FLOW_DISSECTOR_KEY_GTPU block of __parse_cls_flower() in
drivers/net/ethernet/mellanox/mlx5/core/en_tc.c programs only gtpu_teid:

    MLX5_SET(fte_match_set_misc3, misc_c_3, gtpu_teid,
             be32_to_cpu(match.mask->teid));
    MLX5_SET(fte_match_set_misc3, misc_v_3, gtpu_teid,
             be32_to_cpu(match.key->teid));

It does not match on the version or the flags.

Take a packet on UDP/2152 whose GTP version is not 1. mlx5 would match it
on its raw TEID bytes, while software would treat its TEID as 0. A skip_sw
rule like the example above could then steer such packets differently from
what flower's software semantics describe.

The earlier commit 7ff9a219ecc8 ("net/mlx5e: TC, match the GTP-U TEID in
NIC flows") already says "Unlike software, the card does not check the GTP
version."

Could a sentence about this be added here, next to the other mlx5 offload
limits?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214180145.1290933-1-acassen%40corp.free.fr
