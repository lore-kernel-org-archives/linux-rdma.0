Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186314;
	b=xUEZzZ4MYZVKKuh8UGf2sVRgqfJ6zFRrzMH3kjBr1kaAkBt+1YvRxFoFF/pbcFwvDwea
	 GH9ZvJPyuKiXNFzZvvAM9sys1zfvM2qI9G2aavySJQm8TQGu52a4fwX7p5SY6VidMLNzt
	 eNq0K6Zcqw/LJ4IWSYf3hY6kC/eRt4LxU2kafA9xzSg6dNL+4l9vkO1HE/ZSUE/i7r1Vs
	 mQXyMG+gA2QpyCRyv3T13dXLR5SfhKpp0L1wdvTfT1QGGc5Ski95eGbezNOSwSi9OSSKM
	 l4A7KtP9mj0+VZqPMHGzwv+uKO06lGvWSgI1HBxKSucvkBa5F/UZdAI0AGRAi1DV0BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r/5aMCTpp/cGwZi+UlDkSH2kKusI1/Y/1v4T8yC6Xok=;
	b=A4q8LvfUd9oDfkMQf6VxnQZtJknGXWqMa61fT2616nUgpcYXtwbfsJG69+TrRBkCy5iB
	 LJrcr/MGbu+eTtEm7sWBZeihePO0z+STIS/xhwyD/y7f52a3gHUNdN/jSkppW42ITklRO
	 r1H4+jVUdQ1LWH7mZayN6K7VxwhYbWw3D4jkg1oTUta3BBDbVK37mDFb3BWIbWbRQ5W4m
	 U8MXjJYhB9i7noUfynP7Bk0Q1Ve+Mi1Ph4TADoeIwU/OQl9nFpwd2SN+Ek5515FzkhLSV
	 +/p1fqpGa/kki+lE1BHc3OcBgwz5nXFX11c6iLYrFcbqgCmceYq0hUcoOiG+WGpZ6zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+kV6BDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B155606A31D
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 18:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+kV6BDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6DDE1F00936;
	Sun, 13 Dec 2026 18:25:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797186314;
	bh=r/5aMCTpp/cGwZi+UlDkSH2kKusI1/Y/1v4T8yC6Xok=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=V+kV6BDHfuS3Xqf23BVQ1eHBx6WOYFhLsrEa1uyCb6Txx2z/fiqC3P4hmDX8yuEnT
	 I3uH23YFNTxye/SyOC+x/egui/KhKEuSFjJwNLkV7mSD8TXZ557h27av3GbXA7sjS2
	 bTG8An9RG03gQ5kP79LBmR4qBPUWVwJXJLDBbSxx9mkVx5OaDX+JrdeCzN1yQzv1xJ
	 Amm0OLj9iek4sKqeGTbJwOY312Iyr94w2fhk+AKUb6HzstdylWtxZDrpR/cOPJiQ/r
	 0V6FqiPB3FVX4ARxoJyxsIypGzapgli2oQxSnX9XG05Dsz4xpRHgA1tDNz/SHzd+u3
	 uIGFGE/4ghjmQ==
Message-ID: <sashiko-outbox-267144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] RDMA/cma: Pass AF_IB private data through
 unmodified
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yoav Cohen" <yoav@nvidia.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261213181107.37439-2-yoav@nvidia.com>
References: <20261213181107.37439-1-yoav@nvidia.com>
 <20261213181107.37439-2-yoav@nvidia.com>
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
Date: Sun, 13 Dec 2026 18:25:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/cma: cma_ib_id_from_event() locks global mutex twice on
  lookup fallback
--

commit 10146187aa4a0da9ead0ef86c0965b96cacbf516
Author: Yoav Cohen <yoav@nvidia.com>

RDMA/cma: Pass AF_IB private data through unmodified

This commit skips formatting a CMA header for AF_IB connections and
falls back to an AF_IB listener lookup when the passive-side IP lookup
fails.

> diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
> index 337a49d1acf72..0c266e709b432 100644
> --- a/drivers/infiniband/core/cma.c
> +++ b/drivers/infiniband/core/cma.c

[ ... ]

> @@ -1914,6 +1897,36 @@ cma_ib_id_from_event(struct ib_cm_id *cm_id,
>  	return id_priv;
>  }
> =20
> +static struct rdma_id_private *
> +cma_ib_id_from_event(struct ib_cm_id *cm_id,
> +		     const struct ib_cm_event *ib_event,
> +		     struct cma_req_info *req,
> +		     struct net_device **net_dev)
> +{
> +	struct rdma_id_private *id_priv;
> +	int err;
> +
> +	err =3D cma_save_req_info(ib_event, req);
> +	if (err)
> +		return ERR_PTR(err);
> +
> +	*net_dev =3D cma_get_net_dev(ib_event, req);
> +	if (IS_ERR(*net_dev)) {
> +		err =3D PTR_ERR(*net_dev);
> +		*net_dev =3D NULL;
> +	} else {
> +		id_priv =3D cma_lookup_listener(cm_id, ib_event, req, net_dev);
> +		if (!IS_ERR(id_priv))
> +			return id_priv;
> +		err =3D PTR_ERR(id_priv);
> +	}
> +
> +	id_priv =3D cma_lookup_listener(cm_id, ib_event, req, net_dev);
> +	if (IS_ERR(id_priv) && err !=3D -EAFNOSUPPORT)
> +		return ERR_PTR(err);
> +	return id_priv;
> +}

[Severity: Medium]
Does calling cma_lookup_listener() twice here introduce unnecessary
contention on the global CMA lock mutex?

When cma_get_net_dev() succeeds and the first lookup fails (for example,
on an incoming request to a closed port), cma_lookup_listener() drops
lock and rcu_read_lock(), releases net_dev, and cma_ib_id_from_event()
immediately acquires both locks again for the AF_IB fallback.

Because ib_cm dispatches cma_ib_req_handler() across a per-CPU workqueue,
unmatched requests now double lock traffic on the global mutex shared by
all devices and namespaces, and repeat cma_ps_find(&init_net, ...) even
when the first pass already checked &init_net and found no bind_list.

Doing both passes under one mutex_lock(&lock) and rcu_read_lock()
section, releasing the discarded net_dev after unlocking and skipping the
fallback when the first pass already searched &init_net with a NULL
bind_list, would avoid the extra lock round-trip and XArray lookup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213181107.3743=
9-1-yoav@nvidia.com?part=3D1
