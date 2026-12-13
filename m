Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200325;
	b=BjWVKHIgRU8E7ZYyABFxsbRvLqC0rlQLvSord1vBFZdiXMkDXtP1SrE18Y2oZe/qiuF7
	 rVbhBylggzBHXHqXcZqxRbD360ZvFDxFuo+7JYItb776hgrk2S07085VYcy81e5Gtd2Vf
	 bFPXO9e0HRXzWjPqD5inAuODI02RuIzstORObm8u5JZ/4V/t7DgupVpe8UQe8k+8kn98c
	 1NPyb3vHFP+tt00ukWQEONwXKDra4cqX7b9rR0chY9UJy26jERHm85XuXfPn99p4Ce5rB
	 bra/gK1hemkxsqEbtLZSIpGmUFfwoQjpSBnGBTmxyJNczrqksXW10UcgcDncsNmBcIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200325;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1Ww9LFxHpznn5jC1fs/0P6cYuOQxzqIEQ8JYEqbs2hc=;
	b=NRIeZVd2TQs+3/pZ4IDpLIOfUM2zLQSK+Wifxi/WcnuQ/CStP9ucXhSCAk5Po4ohmTxR
	 bAmXwFR19cqWX2W3Qa8vW4VXfRBK9OeQRt4WnNStOH87Z/KjyS6e7zTEJoGGyOBuj3VwH
	 qWMZolx87zdbj7xQAUGj3Jr8Iu/IVhO5yPYrIybZ6Fw2lmG4GP2Ont752SRkSi/z29s5K
	 hCZIQk9hgg6axCwCX4ZQSm4dgOm0sEMH7vVh1jE8FMFaPaDLqPmqLuQdxYxqB9ji5+IC5
	 0ce/K2rPBlGwowx8pYRnF81qNo8/HgepAK2tP9drcgaMHCEtqwEnElkM6Y74xO383rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=LxelLfsf;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CCF606A33E;
	Sun, 13 Dec 2026 22:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7CCF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=LxelLfsf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797200323; bh=c2fmWaejSgPjjDNN2cjYwQJB02jabDP4ydQcv2mCGUA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LxelLfsfGy4RExY3pbnzQZMpMgt51pD/PSEpIYwcPueFWwVaWINtcD/PtSZdSlnUY
	 WkbDwjDN4so0NHUA1H5MbLP6n6U3Opf57sTuJEzL9qsTavJ6VHiJ9g+ix5gFC3xt0/
	 uFBZNTTtuU21mFjvB8pOTMYkQ3L4YsOtGVjnfomqdnHgvYSy+33Uw96LYqVJfUn1pX
	 QIuGLyPhBvXeztBjVldc64P4Vi/MQQNsxOMJ188Rt/MzGzalrKLpOgyKgF2d/dIUON
	 juxJD1aWZ0MJhFAe35wZZ19Uha1X68aiegfDXKH6E8GE+1aQHa0mNLtkgJZY8Er5H4
	 KjBGazZ1k3fzA==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 99AFB44C0136;
	Sun, 13 Dec 2026 23:18:41 +0100 (CET)
Message-ID: <632c79b3-17bb-4dd8-84c7-629b220c1c59@corp.free.fr>
Date: Sun, 13 Dec 2026 23:18:41 +0100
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
Subject: Re: [PATCH net-next v4 6/6] docs: networking: describe GTP-U TEID
 partitioning in TC queue filtering
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261209160921.274900-7-acassen@corp.free.fr>
 <179718368764.3136.5876449174719238814@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179718368764.3136.5876449174719238814@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/13/26 18:41, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> Should this section say which hardware the example works on?
> 
> The document is driver neutral, and it already names Intel E810 for
> skbedit queue_mapping offload. ice, hns3 and octeontx2 also offload
> queue_mapping. As far as I can tell, though, only mlx5 handles
> FLOW_DISSECTOR_KEY_GTPU in this tree. The filter and the action are both
> skip_sw, so a user of one of those other drivers who copies this command
> gets an "Unsupported key used" rejection.
> 
> On mlx5 there are two more limits in __parse_cls_flower() in
> drivers/net/ethernet/mellanox/mlx5/core/en_tc.c:
> 
> 	if (mlx5e_is_eswitch_flow(flow)) {
> 		NL_SET_ERR_MSG_MOD(extack,
> 				   "Matching on GTP-U TEID is only supported in NIC flows");
> 	...
> 	if (!(MLX5_CAP_GEN(priv->mdev, flex_parser_protocols) &
> 	      MLX5_FLEX_PARSER_GTPU_TEID_ENABLED)) {
> 		NL_SET_ERR_MSG_MOD(extack,
> 				   "Matching on GTP-U TEID is not supported");
> 
> The commit "net/mlx5e: TC, match the GTP-U TEID in NIC flows" states both
> limits: "Only NIC flows take the key" and "GTP-U needs flex parser profile
> 3".
> 
> Could the document mention them too? As written, users in switchdev mode
> or without flex parser profile 3 get errors the document doesn't explain.


Yes. v5 will say that mlx5 devices offload the key outside switchdev
mode and that their firmware must enable flex parser profile 3.




> [Severity: Low]
> Isn't this off by one?
> 
> The sentence compares a channel count with a queue index. Channel counts
> start at 1, but the queue given to skbedit queue_mapping is a 0-based
> index. The mlx5 offload already treats it that way:
> tc_act_can_offload_rx_queue() rejects a rule when act->rx_queue >=
> channels.params.num_channels.
> 
> The same boundary applies on a channel change. If the count drops,
> mlx5e_rx_res_channels_deactivate() points the direct RQTs at
> res->drop_rqn. mlx5e_rx_res_channels_activate() then reactivates only
> indices ix < nch. The direct RQT for ix == nch stays on the drop RQ.
> 
> Take the example just above, with queue_mapping 1. Setting the channel
> count to 1 leaves only queue 0 active, so the filter's traffic is
> dropped. Read literally, "below the queue of a filter" means going to 0
> channels, and mlx5e_ethtool_set_channels() refuses that with -EINVAL.
> So the documented trigger can't happen for the documented example,
> while the case that does drop traffic isn't covered. A reader could
> reduce to 1 channel expecting queue 1 to keep working.
> 
> Could this say "to or below the queue index of a filter" instead? Or
> more simply, "so that the queue of a filter no longer exists"?


Right. v5 will speak of removing the channel of a queue.



> [Severity: Low]
> Is this caveat really specific to GTP-U filters?
> 
> The commit message calls it "what happens to such a filter when its queue
> goes away", and it sits right after the GTP-U paragraph. But the behaviour
> seems to come from the mlx5 skbedit queue_mapping offload in "net/mlx5e:
> TC, offload RX queue mapping in NIC flows". There, the direct RQT of an
> inactive channel points to the drop RQ, and nothing tracks the queues of
> TC rules.
> 
> That would make it apply to every mlx5 RX queue_mapping rule, whatever the
> rule matches on. Would it fit better under item 2 ("TC filter with action
> skbedit queue_mapping $rx_qid selects a receive queue")?


No, it is not. v5 will move it under item 2.



> That commit also describes a second case: "A channel change racing with
> the range check of a new rule has the same result." Should that case be
> documented here too? ethtool -L is not refused when TC rules exist, so the
> traffic loss is silent in both cases.
> 


The sentence covers it. A rule that races with the channel change points
at a channel that goes away.


