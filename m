Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770161;
	b=a58xZD/xDrGW7rA06iCWkSTCL3XbuJMU1wfEXjMN+ANCzeWGOk44QqVQTW0QsggAib95
	 LwQkRnC4IVEUSOWF+NtWtEkO+nmtElqhGqlha5CkXUWXvTeF1o/CZp3qj/l/oIvrX6Cei
	 0hb1HzLJ/lrhHkNs9JnJXv2yXlJga2+p46AQEEZLMwiQgz9Lf1EUu+F+U2I3KS1I/lP/L
	 UrmuPLjwpM8h+Yq0Vs4/LuFHDMS7m2ob56D7UKIw5XrgiEtZL/6tZl1D9BUrSTt4zFCP2
	 UXmwCpcKJ2ktLejmTr23HKjhS4c/iTKOltfwKGSaRiKb4yWcNHzfFy7YrUc/jw+d9eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kBZJHuYfhLSmxEXcVOkeT0gyNjQgT7VloWYKcmp0gpM=;
	b=WVaTY8EuaIkjFuTTo/23741Ab8EqV9dJ1kq+rag6aaAEasLfwcdB9WBgnxzAjftqV381
	 h8plA1VrvU7ltFsfrhI+Lt9mJLhZUiFuVuKUj+SLdIDpPdpjkV+aufZZWWZQk7j/gRXZ4
	 bAwI8FEhrgQfyEEs6/kS6Q+EzfPaEPrW6aVJEE5khkGCksPkeMg+e/Rg6+pUCkSj1qc7y
	 ldny32TD88XXQzLSKSXHniqmlNz5wbtVFiHnfEUt26kHYlC9qMaI2xAYhUA8AalQy6JXz
	 qzokKezMYQguDH65TxCg+OM2b1JfGezg5rvTn+qwvQhpRRARRJyn+NcZsrfGE13RNhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8joBQaH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474AD606A335;
	Tue,  8 Dec 2026 22:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8joBQaH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06351F00936;
	Tue,  8 Dec 2026 22:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770160;
	bh=kBZJHuYfhLSmxEXcVOkeT0gyNjQgT7VloWYKcmp0gpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O8joBQaHu4u//6B1uJlYkc2emmuCCvMrRUxi4X7CeDKE2SNPkiNcXaN+sLS0s61TF
	 D+GM/nUB05qJetiIRvyVNvKh7T548iYZnclQh/oh0ISqHjgrRAgK5ad+10pATNyyEQ
	 Xxc3SNSTTFm+z0mVfInqU+U5BcNsztGbgYGkp3Deljt4gaVZHdUm8GUtTovq1SzMUg
	 FuSxa5P0AE8o2s00bu7N3s1SjE4FjeH6tMuRwCjEPnMvp/E3WQRSpH/GE0RaMejNmR
	 SmUUgMRsMsrUat/XiCZfzDpBgjfp3zDgZIJRiFuhP7QtJPcBIYN/dqj2FmTMYFI137
	 l5ZjeDnw2f3cw==
Message-ID: <sashiko-outbox-257635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 04/13] psp: add support for socket-less psp
 associations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261207224731.1740952-5-toddfreed@meta.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
 <20261207224731.1740952-5-toddfreed@meta.com>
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
Date: Tue, 08 Dec 2026 22:49:20 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] psp: adding id to struct psp_assoc shifts rx.spi out of
  cacheline 0
- [Low] psp: concurrent assoc-del can return success instead of -ENOENT
- [Low] psp: psp_assoc_get_by_id() lacks locking context and put docs
- [Low] psp: failed psp_nl_assoc_add_doit() leaves assoc on
  psd->active_assocs
--

commit 7e2c81dd3d32247fc70d0475b6df6d1fae0b376f
Author: Todd Freed <toddfreed@meta.com>

psp: add support for socket-less psp associations

This commit adds socket-less PSP Tx associations managed by ID over netlink
(rx-spi-alloc, assoc-add, assoc-del, and assoc-get) so kernel users such as
tc can attach Tx associations to packets without a bound TCP socket.

> diff --git a/include/net/psp/types.h b/include/net/psp/types.h
> index f3e1fe97224e2..881e100509776 100644
> --- a/include/net/psp/types.h
> +++ b/include/net/psp/types.h

