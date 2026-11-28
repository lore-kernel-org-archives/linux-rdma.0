Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795896977;
	b=sxBsl0Nz+4CB6OwYjxn5vzz0+vBc+iX2SWxh5M18dPnHU+/cANiiJL2JyckGOdXxBq3R
	 U4pQufdOvEyja8hOI9RtpuYlF3FkPloG5e81vEI/Y78Pw/IF3yWj5HuNH0vujjj/UyrNW
	 f+dJRqsdXkjMuQNhp4MNQAebOXBrxMwby4AUDNwxhZLyQPzXgd9WVj7ZfnKuAoCYfKCJs
	 4SbNHbsZTnZStAdO5LIh+GwFiWIt55VfdRfKErWbqp7ddZyHgFDf6MapjIe2/Zdf844I9
	 HEshg5fHj1LBOgCyZzxa8REPtR0Lcgduw1/MH4kN2xRo0BmYhjTvIcq+7hg012qalZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795896977;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=/NCtGXQmLVn+PLdGDNjbFGLnYTRusH11bme70WdCG2s=;
	b=eJzk1EAgfSUPPJicBsGiWmUWsUZsxpd+tf/7/rZ1mmfUEzWAhtyWmAYEyR3wmgJqVuLm
	 gCisLjc66bcfpWSxajXkyFqBvbxCXMyQwNMApwyQ8zbz/dmxwYjD/JLW3L1nxyj25+uGy
	 9fkiQO87Tdro2Kqt1lBJ741EbrfY8InlOLGQMxCcksRZwADUE4mY4DzoKMdF3pZVIm7ry
	 s2xbN/q4gjrOWavEG4KCNsZjzZR0vpAGwx2hWGBSnyGHDG0mVymO5psewnEl/tC35//Bt
	 bhzg2lFexh8BkmmpRCsCxMOV4MXnT8xhvyQdM1p6tyWrv30AQI0pZH2wuTQS0f33jLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=hz4LxQlo;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8B6606A31C;
	Sat, 28 Nov 2026 20:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8B6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=hz4LxQlo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1795896974; bh=0B4ierBz6j1WrUKOJ+jx92/SrrlKe6ijU73vGifNuF4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=hz4LxQlomCFuBKqi9xf2fDrYoH6BKYvOre0W3he90xu0AMxnI3XwZLix2mxy8P3Dj
	 HJ0YTlWq+QBoyIALUNZCx7laHN5OKVRV237WqgTjX5dS1uLEddzC54P3jJ7JwmXnx1
	 Utnj7la+Ns1lXJmjrwm8wnZhS4TCtcHHPpxlvOxjPGLvsEv9fFu5K/zJji+2lGd2L8
	 sobgG/pYZp4vzqk8viLYFWe5ybiXsUS9Ofdt+0+OcZICGvCTdDykolgWOtmf7Qfo6u
	 aZERnQZMFXCXirl8WE3LfF5miwrt6S0eJew4+81Hbr+pz6rL/RtqE2SRxgTwJgb2Ff
	 1AQaOY+sNSZMg==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 16CC244C026E;
	Sat, 28 Nov 2026 21:16:13 +0100 (CET)
Message-ID: <0739630a-8845-4b55-bee1-22b2045f2aec@corp.free.fr>
Date: Sat, 28 Nov 2026 21:16:12 +0100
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
Subject: Re: [PATCH net-next v3 09/11] net/mlx5e: TC, reject tunnel keys
 without a tunnel device
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, michael.chan@broadcom.com,
 pavan.chebbi@broadcom.com, bharat@chelsio.com, donald.hunter@gmail.com,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 dsahern@kernel.org, idosch@nvidia.com, shuah@kernel.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oss-drivers@corigine.com
References: <20261122213200.3207385-10-acassen@corp.free.fr>
 <179546967317.3135.11320901240553136005@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179546967317.3135.11320901240553136005@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/23/26 22:34, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> Is this extack message accurate for NIC mode flows?
> 
> In NIC mode the filter_dev passed down is always the mlx5e netdev itself:
> 
> mlx5e_setup_tc_cls_flower()
>      return mlx5e_configure_flower(priv->netdev, priv, cls_flower,
>                                    flags);
> 
> The only indirect block registration in mlx5 is the
> flow_indr_dev_register() call in mlx5e_rep_tc_netdevice_event_register(),
> and only the uplink representor init path calls it. So tunnel filter_devs
> only exist in switchdev mode.
> 
> In NIC mode, a rule such as "tc filter add dev <mlx5 netdev> ingress
> flower skip_sw enc_dst_ip ..." takes this path:
> 
> mlx5e_setup_tc_cls_flower()->mlx5e_configure_flower()->mlx5e_tc_add_flow()
>      ->mlx5e_add_nic_flow()->parse_cls_flower()->__parse_cls_flower()
> 
> The rule is still rejected with -EOPNOTSUPP. However, the message tells
> the user to use a tunnel device, and a rule added on a vxlan or gretap
> device would never reach mlx5 in NIC mode.
> 
> The follow-up patch "net/mlx5e: TC, match the tunnel key without a tunnel
> device" changes this string to "Tunnel keys other than enc_key_id require
> a tunnel device". Wouldn't that wording mislead NIC mode users in the
> same way for the remaining enc_* keys?
> 
> Could the message say that these keys need switchdev mode and a tunnel
> device, or use a different message for NIC flows?

No. The message holds in both modes. mlx5 only takes these keys on a 
tunnel device. The message doesnt promise that a rule there is 
offloaded. In NIC mode none is.
