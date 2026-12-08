Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753466;
	b=31v2AHGHcTHaKzJZcQNsFjJbe1N3KR5lPkPB2rp/ghBH+srK0K/iW4+sazTvCeFohGjK
	 OFfUBpjF1hek2tGqhVJGO5rxLeqBcovMq49+HfPloVZ5HZBLaWf+pV11kRtrwiGEgbNoD
	 SS1UZ6wdYh9YVk2UvjjFFfNEFxrHIopkGtbYr6ZKv7gggyKVpswGIDmCJWz5/yNSXtL6Q
	 jXW2R4xVucYFkNDMJHK9txiB+3o+8ETeBC6oGWB3ZbE9pUoTESZiU1oWQoSTgsw+gqAJp
	 3+aTzksNfH+t2p1z/qD6LhmKErfU5TvsjPKrfNiIFxojabqUhZzgb8zvssgFT3k/NXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RFq5lFQz/kQk4TAMffCICyXGfCoOLqi09i99U1d2Zrs=;
	b=CJ+MoV2V3QAPo9z1c7DrDZL4l6XZeo9kSGa6taP3q1XnnUWG60jJAjsEnvJe4CBgafmL
	 upg6XFnEdYGXZlWvbDaIEZw0xeE8fP4OJB7XsdYN0BFbkSblUrwDYrh2jRp341XRIQDkv
	 Wd8NGfqlS2RHb+JVsB+JKzz4794VtUQIQaEZHT3zGILkWbKysKjOThfzrvbvgKqFm+9Po
	 4m5KeochCEO1H+Ckm51rZIXajrvVLgasw6w8cRAYq4t1TZv/r6Yj65Bo1O3UzB1O/RmrM
	 GyU0rCwHVntKMnVwFzo35SruZdl9EWNbBb+cygeVPq7Bc0efNsc9XsRe2Hpfhus+LdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lC1RXmZa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41AF606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 18:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lC1RXmZa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C911F00A04;
	Tue,  8 Dec 2026 18:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753466;
	bh=RFq5lFQz/kQk4TAMffCICyXGfCoOLqi09i99U1d2Zrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lC1RXmZaU/2j3TnS7ZlMIb+WVSrXNoquenju5lF+9aVoGE4EIPWI1JcqpAykCetL9
	 08osi0SxZ8JjhEWWg7mFtVlqFWonRRLJcIqANuO45Bbw1PkJ207rFttFWzw05peO/0
	 FOj/kzC5BEpb+Wcq72vH2C/zZWmG4hz6lVC6lcdYHUV+TkhDQuDkRP4Y239/r4xB0W
	 yhNy+yzteHEAwFMgO0gAUIrAs/xQvVqGjrZVsAK6vkC2SSItaV2mXC7esJTn38dGcK
	 I9s1H1u/lmAbJbHqo0r2VStVoMtKWzs7zPN3szOciCFxXaWt/KTuqaOGfi8IREp81x
	 /SvVYMrMgBxpg==
Message-ID: <sashiko-outbox-257231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/mlx5: Expose the default Q counter set
 ID in query port
Reply-To: sashiko-reviews@lists.linux.dev
To: "Edward Srouji" <edwards@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261208-mlx5-default-q-counter-v1-1-88c73ad81690@nvidia.com>
References: <20261208-mlx5-default-q-counter-v1-1-88c73ad81690@nvidia.com>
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
Date: Tue, 08 Dec 2026 18:11:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] RDMA/mlx5: fill_q_counter_info() returns unqueried set ID in
  switchdev
- [Low] RDMA/mlx5: unlocked esw->mode TOCTOU in QUERY_PORT and
  get_counters()
--

commit 9857b712cd99e6f611f9be701da675c06afd3c28
Author: Maher Sanalla <msanalla@nvidia.com>

RDMA/mlx5: Expose the default Q counter set ID in query port

This commit reports the per-port default Q counter set ID through
MLX5_IB_METHOD_QUERY_PORT by reusing the reserved rsvd0 field in
struct mlx5_ib_uapi_query_port and adding the
MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID flag.

