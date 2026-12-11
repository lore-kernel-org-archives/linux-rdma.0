Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983024;
	b=qbL9vpjiu1XJ77C+2eYX6IDF3GLtWNaUrytxaMWo95WZZBW+iJ8L5eTJNs5XW+usoxJI
	 DgIKFYQrEODLn/1P2brxl0nnDkKTnUCIWtvL/ozprtK+DrnYo3cTsKGJqVVgRxyrR5bCx
	 Nwoa+xhRcoR7T1kgXJES5CdYA0mvpkUzknZwwcOVpixuBeqUcE5g5OPRVoi6BTm2SzuAn
	 jNDGElVD4UrUzK3iPc/WC02N+1sdYym94HiNITUB27IEqYlBN+/BqqpGGEuUUPPMp4U2W
	 IkTAFymVg0+PxCvTxpJp1kppMnWkKZDD6ZORUZofd5A6PL1/cgNAy3iMTsQ9jy1SVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3eAet7oOS0pGr6dsH5Ydd4ZA2Fsz7eIdUm7u2fcyTEM=;
	b=ZoQaxctL0q40ywsDgCIVBxCe4HCYz7XjO6S2BG4geNq2uL8hRGxOAAZPU5Uhp7GrfYJP
	 U+7+m4MFY87LoP2DPtdGU/eIvJzvVSaIxoT0tJWGbiPFagDmY6xw9bqYInjvawnr+4ZUP
	 iNlc4x9UMlNvbCrnnENyvfW2pxUPuS6q+Nhxz+rh8qClVV8AmUH10sPwWVKQU0lPX+1Y/
	 1EznETboue6anzMKpXB1a8/CiEmRmNQy2f3lJuOaxAQMp6odM3yFkNUDNHD5KSNyBNeMt
	 sA9DUJUeqRTkb9MDIR7sj+uzPH6F0Sz/g7eKZo8pKWhsg7qH9LKVbVRyx78MrwanM7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bwk6F72s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B8D606A687;
	Fri, 11 Dec 2026 09:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bwk6F72s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F93D1F0092B;
	Fri, 11 Dec 2026 09:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983024;
	bh=3eAet7oOS0pGr6dsH5Ydd4ZA2Fsz7eIdUm7u2fcyTEM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Bwk6F72sAxcmmui/eCmXRMY62BVwA5yWsAWTo5vT4cL1ag/bUc0zUud3d3LSAfqXI
	 aCI1OjIOlF7MvuGqcLEnDwRcOIaMneP3vwlK26dd0p5VKkkV6kqcXkKGYZoL+jr72+
	 bpCww4nF5CGjPfFonMK6mkYNKCnoNoOqFy/dol82lVFW5CFz0EeqzRBpX4izNqd9f4
	 AjOgPPb73eDvnmijYUus/Hm/dt2Jt94FLAIvEsnIOF9uHtSVteVzOogJJEnnLuUwYi
	 1hcTSFg4tJtGHEXmQ6CKx+86NCbCZuniaRgxxM+HnOswPOg38ZyvAR/1Fa+MWsgF9A
	 O6tFsfLou8R3w==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Dragos Tatulea <dtatulea@nvidia.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, John
 Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi
 <memxor@gmail.com>, Nikolay Aleksandrov <razor@blackwall.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Donald Hunter <donald.hunter@gmail.com>,
 Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed
 <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Mark Bloch
 <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Shuah Khan
 <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>, Tao Cui
 <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
 linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v2 11/15] net/mlx5e: Receive into XDP-only
 memory providers
In-Reply-To: <dac74101-03f4-4469-a84e-0c2320e624c4@nvidia.com>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-12-bjorn@kernel.org>
 <dac74101-03f4-4469-a84e-0c2320e624c4@nvidia.com>
Date: Fri, 11 Dec 2026 10:57:01 +0100
Message-ID: <87bj6sp2c2.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Dragos!