[ ... ]

> @@ -183,6 +186,7 @@ enum psp_assoc_flags {
> =20
>  struct psp_assoc {
>  	struct psp_dev *psd;
> +	u32 id;
> =20
>  	u16 dev_id;
>  	u8 generation;

[Severity: Medium]
Does placing the slow-path id field here push rx.spi out of the first
cacheline on 64-bit systems?

Previously rx.spi sat at offset 60 (end of cacheline 0), and inserting u32 =
id
at offset 8 shifts it to offset 64 (cacheline 1).  On every received PSP TCP
segment, psp_pse_matches_pas() reads version, dev_id, generation, and rx.sp=
i,
so this splits the RX hot path across two cachelines and puts rx.spi on the
same cacheline as the mutable refcnt.

Moving u32 id into the existing 4-byte hole after refcnt keeps
sizeof(struct psp_assoc) unchanged while keeping rx.spi in cacheline 0.

> diff --git a/net/psp/psp_assoc.c b/net/psp/psp_assoc.c
> new file mode 100644
> index 0000000000000..257f7885116dc
> --- /dev/null
> +++ b/net/psp/psp_assoc.c

[ ... ]

> +/**
> + * psp_assoc_get_by_id() - look up a published association
> + * @net: netns of the caller, must be the netns of the PSP device
> + * @id:  association ID
> + *
> + * Return: association with a reference taken, or NULL.
> + */
> +struct psp_assoc *psp_assoc_get_by_id(struct net *net, u32 id)
> +{
> +	struct psp_assoc *pas;
> +
> +	rcu_read_lock();
> +	pas =3D xa_load(&psp_assocs, id);
> +	if (pas && !refcount_inc_not_zero(&pas->refcnt))
> +		pas =3D NULL;
> +	rcu_read_unlock();
> +
> +	if (pas && psp_assoc_check_access(pas, net)) {
> +		psp_assoc_put(pas);
> +		pas =3D NULL;
> +	}
> +
> +	return pas;
> +}
> +EXPORT_SYMBOL_GPL(psp_assoc_get_by_id);

[Severity: Low]
Should the kernel-doc for psp_assoc_get_by_id() document its locking context
and matching release helper?

Because psp_assoc_check_access() acquires psd->lock, this exported function
may sleep and cannot be called from atomic/RCU context or while holding
psd->lock or netdev->lock.  Noting those constraints in a Context: section
and naming psp_assoc_put() for releasing the returned reference would help
future callers.

> diff --git a/net/psp/psp_nl.c b/net/psp/psp_nl.c
> index cdfc2d72fb390..ad22ba7ca85d0 100644
> --- a/net/psp/psp_nl.c
> +++ b/net/psp/psp_nl.c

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
If psp_assoc_set_tx() fails here, does the failed socket-less association
remain on psd->active_assocs until asynchronous cleanup runs?

psp_assoc_create() links pas onto psd->active_assocs, and err_put_pas drops
the last reference via call_rcu() and a workqueue after psd->lock is
released.  If two key rotations run before psp_assoc_free() unlinks pas,
psp_assocs_key_rotated() will move it through prev_assocs and spuriously
increment psd->stats.stales.

Moving list_move_tail(&pas->assocs_list, &psd->sockless_assocs) right after
psp_assoc_create() keeps failed socket-less associations off the key-rotati=
on
lists.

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
Can a losing concurrent assoc-del return success instead of -ENOENT here?

Because psp_nl_family has parallel_ops enabled and PSP_CMD_ASSOC_DEL has no
pre_doit serialization, two concurrent assoc-del requests for the same ID
(or an assoc-del racing with psp_dev_unregister()) can both resolve the same
pas via psp_assoc_get_by_id().  Only one wins the xa_cmpxchg() in
psp_assoc_unpublish(), but since psp_assoc_unpublish() returns void, the
loser still calls psp_nl_reply_send() and reports success to userspace.

Having psp_assoc_unpublish() return a bool would let psp_nl_assoc_del_doit()
free rsp, set NL_SET_BAD_ATTR(), and return -ENOENT when the association was
already unpublished.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207224731.1740=
952-1-toddfreed@meta.com?part=3D4