> diff --git a/drivers/infiniband/hw/mlx5/std_types.c b/drivers/infiniband/=
hw/mlx5/std_types.c
> index 40048a64f2a08..0986027531ce8 100644
> --- a/drivers/infiniband/hw/mlx5/std_types.c
> +++ b/drivers/infiniband/hw/mlx5/std_types.c

[ ... ]

> @@ -109,6 +110,19 @@ static int fill_multiport_info(struct mlx5_ib_dev *d=
ev, u32 port_num,
>  	return 0;
>  }
> =20
> +static void fill_q_counter_info(struct mlx5_ib_dev *dev, u32 port_num,
> +				struct mlx5_ib_uapi_query_port *info)
> +{
> +	u16 set_id;
> +
> +	set_id =3D mlx5_ib_get_counters_id(dev, port_num - 1);
> +	if (!set_id)
> +		return;
> +
> +	info->default_q_counter_set_id =3D set_id;
> +	info->flags |=3D MLX5_IB_UAPI_QUERY_PORT_DEFAULT_Q_COUNTER_SET_ID;
> +}
> +
>  static int fill_switchdev_info(struct mlx5_ib_dev *dev, u32 port_num,
>  			       struct mlx5_ib_uapi_query_port *info)
>  {

[Severity: Medium]
Can fill_q_counter_info() return an unqueried default_q_counter_set_id in
switchdev mode?

mlx5_ib_get_counters_id(dev, port_num - 1) passes port_num (always non-zero)
to get_counters():

drivers/infiniband/hw/mlx5/counters.c:get_counters() {
	if ((is_mdev_switchdev_mode(dev->mdev) &&
	     !vport_qcounters_supported(dev)) || !port_num)
		return &dev->port[0].cnts;

	return is_mdev_switchdev_mode(dev->mdev) ?
	       &dev->port[1].cnts : &dev->port[port_num - 1].cnts;
}

When vport_qcounters_supported(dev) is true in switchdev mode, this returns
dev->port[1].cnts.set_id instead of dev->port[0].cnts.set_id.

In do_get_hw_stats(), device-level hw_counters only query
dev->port[0].cnts.set_id, while switchdev representor port stats call
mlx5_ib_query_q_counters_vport() and never read dev->port[1].cnts.set_id.
DEVX QPs attached to the reported ID will not show up in hw_counters.

In addition, on VF/SF representor ports this reports a PF counter set ID ev=
en
though fill_switchdev_info() returns attributes for the remote representor
vport whose per-port hw_counters aggregate that remote vport.

[ ... ]

> @@ -183,6 +197,8 @@ static int UVERBS_HANDLER(MLX5_IB_METHOD_QUERY_PORT)(
>  			return ret;
>  	}
> =20
> +	fill_q_counter_info(dev, port_num, &info);
> +
>  	return uverbs_copy_to_struct_or_zero(attrs, MLX5_IB_ATTR_QUERY_PORT, &i=
nfo,
>  					     sizeof(info));
>  }

[Severity: Low]
Can fill_q_counter_info() return a counter set ID from a different port than
fill_multiport_info() during an eswitch mode change?

CPU0                                CPU1
MLX5_IB_METHOD_QUERY_PORT()
  mlx5_eswitch_mode(mdev)
    -> MLX5_ESWITCH_LEGACY
  fill_multiport_info(dev, port_num, ...)
                                    mlx5_devlink_eswitch_mode_set()
                                      ...
                                      esw_mode_change()
                                        esw->mode =3D MLX5_ESWITCH_OFFLOADS
  fill_q_counter_info(dev, port_num, ...)
    mlx5_ib_get_counters_id(...)
      get_counters(dev, port_num)   <-- sees switchdev, returns port[0/1]

On a multi-port VHCA device (mlx5_core_mp_enabled(mdev) true),
esw_mode_change() updates esw->mode live without removing the IB auxiliary
device, and neither mlx5_eswitch_mode() nor get_counters() serializes again=
st
it.

Because get_counters() re-reads is_mdev_switchdev_mode(dev->mdev) without
checking dev->is_rep, it can return dev->port[0].cnts or dev->port[1].cnts
instead of dev->port[port_num - 1].cnts, producing a reply whose
vport_vhca_id and default_q_counter_set_id belong to different ports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-mlx5-defau=
lt-q-counter-v1-1-88c73ad81690@nvidia.com?part=3D1
