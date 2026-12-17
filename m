Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499654;
	b=jZtm4JRg2W7eSs9bJcKV8I+xHHaIUihxVGs3FlQfm9Z4DqyeLAR2MPPQikbVl8bQnRhj
	 V1MDNv6fvlInxeDiyIJnloPjGFykXPIpoFKHDKbfW59o03aIGtOyuu+1rweNj59Jybw/r
	 Xko3vYLQ6m80+FyUBRYe78Nfd7XRYB/Vbb8I77JMQ/vaPs9AKPIb/2tAlnMVP8KRUHnkd
	 1iPWJYB8vKbEP03kSj42rUx6mNvrbK45rzrT50xrQbx1/JEmaGMoAR/rqFrFvORJLQxzU
	 bTYy89XgZjLDX+lp3l76jbbHYDuew0V4ubMRZ3IYktSQGIBs43dJTxV5vu0jlS5fsGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499654;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pN8jMhl8InDi0N/0nZ1UdrRb2UDmqBM2kb6ZNPHqVKM=;
	b=sY08ItIZVOcA3nrutwuvoKvc0paXwBibQHu5Z5M+arF9JhmL2rYjV7taOsKhFb9SiL8Z
	 fs/rpiOvAfTt6TKgAVG5sPW6jJKF4L1p0DPj6EUtblZsIKO/7N3KJ/bJlZGH0epL8gXru
	 a76qD650NrRTUl/aYWXuwwd/OjxESv49/dZbPnRpvTcNDaArGUYZk40sqmv/8tHolC+M+
	 vRu5Yzvw1dCUne0gEiozlo0dq8D7SkXyBwWQ/GMX9cUX6NNFTU27EjuJ8NWJX4ngih33z
	 RUPdRSbfUtwre+2Be71B+PvvdnWuvtrVE/2IqRfCkFd7+E7s8UTh6brXWQi3gAGubVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Y5xInarI;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD40606A329;
	Thu, 17 Dec 2026 09:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD40606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=Y5xInarI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797499645; bh=So+RlECq3eCYLchaFYnyg3uVi/Xbhkx+DecVu4CCHS4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Y5xInarIYtpBGestQo3bjVWjGQkrfMFeNwSrPPhqKKlLzz3MGIyFoatZAsOCDpW5e
	 5OoHJUpjalvEQx/3caIHUyHpx6IlzaIma5IC5Y0M75XhidZJZT+71W/ioizbbZUbbK
	 XOFqUjxLlTbJyGbPD8BHhgCSVrUBvCNMcuWFS2Dv1vBaQ8yM17Ar8AEoaRqKG+Y+wW
	 ynhl1JFYl/IXIXZM7PkPMWvvczp/aSPcnUAogsgEGGiFKokHz0eLidImwDW9HuTFgT
	 CxSuwkD6zwSQ27hfGAbH7xQv57ZZB75e+3eUhLoB3K/pX2S7A5yb3EVqaZCw8XoeqE
	 K0rpHiLKpSX5Q==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id E6BB244C56ED;
	Thu, 17 Dec 2026 10:27:23 +0100 (CET)
