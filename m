Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199056;
	b=QTfvBFx+plSbsnDAELgu8qOZ3TgPb6KNQ+EYN0n56ystVZbHv9nO+QnU555d7AztCMQm
	 DCxL/zfueN/ErZKkbJ4EkkEJE7UDtpYIkfXNwusqU7UeNb92kv8DKijY12RVKkjJ7cKhw
	 HlIPw5jbs+e44dYPIgRettkG0DgJXku0mhUlTaeXJa9H/ijbne2YEFIM4Zr2HtDqrgNrg
	 5dEpGVG69Iqt48QZPo1YUef5+uns/NB5XZD6IcmzjlD7evUxvMN3vxmf/4FxmBJmgqTMj
	 A8oekeryb8iuwBVQGdE3dX/UsoaXxyEN8YtQiBvfR9mg4/wHYSEegRxUU8g35uLFo7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199056;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PATYgXrGxH39hnuqlZRKXiCLqca5EhMj1m1OauJMQ0Y=;
	b=X+i3jk6nL5nLNrbuaJDVYkhTxtcevuLOrIk12lU2alWfRZcPMWmQAOalJE9XJ0RI1whp
	 jd7WrQQPL/eENVTWwV9RKTjl7x+c2Y0D8xELGXXX+ONSuq5x9K7iLE7yB3T3IpY370JUy
	 8jZPMD6yFIrB6urVkTmXQS2AlpLpMPcJHeWQDkvsxjf6D8SS/Ub+G4vt2N9DGbZNzzKt4
	 s5jmIgS82oIjPav61Gsm6ZUf9MtSayjnITEleAoypnzsRgspa5789tWCvKA/dD4lW9Uot
	 i0Np5/B06j/WiuJV/D26/dRj50vX2OAMCzwzc++PcA2yY0Q3uZwLLmuSRsrsfM1ayzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=my08VMME;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75BA606A33A;
	Sun, 13 Dec 2026 21:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75BA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=my08VMME
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797199047; bh=c+GvhEdkKyyIO61IreRUeJNCPeeRFO0ukBXnVILaf/Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=my08VMMESKy4uAaTfrvjAbHXPXOMix4u06FsmyNheby77wg8727Y2uCd5Ke4DvRYG
	 SlYJPV5nDvTeQT87BpAi2Fnwpq7wI0cS9kGm/fNJJXOyzV6J2rBubFcVq1eOQt3kSO
	 hjKiRNgb6syIhsRwHJOJ3vajzsNdEEkApeGiz93sdyj26zC1icc5mBz/ykFsyw7fOE
	 JgU9iwV6/CWKbHnJa4bpw5FLQRi/+zCn8gJBEUpn6LqjKQGYNriPu4JNC6ILLOLpQR
	 TKXkDwU7lprPAdE4xxNQ3Gssez3MfdRFiEEK513Ejc9UolvWNG7aAc0DMPyMfsXjVk
	 CWngx8NbWH6OQ==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id CDB5F44C00D4;
	Sun, 13 Dec 2026 22:57:25 +0100 (CET)
Message-ID: <527e44f8-2fc6-45bb-9666-6faa4523ae0a@corp.free.fr>
Date: Sun, 13 Dec 2026 22:57:24 +0100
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
Subject: Re: [PATCH net-next v4 1/6] net/mlx5e: TC, offload RX queue mapping
 in NIC flows
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261209160921.274900-2-acassen@corp.free.fr>
 <179718368185.3136.3779714325008982948@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179718368185.3136.3779714325008982948@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/13/26 18:41, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> Is it safe to read flow->priv->channels.params.num_channels here without
> a lock?
> 
> mlx5e_setup_tc() registers the flower block with
> f->unlocked_driver_cb = true, so this path does not run under rtnl. It
> does not take priv->state_lock either.
> 
> The writer is mlx5e_switch_priv_channels(). It copies the whole struct
> under state_lock and can roll the copy back:
> 
> 	priv->channels = *new_chs;
> 	...
> 	if (preactivate) {
> 		err = preactivate(priv, context);
> 		if (err) {
> 			priv->channels = *old_chs;
> 			goto out;
> 		}
> 	}
> 
> Apart from the KCSAN data race report, the check can accept a rule against
> a channel count that never gets committed. Say ethtool -L moves from 4 to
> 16 channels and then rolls back to 4 because preactivate failed. A rule
> with queue_mapping 10 could pass the check during that window. It would
> then point at the direct TIR of an inactive channel.
> 
> The commit message covers a channel change that races with the check. It
> doesn't cover a count that is never committed. rtnl serializes ethtool
> ntuple rules against set_channels, but that doesn't apply here, and
> mlx5e_ethtool_set_channels() has no record of TC rx_queue rules.
> 
> Would doing the check under priv->state_lock, or at least annotating the
> read, keep it consistent with the committed channel state?


v5 will read netdev->real_num_rx_queues with READ_ONCE(). That annotates 
the read.

The window remains. mlx5e_num_channels_changed() raises 
real_num_rx_queues before mlx5e_update_tc_and_tx_queues() and sets it 
back when that call fails. A rule checked in between points at a channel
that does not come up. Its traffic is dropped, as when the channel of a
rule goes away. state_lock would close this window, but the count can
still drop right after the check, with the same result. The v5 notes
will cover this case.



> [Severity: Medium]
> The notes below the commit message say:
> 
>    num_channels never exceeds the maximum channel count. Any value read is
>    a valid bound for the direct TIRs.
> 
> The commit message also says "The rule always points to a valid one."
> Does the code actually guarantee this?
> 
> The range check in tc_act_can_offload_rx_queue() is the only bound on
> act->rx_queue. act_skbedit accepts any u16 queue_mapping, and
> tcf_skbedit_offload_act_setup() passes it through unchanged.
> 
> mlx5e_rx_res_get_tirn_direct() does no bounds check of its own:
> 
> 	return mlx5e_tir_get_tirn(&res->channels[ix].direct_tir);
> 
> and res->channels has only max_nch entries:
> 
> 	res->channels = kvzalloc_objs(*res->channels, res->max_nch);
> 
> The bound comes from a plain lockless load of a u16. The whole-struct copy
> in mlx5e_switch_priv_channels() writes that u16. Such a copy usually
> compiles to a memcpy (rep movsb on x86 with FSRM), which doesn't promise to
> write the two bytes of num_channels atomically.
> 
> Take max_nch == 256 (MLX5E_MAX_NUM_CHANNELS) and ethtool -L going from 256
> to 128 channels. A torn read could see 0x0180 (384).
> 
> Could an rx_queue in the range 256 to 383 then pass the check? If so,
> tc_act_parse_rx_queue() would read past the end of res->channels[] and
> program a garbage TIR number as the rule destination.
> 
> This depends on the compiler emitting a non-atomic write for
> num_channels. That hasn't been confirmed in generated code.
> 
> Would it help to also bound act->rx_queue by
> mlx5e_rx_res_get_max_nch(priv->rx_res) or priv->max_nch, or to do the
> check under priv->state_lock? Either would remove the reliance on a
> lockless read that is never torn.

Not in v4. v5 will check netdev->real_num_rx_queues with READ_ONCE()
instead. It is an unsigned int and no struct copy writes it. mlx5e only
sets it to a channel count, and mlx5e_attach_netdev() caps that count at
max_nch before TC can add a rule. Every value read is then a valid bound
for res->channels.



