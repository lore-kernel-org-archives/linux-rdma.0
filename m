Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637713;
	b=MGHAiK4tlJMgpsLJH61fSVEo+bkkYz0aPvpRngJtKvOQIzVFuqypQA1ufD/mIX3VreyF
	 LOhqauz5IBjDYckPA+ZDVTNGTvpTB5B/eBaeZqIr8Mo4lslxr/XM20lCLVvhj57OYvw7R
	 EjJp82DZ5xExOgPP7We8+0Hhm6BN2GLSBLvQb9WSn7kT72CHXONb4KKjzhkWWH4SBg8a1
	 yVnFGNVwdNPBAWD1FVkhQczyU5oi153Wesbk01dCMosZ2Rmn0I57qN8SiyGDPzDd3NGLz
	 iesavqjwJMM9wMYWwM4sam/ApiTt1NCrrp1xUSA3FJO0OVnVOGcvLkjdJ0lZiTWjPLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0Qyh/CsBBUsRdAWLqj75sZnKckICOvoNSUseoO1m0Vk=;
	b=KsgSPpaAAvlQpU1j9gJz3M25TEYnUbMO75CtZYKvgx7GfDKHodRmkhgDNnpg3N03hC/F
	 NtOtrrZgx5wwU9MJOsNFoa+oeCrGnR3uyReuh/Rf/1bdrhMbUMtYaNjM4xORhVxFAF/5r
	 SvsunkFoLeQ1d3QzVXF5INUK3PsphmjK2YnGoj13lH3VhehgBrK3CEkqMJVY8fWbdstHh
	 T+G8+fb+80wyM0BPCJkId+zPeT/EClfKf8rUjPfacG9u1voaSs06KEPXqIflGJ7jbKvQh
	 AhfFJnXstkrC1BDOFUH8RPtAzfyy9f/m+CSONBsgWse4Yv2fKXksYKsq7+enFEXbKxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0CXdEny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F98F606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 23:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0CXdEny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDDA81F000D9;
	Fri, 18 Dec 2026 23:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797637712;
	bh=0Qyh/CsBBUsRdAWLqj75sZnKckICOvoNSUseoO1m0Vk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l0CXdEnybdeinHhbltJQLZKiWnQZZvirk5d/S9AfkG1XziWisbyc8IUvZ+V+FSmBm
	 jH3t+6N8PUqV7fyzEIpm+RKsR+2J1CMc+HmehkM67bkrPuB8NOSV2BEEv9EGDfELXt
	 1XjOTpfy7t91DsrFrXS5frfXI8x4gjKPnj4pbHPuISW+zEh2+Wl9Tl+8FvqTj2In3A
	 23G0ktBVD4bY3ua0qfGHNibWBg8HVHnmu0nPduEMWMWe1V3IbQd7L/zP9XE7xKTsjn
	 MIctigheBJEOuidFNnKwti/u5mnE1TbI5UqeqLZy4ksl/mr53RwYp4nM9jHvDzqpXg
	 IBXRPSf00A3Bw==
Message-ID: <sashiko-outbox-278829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 02/12] psp: add support for socket-less psp
 associations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217234735.3362754-2-toddfreed@meta.com>
References: <20261217-psp-sockless-v5-0-toddfreed@meta.com>
 <20261217234735.3362754-2-toddfreed@meta.com>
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
Date: Fri, 18 Dec 2026 23:48:32 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] psp: concurrent assoc-del returns success instead of -ENOENT
- [Low] psp: failed psp_nl_assoc_add_doit() leaves assoc on
  psd->active_assocs
--

commit 1cce623b05d53938bd3bd59d97d6bed78c2bcf9b
Author: Todd Freed <toddfreed@meta.com>

psp: add support for socket-less psp associations

This commit adds socket-less PSP Tx associations indexed by ID in an
xarray and exposes netlink commands (rx-spi-alloc, assoc-add, assoc-del,
and assoc-get) to allocate Rx SPIs and manage these Tx associations.

> diff --git a/net/psp/psp_nl.c b/net/psp/psp_nl.c
> index cdfc2d72fb390..ad22ba7ca85d0 100644
> --- a/net/psp/psp_nl.c
> +++ b/net/psp/psp_nl.c

[ ... ]

> @@ -900,6 +914,236 @@ int psp_nl_tx_assoc_doit(struct sk_buff *skb, struc=
t genl_info *info)

[ ... ]

> +int psp_nl_assoc_add_doit(struct sk_buff *skb, struct genl_info *info)
> +{

[ ... ]

> +	pas =3D psp_assoc_create(psd);
> +	if (!pas) {
> +		err =3D -ENOMEM;
> +		goto err_free_rsp;
> +	}
> +	pas->version =3D version;
> +
> +	err =3D psp_assoc_set_tx(psd, pas, &key, info->extack);
> +	if (err)
> +		goto err_put_pas;
> +	/* Off the lists of socket associations, which key rotation walks:
> +	 * the peer's key isn't affected by the rotation of the device key
> +	 */
> +	list_move_tail(&pas->assocs_list, &psd->sockless_assocs);

[Severity: Low]
Can a failed psp_assoc_set_tx() leave pas on psd->active_assocs long
enough to skew psd->stats.stales?

psp_assoc_create() links pas onto psd->active_assocs, and on error
psp_assoc_put() defers unlinking it to call_rcu() and psp_assoc_free().
Two key rotations before psp_assoc_free() runs will move pas through
psd->prev_assocs and increment psd->stats.stales.

Moving list_move_tail() before psp_assoc_set_tx() avoids exposing failed
socket-less associations to key rotation.

[ ... ]

> +int psp_nl_assoc_del_doit(struct sk_buff *skb, struct genl_info *info)
> +{
> +	struct psp_assoc *pas;
> +	struct sk_buff *rsp;
> +
> +	if (GENL_REQ_ATTR_CHECK(info, PSP_A_ASSOC_ID))
> +		return -EINVAL;
> +
> +	pas =3D psp_assoc_get_by_id(genl_info_net(info),
> +				  nla_get_u32(info->attrs[PSP_A_ASSOC_ID]));
> +	if (!pas) {
> +		NL_SET_BAD_ATTR(info->extack, info->attrs[PSP_A_ASSOC_ID]);
> +		return -ENOENT;
> +	}
> +
> +	rsp =3D psp_nl_reply_new(info);
> +	if (!rsp) {
> +		psp_assoc_put(pas);
> +		return -ENOMEM;
> +	}
> +
> +	psp_assoc_unpublish(pas);
> +	psp_assoc_put(pas);
> +
> +	return psp_nl_reply_send(rsp, info);
> +}

[Severity: Low]
Should a losing concurrent assoc-del return -ENOENT instead of success?

Because psp_nl_family sets parallel_ops and PSP_CMD_ASSOC_DEL has no
pre_doit lock, two concurrent callers can both resolve pas via
psp_assoc_get_by_id().  Since psp_assoc_unpublish() discards the
xa_cmpxchg() result, the losing caller still replies with success.

Returning bool from psp_assoc_unpublish() would let this handler free
rsp and return -ENOENT when pas was already removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-psp-sockle=
ss-v5-0-toddfreed@meta.com?part=3D2