Message-ID: <49ebff7e-3907-4866-b292-29b6f3618f3f@corp.free.fr>
Date: Thu, 17 Dec 2026 10:27:23 +0100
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
Subject: Re: [PATCH net-next v5 1/6] net/mlx5e: TC, offload RX queue mapping
 in NIC flows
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
References: <20261214180145.1290933-2-acassen@corp.free.fr>
 <179746571739.3147.17121266187633463565@kernel.org>
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179746571739.3147.17121266187633463565@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/26 1:01 AM, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Does anything keep act->rx_queue valid after this one-time check?
> 
> The check runs without rtnl or priv->state_lock, because mlx5e sets
> unlocked_driver_cb. tc_act_parse_rx_queue() then stores a fixed direct
> TIR number. mlx5e_add_offloaded_nic_rule() installs that number as a
> MLX5_FLOW_DESTINATION_TYPE_TIR destination, and nothing re-targets it
> later.
> 
> A later shrink with ethtool -L <dev> combined M, where M <= rx_queue,
> seems to succeed. mlx5e_ethtool_set_channels() refuses channel changes
> when HTB or MQPRIO channel mode depend on the channel layout. It has no
> equivalent check for TC rx_queue rules. ethtool_check_max_channel() in
> the core only knows about rxnfc and rxfh users.
> 
> mlx5e_rx_res_channels_deactivate() points every direct RQT at drop_rqn.
> mlx5e_rx_res_channels_activate() then only re-points the remaining
> channels:
> 
> 	for (ix = 0; ix < nch; ix++)
> 		mlx5e_rx_res_channel_activate_direct(res, chs, ix);
> 
> That leaves the rule's TIR on the drop RQ.
> 
> There is also a window between the check and the install.
> mlx5e_num_channels_changed() raises real_num_rx_queues with
> netif_set_real_num_rx_queues(netdev, count). If
> mlx5e_update_tc_and_tx_queues() then fails, it rolls the value back to
> old_num_rxqs. A concurrent flower add can pass this check during that
> window with rx_queue between the old and new counts.
> 
> Other users of the same direct TIRs are protected. ethtool ntuple
> validate_flow() checks priv->channels.params.num_channels, and the
> ethtool core will not shrink channels below a referenced ring. aRFS
> re-targets its rules with mlx5_modify_rule_destination().
> 
> Software skbedit with an out-of-range rx queue does not drop the
> packet, so the offloaded behaviour also differs from the software path.
> 
> The commit message says:
> 
>    "Removing the channel of a rule drops its traffic until the channel
>    returns. ethtool refuses such a change for its own rules, not for TC
>    rules."
> 
> Could mlx5e_ethtool_set_channels() refuse the shrink while a TC rx_queue
> rule references a channel that would be removed, as it already does for
> HTB and MQPRIO? Alternatively, could these rules be re-targeted the way
> aRFS rules are?


Not in this series, as on v3. The commit message and the
documentation describe the drop. ice behaves the same. Tracking the
queues of TC rules would help every driver that offloads queue mapping.
That is a separate change.

There is no software path to differ from. On receive, act_skbedit only
takes queue_mapping with skip_sw.


> [Severity: Medium]
> Can this index past the end of priv->rx_res->channels[]?
> 
> The range check in tc_act_can_offload_rx_queue() reads
> netdev->real_num_rx_queues. This line reads priv->rx_res separately.
> mlx5e_rx_res_get_tirn_direct() has no bounds check against
> res->max_nch:
> 
> 	return mlx5e_tir_get_tirn(&res->channels[ix].direct_tir);
> 
> TC flower adds run without RTNL. The only guard against detach is the
> unlocked netif_device_present() check in mlx5e_setup_tc_block_cb(), and
> it runs before the add starts.
> 
> A devlink reload or suspend/resume can run at the same time. In that
> case mlx5e_cleanup_nic_rx() does the following without changing
> real_num_rx_queues:
> 
> 	mlx5e_rx_res_destroy(priv->rx_res);
> 	priv->rx_res = NULL;
> 
> mlx5e_attach_netdev() then recomputes max_nch ("max number of channels
> may have changed"). It creates the new rx_res with that size, which can
> be smaller.
> 
> For example, the check could pass against an old real_num_rx_queues of
> 64. Then a re-attach could set max_nch to 32 before this parse runs. In
> that case res->channels[50] is read past the end of the array, and the
> value goes into a firmware flow rule as a TIR number. If the parse runs
> while the device is detached, priv->rx_res is NULL.
> 
> The commit message says:
> 
>    "real_num_rx_queues never exceeds the number of direct TIRs."
> 
> That holds at any single instant. It does not hold across these two
> separate reads if rx_res is re-created between them.
> 
> The window is narrow. The TC thread would have to be preempted across a
> full detach and attach between can_offload() and parse_action(). The
> hairpin path in en_tc.c also reads priv->rx_res without a lock, so the
> race between unlocked adds and detach is not new. This patch adds an
> indexed access that can go out of bounds, which the existing code did
> not have.
> 
> Would it make sense to bound the index against the rx_res that is
> actually being indexed, or to take one snapshot for both the check and
> the lookup?
No... rx_res cannot change while TC adds a rule:

. Driver unload and devlink reload call unregister_netdev() before the
   detach. It unbinds the TC block and waits for a running add.
. An eswitch mode change is refused while an add runs. An add is refused
   while the mode changes. (code in mlx5_esw_hold())