Dragos Tatulea <dtatulea@nvidia.com> writes:

> On 04.12.26 17:27, Bj=C3=B6rn T=C3=B6pel wrote:
>> mlx5 still refuses queue restarts with an XDP program, and its page
>> pools take no provider next to XDP.
>>=20
>> Let striding RQs with a program take XDP-only providers, and accept
>> queue restarts with one, as other providers refuse XDP. Binds on the
>> cyclic RQ fail, as it would spin on a short FILL ring.
>>=20
>> While a queue has such a provider, refuse with -EBUSY:
>> - a switch to the cyclic RQ;
>> - PTP RX, TX port timestamps and HTB offload, as queue restarts clone
>>   no channel under them, so unbind would fail and binds fail with
>>   -EOPNOTSUPP;
>> - growing the RQs of a device that is down, which would fail the next
>>   open.
>>=20
>> A devlink eswitch mode change bypasses these checks, leaving the queue
>> on system pages that the socket drops.
>>=20
>> At MTU 1500, the linear RQ puts one packet per 4 KiB chunk. The
>> nonlinear RQ puts every byte in fragments, so its head reaches the
>> socket only with metadata. A bind or unbind pauses all channels
>> briefly.
>>=20
>> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
>> ---
>>=20
>> Notes (v2changes):
>>     Changes in v2:
>>     - Move the skip of the wait for posted WQEs to patch 10, and use the
>>       net/mlx5e prefix.
>>     - Let only striding RQs take XDP-only providers. The cyclic RQ posts
>>       whole bulks only, and would spin on a short FILL ring (Sashiko).
>>     - Refuse a switch from the striding RQ to the cyclic one, PTP RX, TX
>>       port timestamps and HTB offload while a queue has such a provider,
>>       and growing the RQs while the device is down (Sashiko).
>>     - The message covers the nonlinear RQ and its empty heads (Sashiko),
>>       and says what users see.
>>=20
>>  .../net/ethernet/mellanox/mlx5/core/en_main.c | 62 ++++++++++++++++++-
>>  .../net/ethernet/mellanox/mlx5/core/en_rx.c   | 10 +--
>>  2 files changed, 64 insertions(+), 8 deletions(-)
>>=20
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers=
/net/ethernet/mellanox/mlx5/core/en_main.c
>> index a76ba297c9a9..74a2ae37a587 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> @@ -1012,6 +1012,13 @@ static int mlx5e_alloc_rq(struct mlx5e_params *pa=
rams,
>>=20=20
>>  		pp_params.order     =3D pool_order;
>>  		pp_params.flags     =3D PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV;
>> +		/* Trap and PTP RQs use queue 0 too, without a program. A
>> +		 * cyclic RQ posts whole bulks only, and would spin in NAPI
>> +		 * on a short FILL ring.
>> +		 */
>> +		if (params->xdp_prog &&
>> +		    rq->wq_type =3D=3D MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ)
>> +			pp_params.flags |=3D PP_FLAG_ALLOW_XDP_ONLY_NETMEM;
>>  		pp_params.pool_size =3D pool_size;
>>  		pp_params.nid       =3D node;
>>  		pp_params.dev       =3D rq->pdev;
>> @@ -3609,6 +3616,46 @@ int mlx5e_safe_switch_params(struct mlx5e_priv *p=
riv,
>>  	bool old_first;
>>  	int err;
>>=20=20
>> +	/* An XDP-only memory provider takes a striding RQ, and the socket
>> +	 * that installed it would lose its queue without a word, also when
>> +	 * the device opens later
>> +	 */
>> +	if (priv->channels.params.rq_wq_type =3D=3D
>> +	    MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ &&
>> +	    params->rq_wq_type !=3D MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ &&
>> +	    mlx5e_has_xdp_only_mp(priv, priv->netdev->real_num_rx_queues)) {
>> +		netdev_warn(priv->netdev,
>> +			    "Cannot leave the striding RQ while a queue has an XDP-only memo=
ry provider\n");
>> +		return -EBUSY;
>> +	}
>> +
> This belongs in set_pflag_rx_striding_rq(). It will also be simpler
> there.
>
>> +	/* mlx5e_queue_mem_alloc() clones no channel while PTP is on, so the
>> +	 * provider of any queue could not go: its unbind restarts the queue
>> +	 */
>> +	if (((params->ptp_rx && !priv->channels.params.ptp_rx) ||
>> +	     (MLX5E_GET_PFLAG(params, MLX5E_PFLAG_TX_PORT_TS) &&
>> +	      !MLX5E_GET_PFLAG(&priv->channels.params,
>> +			       MLX5E_PFLAG_TX_PORT_TS))) &&
>> +	    mlx5e_has_xdp_only_mp(priv, priv->netdev->real_num_rx_queues)) {
>> +		netdev_warn(priv->netdev,
>> +			    "Cannot turn on PTP while a queue has an XDP-only memory provide=
r\n");
>> +		return -EBUSY;
>> +	}
>> +
> Do check in callers. Note that turning CQE compression on can also turn
> on ptp_rx.
>
>
>> +	/* Closed channels open no RQ that would let the provider check a
>> +	 * larger page pool, so the device would fail to open later
>> +	 */
>> +	if (!test_bit(MLX5E_STATE_OPENED, &priv->state) &&
>> +	    params->rq_wq_type =3D=3D MLX5_WQ_TYPE_LINKED_LIST_STRIDING_RQ &&
>> +	    mlx5e_mpwqe_get_log_rq_size(priv->mdev, params, NULL) >
>> +	    mlx5e_mpwqe_get_log_rq_size(priv->mdev, &priv->channels.params,
>> +					NULL) &&
>> +	    mlx5e_has_xdp_only_mp(priv, priv->netdev->real_num_rx_queues)) {
>> +		netdev_warn(priv->netdev,
>> +			    "Cannot grow the RQs while the device is down and a queue has an=
 XDP-only memory provider\n");
>> +		return -EBUSY;
>> +	}
>> +
> I'd just block ringparam changes mlx5e_ethtool_set_ringparam(). Could it
> even be pushed to core?
>
>>  	reset &=3D test_bit(MLX5E_STATE_OPENED, &priv->state);
>>  	if (!reset)
>>  		return mlx5e_switch_priv_params(priv, params, preactivate, context);
>> @@ -4166,11 +4213,21 @@ static int mlx5e_setup_tc(struct net_device *dev=
, enum tc_setup_type type,
>>  		err =3D mlx5e_setup_tc_mqprio(priv, type_data);
>>  		mutex_unlock(&priv->state_lock);
>>  		return err;
>> -	case TC_SETUP_QDISC_HTB:
>> +	case TC_SETUP_QDISC_HTB: {
>> +		struct tc_htb_qopt_offload *htb_qopt =3D type_data;
>> +
>> +		/* As for PTP, see mlx5e_safe_switch_params() */
>> +		if (htb_qopt->command =3D=3D TC_HTB_CREATE &&
>> +		    mlx5e_has_xdp_only_mp(priv, dev->real_num_rx_queues)) {
>> +			NL_SET_ERR_MSG_MOD(htb_qopt->extack,
>> +					   "Cannot offload HTB while a queue has an XDP-only memory provid=
er");
>> +			return -EBUSY;
>> +		}
> Should be in mlx5e_htb_setup_tc() in the case TC_HTB_CREATE. This way it
> is also locked properly.
>
> It would also be nice to have the `if (mlx5e_has_xdp_only_mp())
> netdev_warn/NL_SET_ERR` wrapped in a function.
>
> My LLM suggests to use dev_get_min_mp_channel_count() (not yet exported)
> instead of mlx5e_has_xdp_only_mp() because this applies to all queues
> with memory providers.

Thank you for all the input! I will try to address all of them in the
next version!


Bj=C3=B6rn
