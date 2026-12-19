Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660629;
	b=bi3uveJrcsKczsO9Hhevz9MbpXIc6N794EqFPas0heEt25NBke/DWzrpkefF+juPhKU9
	 PRufrbw1k81ZWnUbn3WMusgL4tPqJQhtcnsYY6WdS40dyMHNOE1af1k2e1c02LuH8LrQb
	 jZsXpN0pHnlnhO2jtgOTOoKpin5lVLh+99CgB+F5uZmRiFmIVllwHMBGNLiMNThBOZ12f
	 sK0fv50aMTjKw7/upNc3H/3T4H55aojEZmTMvxgLqBo43kA7fraisuYPoeOwjU+MAstmk
	 x1gBca3YWcK3jvphrwcC5qdOE7jZNLm4vabFDzNB/LqE/HZfXwBDCdfhJ40woqzdb+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SlcTw/oG6fS/05WQH++6eoen1oe1MS+OOdD4rQPYUJs=;
	b=j6JBtiMs/NF+WuRnGA9jrSP8uxXUXN0t+9w9o54ZzwdvqXrVDxFr/ddUsqy2TCHHR8fx
	 nBoGjPOWu1oVZ0XsvzI+Iu8fExGR3Pgy9idQLv+bmBocvphamFr7820Jz6yQh7CzU9Sfl
	 MMduQy5HdEnlpnF7Vhp41nDo6alK0hY/ehq2ioF8BCIplhO1ywoU4IbVZ01PV1B8jTUVx
	 qK8pz84ukQ+4fLDwivdj5YjR0NaijSLc15tYaoe7pWvwSECZ3HmHqU60EBxfvUNzYful7
	 35flDfeTvwbNGolPhdn1vJoW8TRhUFuX+749EGTATUlilfQhLBTPmz6BdTPM/dyshmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egvoMxxM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F336E606A32D;
	Sat, 19 Dec 2026 06:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egvoMxxM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BC671F000D9;
	Sat, 19 Dec 2026 06:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797660628;
	bh=SlcTw/oG6fS/05WQH++6eoen1oe1MS+OOdD4rQPYUJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=egvoMxxM9BWh7kTRC26lelP/wgS1uzl5JfFYyJkE7RGbTTpyBG+qZmV26+/CIzzna
	 AufxhUcL52hA/ivw6r5473w5TpFH6DEhwHuM5E3PIcGNOJU/3yxxrXEinkjltPG82g
	 y2pSNes5N4ABmxSRB8YdcAvsQDyaVq5n1aqh6O0gue0ovRwlli0O87997m8WiA8WSe
	 FCtCB1q7GWU67kNxUPXI0tT1iGd6L4r17Tz2fP4GYF7zeH+csvdIEninDI8SMotHIK
	 5P2ch5PPc9Kzy8+Y40G215PATXJ1wQWy9FT8CUkIRdzL2bdTkXU8UXYlEU8u3w2xQk
	 Ay9jPs3Znuj8A==
Message-ID: <sashiko-outbox-279084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: kTLS, Prevent RX offload from using
 removed channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: bpf@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261218060934.2262413-1-tariqt@nvidia.com>
References: <20261218060934.2262413-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 06:10:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5e: missing memory ordering in
  mlx5e_ktls_rx_get_channel()
--

commit b0cfd6fc07c32fa42c7aa02864a61d32a9a989e2
Author: Tariq Toukan <tariqt@nvidia.com>

net/mlx5e: kTLS, Prevent RX offload from using removed channels

This commit rejects kTLS RX offload setup when a socket's RX queue exceeds
the current channel count, looks up the channel under RCU, and blocks
channel count reductions while kTLS RX offload contexts exist.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c b=
/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
> index bca45679e2016..a4ef4143bd8c7 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_rx.c
> @@ -630,6 +630,21 @@ static int mlx5e_ktls_sk_get_rxq(struct sock *sk)
>  	return rxq;
>  }
> =20
> +/* Call under rcu_read_lock(): the channels are replaced or freed only
> + * after MLX5E_STATE_CHANNELS_ACTIVE is cleared and RCU is synchronized.
> + */
> +static struct mlx5e_channel *mlx5e_ktls_rx_get_channel(struct mlx5e_priv=
 *priv,
> +						       u32 rxq)
> +{
> +	if (!test_bit(MLX5E_STATE_CHANNELS_ACTIVE, &priv->state))
> +		return NULL;
> +
> +	if (unlikely(rxq >=3D priv->channels.num))
> +		return NULL;
> +
> +	return priv->channels.c[rxq];
> +}

[Severity: Medium]
Can mlx5e_ktls_rx_get_channel() dereference a stale or freed
priv->channels.c on weakly-ordered architectures?

test_bit() is a relaxed load with no acquire semantics, and
priv->channels.num and priv->channels.c are plain loads with only a control
dependency on priv->state.  On the writer side, mlx5e_switch_priv_channels()
overwrites priv->channels with a plain struct copy, and
mlx5e_activate_priv_channels() publishes it with an unordered set_bit().

CPU0                              CPU1
mlx5e_switch_priv_channels()
  priv->channels =3D *new_chs
  mlx5e_close_channels(old_chs)
                                  mlx5e_ktls_rx_get_channel()
                                    speculative load of old channels.c
  mlx5e_activate_priv_channels()
    set_bit(MLX5E_STATE_CHANNELS_ACTIVE, ...)
                                    test_bit(MLX5E_STATE_CHANNELS_ACTIVE, .=
..)
                                    load new priv->channels.num
                                    priv->channels.c[rxq] <-- use-after-free

On arm64, powerpc, or riscv, CPU1 can speculatively load the old
priv->channels.c before observing MLX5E_STATE_CHANNELS_ACTIVE, then pass
the bounds check against the larger new priv->channels.num and read out of
bounds or from freed memory.  Pairing an explicit release barrier before
setting MLX5E_STATE_CHANNELS_ACTIVE with test_bit_acquire() (or smp_rmb())
and READ_ONCE() on the reader would close this.

The plain priv->channels =3D *new_chs assignment also creates a data race
with the lockless reads of priv->channels.num and priv->channels.c.
Similarly, the READ_ONCE(priv->channels.num) check in mlx5e_ktls_add_rx()
lacks acquire ordering before indexing priv->channel_stats[rxq], unlike
mlx5e_stats_nch_read().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218060934.2262=
413-1-tariqt@nvidia.com?part=3D1
