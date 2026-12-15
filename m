Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352508;
	b=mJNcUvT0KB8EEBbTKLvZ/ELkC8LX82mGIdzjjjhCncTyP4BViqvB+bWmDUZPuiGjMBG+
	 nDzy0Rjl7KBs/lvaqv7WmwWsuQUa3pD0fDCUHbkcCaBYfmbAPIrlGg1SBPr2D3wpjxEfH
	 Kh8I2RUz4arbbRurwlab75aq+D8Q8tK/tusV+5n9rf3ShdziSuS+69RFyI9GBzSCUy7Ke
	 emVrB8wchPw1oYAHn3XtO9nhuiA6G1r8a5jRg5ULQ3gE7qR+MPNgszXCmvZd4ybQOpoRi
	 p/AaFwOr7Q99mGfJKbYaZwmDJLZHtbbZnJ/csG1+D3zqX7Nie3NJm5LA/fsYJ2apdqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352508;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=D+q90Xjk/6L8Mh5LmFpu3g0ApFTMlbsP/ER1dq6dR50=;
	b=P5IZSeEvbdNGj3QNluVPeIHKW8E9hhn3bpKnWxoXPwM1I9jyGhu+SLb8Vnw/AQWbxdfE
	 a7NwfnnsLErf7cKPVjVHbdtx/1DBAzL7+qZzBw3kOIyBYk/xTJzURsyOg5yH43vwJ8lqj
	 1AyAJPCSqyKRoZsY3CYdrq89/9l679i5m935zQNIrJn9G3VNBCI1hvoAf5zG53nYwLN+h
	 iigRaqRU4hAzTJ+L1PwPKU+Ko0oXa3H3nJ03pfrFpIfgY6nXN29W9l+8+suCT9fyGyyo4
	 suvMAndRUsfdGdpJTKxqdCzmyi+Q1tjBUpJKkeqMTUIAi3B3NuxlFCqUxmUPuE+5E8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=ZjiB0tvZ;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B534C606A31D;
	Tue, 15 Dec 2026 16:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B534C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=ZjiB0tvZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797352499; bh=tYeuqsPoULi3ST0TrWHorIdEfzqhdopgi+D664mCC4w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZjiB0tvZGeo7Pav8wHOpDshmfXpEWPCVitbQP5gQS4A9Wy2ZIqnWSRItfVc6bcUKX
	 IJkK2gTRAKYLlsaBFEjPZPugMlFqa9R3GRXqe7ylbdVr6Uh64ufRnTttwv6BKyVh24
	 d1VXiyKbRk7C+CAWOHfOGhcFLm2Y3oX47qIMPpGLlP/gWm0VfCHw/uUIyfnP7RdUWN
	 WB7dhq4uUgAs/UNhGRxW/9MrmeEGEjaLXoHgJNc6aoBqjtOpskBA7GH8vr0XL0ZRKW
	 xtRn3spSDQHrqmmxNTdJhGoJl3mLN+hjLvAA/jYeSdDINm3vbDtZ31Zqysf9mZ/7fQ
	 +qADECbmne2hw==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 667A144C75EE;
	Tue, 15 Dec 2026 17:34:57 +0100 (CET)
Message-ID: <b45886b1-92dd-43ac-a81f-c9256af79863@corp.free.fr>
Date: Tue, 15 Dec 2026 17:34:56 +0100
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
To: Jianbo Liu <jianbol@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Donald Hunter <donald.hunter@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261214180145.1290933-1-acassen@corp.free.fr>
 <20261214180145.1290933-2-acassen@corp.free.fr>
 <5b2842a6-1f40-406a-9c62-20678d1844df@nvidia.com>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <5b2842a6-1f40-406a-9c62-20678d1844df@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Jianbo,

On 12/15/26 10:37, Jianbo Liu wrote:
> This rejects a separate "action drop" after queue_mapping, but what if 
> "drop" is the control action of skbedit itself?
> 
>    tc filter add dev eth2 ingress protocol ip flower skip_sw \
>        ip_proto udp dst_port 2152 \
>        action skbedit queue_mapping 1 drop skip_sw
> 
> tcf_skbedit_offload_act_setup() only passes FLOW_ACTION_RX_QUEUE_MAPPING 
> to the driver, so mlx5e sees the same action for "drop" and "pipe". Can 
> we reject unsupported control actions there for RX queue mapping?


reproduced here too...

will add a new small act_skbedit patch to refuse offload unless the ctrl 
action is pipe or pass (ice, hns3 & octeontx2 get the same check).



> Zero is a valid TIR number. If FW assigns it to a direct TIR, we fall 
> through to the VLAN flow table and ignore the queue mapping.
> 
> Can we add MLX5_ATTR_FLAG_RX_QUEUE to attr->flags, set it in 
> tc_act_parse_rx_queue() and check it here instead of testing rx_tirn?

ack


-- Alexandre
