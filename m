Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501473;
	b=bw4CRdJMcvb+mZm/PGzZFwRkSebemEqzXcjL+Lsjw7g/PZmOEvLJS7fCznDeAokHqYPB
	 zqWv8/UWaB4DeeEixfnFNxVEHAUvcSVdAM/EOwb5iEcdMUHABwXLRXm9EtonPh8HU9fGC
	 54rq1iwuUSCnHOfCwp6ERD1/hTi6ZGuGQ0Ti54HdWxR3dzDvHCgLI47A+eItCWxF/b8TS
	 VfPIYOAv9PK/9PRcE6G+MrXik/lFbyHaOiQmXtUJ8Z/kXMz7eTDYQ5lgx46wPHp9kp1fA
	 DEclroafvRY8JyvSrAETFviNM4MoKg8SeqAqS9GZvIpk6vD2iyMsDP4KVuGeL3zpn/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501473;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=zTgIcQbG4nVRqI2I/7tPsIAVRx6Cb2wZtQr3X9oyPOE=;
	b=xsgupmnWNlZpuEm6dEChLuKLCh4qQvOLXV5WdRtt5UQ7dyYiCApzxwwCYFGME5/RpfFV
	 QEX7yLlLPgdI4orxpgsWn79wWsrCrutcXVZyXJRGmrdPzkl1Dcg0W/iSUJfx9GmOXvf32
	 EQfiMnmbk4MNoT/niExmPJkJ7quB75sAbLMK5kckHgHiNX5eeyoydCspZ0+ocAqShHzM7
	 Sh3EzDflKkd3EObCAecvxw9xQAQSInHzl2ldGlYhAvF96LrTX9aD1jO76gu120Jp6P0x3
	 mIkv706UYUBrPhlaxZrMNgcVGWXNmsA9CZzIZvZX/BZs2iHIRVCMTIyMWW/KKFzxVgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=UlWZE5ee;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11512606A32C;
	Thu, 17 Dec 2026 09:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11512606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=UlWZE5ee
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797501471; bh=WsZUQmaIY0eOHAxXM6y5GV4wTVBZwUy8S8NQOZF9xbg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UlWZE5eebXGw3RsDkHXvP19Ep4FnRoySLx905I6X8mHgl3LWSiwg+2pmVF8GnWj17
	 uAdoYQY5mjkU+oFcLZiHlppdBtatjX8fqAXNwyZC+qgM1A5hqfJ6q+eEusSZH4WIdv
	 adDpqvw1dStxBEhrUmOMC2nt9lZ3JCX0pNaAmFHAhnL8MFvWYvblVvTf6skaol1GWa
	 1bEnQqxDn/pez9QkB6ttALYRcdZ35e43WkvY5m336gCHzLq9aqgLMOi0+vSJkUD3sy
	 J+UfqEWWK6YiyOBcfbis//nItYskZQutbDqPlWPCBbuq6R1O0pKv7aHFYG6zD2pxzp
	 c6JlHRqUhHyVA==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id C41EB44C0EE7;
	Thu, 17 Dec 2026 10:57:49 +0100 (CET)
Message-ID: <091228b1-0ab8-4421-ae0d-7b2a9bfbe8f7@corp.free.fr>
Date: Thu, 17 Dec 2026 10:57:49 +0100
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
Subject: Re: [PATCH net-next v5 6/6] docs: networking: describe GTP-U TEID
 partitioning in TC queue filtering
Content-Language: en-US
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261214180145.1290933-7-acassen@corp.free.fr>
 <179746572519.3147.11250434692377343016@kernel.org>
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179746572519.3147.11250434692377343016@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/26 1:02 AM, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> Should this paragraph also say that mlx5 does not check the GTP version
> when it matches gtpu_teid?
> 
> In software, __skb_flow_dissect_gtpu() in net/core/flow_dissector.c fills
> the TEID key only for GTPv1:
> 
>      if (!hdr || hdr->udp.dest != htons(GTP1U_PORT) ||
>          (hdr->gtp.flags >> 5) != GTP_V1)
>          return;
> 
> For any other version the TEID key stays 0.
> 
> In hardware, the FLOW_DISSECTOR_KEY_GTPU block of __parse_cls_flower() in
> drivers/net/ethernet/mellanox/mlx5/core/en_tc.c programs only gtpu_teid:
> 
>      MLX5_SET(fte_match_set_misc3, misc_c_3, gtpu_teid,
>               be32_to_cpu(match.mask->teid));
>      MLX5_SET(fte_match_set_misc3, misc_v_3, gtpu_teid,
>               be32_to_cpu(match.key->teid));
> 
> It does not match on the version or the flags.
> 
> Take a packet on UDP/2152 whose GTP version is not 1. mlx5 would match it
> on its raw TEID bytes, while software would treat its TEID as 0. A skip_sw
> rule like the example above could then steer such packets differently from
> what flower's software semantics describe.
> 
> The earlier commit 7ff9a219ecc8 ("net/mlx5e: TC, match the GTP-U TEID in
> NIC flows") already says "Unlike software, the card does not check the GTP
> version."
> 
> Could a sentence about this be added here, next to the other mlx5 offload
> limits?


v6 removes this limit instead. mlx5e matches the GTP version next to the 
TEID (as sw does)

