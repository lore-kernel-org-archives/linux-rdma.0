Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795896876;
	b=4O+pacf+/3asaRG8pAP5F26WVw2T/IvhacCdFp1qY3I3H+57i9tKk4uLG55FixnJTe9x
	 OfQPyac4EIIshXsCP78Htksg38lbA+3ozB2uCJwO9yAYgDBc7ZBujA3G121074oZIAEit
	 8RtEXl0tAichXevIocYs7JxdLLOOVuUbkKPZ97aV9uuKyj84A2WsmiBR0qz3Touod17Om
	 huhNibWsNGrDIOsHg47pxWDURdTQGn/PeYP2tn5tBcP4FelHtw6lZnlID9QbYnrzJ2tdT
	 M18qtChP4QXrTY5bovd+BKAzl2dqLutCozkpTGTnZ+kU8/jTs/ab8taFdTIv3lUnRYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795896876;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UuYr0stUGtqO+sHNfaowKDejfAZCE+IrOSM4n6Bokl8=;
	b=ujUbi49Gypbhbf9w4rfoSDdeDQiKI3BwDRidvzLuXPW0/6x0Mb207r9pKnB65qBwz595
	 vw3p2R1Odfx9qhgU3Gbif08pcpOYOPbm4gfTnvrP8cZMbAmhQwWe+cDaUCz/4rbYtAbYd
	 x4zqy9YUoG2EfqznEj6fcEIbzbuq05M0dENSE+9VXYeIV/ICfOW/6lWYO4yrr9EdiygFn
	 7SJrG7v7NQPS5N3zKd8GnUtoPxlQ539jMtPcIcyHRJSYrqMBT0nB0U315YfEzh/WU3vIA
	 LcAiBseihv26BuC9J9nYlPLzJGdPOMlVOleaQSH0dK+rPZ07ltmK/mIZ3/rYQOWx1bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Jkq2qed0;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C41E606A31C;
	Sat, 28 Nov 2026 20:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C41E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Jkq2qed0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1795896873; bh=MKSRogMXBjnkngsy+0tJwrGNFNc0eptKuV8KT7dVh9g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Jkq2qed0e1Kdgv8XRkM8GoXrezoZYyE9gVsS92JnVxKqjKVUoKJqzuK4Tu2NyorT9
	 r+J0J7vRuH1g8ucyodTwgPMKALu6e+TJ6D7phlQDZiZaYzuxgnMBZecD57REC8Aa9R
	 8i9KytphUxpimOJoXN/7SG4yqSkPgpNbDjw9WtPMQd8MKk7b8VSLJg1Xc3bE7Rn7S0
	 RPefoK+M8ct8hCMiiE6/eqhWDwFdVD5t00ig2s/W8Isyr7L9osZ7Rhg5RAuoPVaZTU
	 7lZ3UQxTZ+xvrxDgoBpjy6FwZFQWehficLf1q4iZazbSx1ZGzdE6TLRfFzl66W663P
	 /D2hnsK2KJMbw==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 573F444C0156;
	Sat, 28 Nov 2026 21:14:31 +0100 (CET)
Message-ID: <5a36ec9d-1ac2-44fe-8320-1c0783ba257f@corp.free.fr>
Date: Sat, 28 Nov 2026 21:14:30 +0100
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
Subject: Re: [PATCH net-next v3 08/11] net/mlx5e: TC, offload RX queue mapping
 in NIC flows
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
References: <20261122213200.3207385-9-acassen@corp.free.fr>
 <179546967077.3135.3838730458941932181@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179546967077.3135.3838730458941932181@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/23/26 22:34, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> 
> Is this read of priv->channels.params.num_channels safe against a
> concurrent channel change?
> 
> The NIC flower offload path runs without RTNL, because mlx5e_setup_tc()
> sets:
> 
> 	f->unlocked_driver_cb = true;
> 
> and mlx5e_configure_flower()->parse_tc_actions() does not take
> priv->state_lock either.
> 
> Meanwhile, ethtool set_channels rewrites the whole struct in
> mlx5e_switch_priv_channels() while holding state_lock and RTNL:
> 
> 	priv->channels = *new_chs;
> 
> So a "tc filter add" that races with "ethtool -L" is a plain data race
> on num_channels, which KCSAN would report.
> 
> The commit message says:
> 
>    "Direct TIRs exist up to the maximum channel count. The rule always
>    points to a valid one."
> 
> That claim depends on this unannotated read always returning a value
> <= max_nch. This check is the only bound applied before
> tc_act_parse_rx_queue() indexes res->channels[] through
> mlx5e_rx_res_get_tirn_direct().
> 
> Would it make sense to use READ_ONCE() here, or to also check
> act->rx_queue against mlx5e_rx_res_get_max_nch(priv->rx_res)?



No... as on v2 [1]. num_channels never exceeds the maximum channel 
count. Any value read here is a valid bound for the direct TIRs.



> [Severity: Medium]
> 
> The rx_queue range check in tc_act_can_offload_rx_queue() runs only when
> the rule is added. Nothing looks at the TIR number stored here again.
> 
> What happens to this rule if the channel count is later reduced, for
> example with "ethtool -L <dev> combined N" where N <= rx_queue?
> 
> mlx5e_add_offloaded_nic_rule() installs nic_attr->rx_tirn as the FTE
> destination. When the channel becomes inactive, the RQT behind that TIR
> is redirected to the drop RQ in
> mlx5e_rx_res_channel_deactivate_direct():
> 
> 	err = mlx5e_rqt_redirect_direct(&res->channels[ix].direct_rqt, res->drop_rqn, NULL);
> 
> The hardware rule keeps matching, so all matching traffic is dropped.
> The rule is not rejected and the user is not told.
> 
> ethtool ntuple rules use the same direct TIRs, and the ethtool core
> protects them: it refuses the reduction through
> ethtool_get_max_rxnfc_channel() in net/ethtool/common.c.
> mlx5e_ethtool_set_channels() has no equivalent check for TC rules.
> 
> The commit message notes this:
> 
>    "ethtool refuses such a change for its own rules but nothing tracks
>    the queues of TC rules."
> 
> Could the driver track the highest rx_queue used by TC rules and refuse
> a channel reduction below it in mlx5e_ethtool_set_channels(), the same
> way ethtool rules are handled?


Not in this series... as on v2 [1]. The commit message and the 
documentation describe the drop. ice behaves the same. Tracking the 
queues of TC rules would help every driver that offloads queue mapping. 
That is a separate change.

[1] 
https://lore.kernel.org/netdev/9e26c923-381e-4b2f-a267-d5dcfc4cbb4f@corp.free.fr/


