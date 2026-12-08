Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748993;
	b=y1HdBvef2tQXsfdmXtY91ZD2HXt/tuEYFQP4qPVutwxVtln0sDTypH7TfVI+sMF58Iyu
	 rnhZQFZnuKddTifDHar6SpL9g/FK/bKAMsmO/fGPY9ViI7ZVw+7wgA28L6lgQX28CvjLe
	 sqyb32iJRxxA/cvrlHnrer2HaqyOSwYhZGex9np9tyxYrQsw9/yvlJ2sucn4liJ+uYgg/
	 M+xPKpt3xWb2s1anDAo1AjiGiGFcb0UJ6xKb4zGvNcmNWfUvy1W6DtiIeJYapEeLEB990
	 sKg895v0Bwl6TZWrBGz/j0YTu5mAkJF+/A0yRP3nxOGQPtKgfsV70BZs0I4W0iIIGXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748993;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c4ADIisWpA5hOUpYD8NbvqH8XJJzp8cTUUaibzp2wUE=;
	b=mqC4uuUWfnFR40c9WsgegD7PFBjKKufaEoub+BLSNVb1tUJ+w42JtJCMXmE2mPd43TWl
	 43narvycx/yLQhXNIuEA0ScAqwL51HYIPsInRtn9ct0KitTLdmKVW48T4HciQ7gebOrVh
	 XzhpSIf+/vILz0YhFKpQVIY7bUDqIF9NKLY6GQr+d1WVWMJQU8c0e7u+82qh2mAuhVeo+
	 0XSMQBPxSl2AxIoiwPfqZikxMmV3PO9N/t8llqFOG4Bo9w3AjpT47O5sh1UvsK6H4J/PZ
	 P43sPQITgaiKbFl3BF5w9gux2WHj96xjK1g3uy8rdU+lsdQ4pif87R32JyMuB4UxxsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9YirGQU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13370606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 16:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9YirGQU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 996BB1F0092B;
	Tue,  8 Dec 2026 16:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748992;
	bh=c4ADIisWpA5hOUpYD8NbvqH8XJJzp8cTUUaibzp2wUE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=b9YirGQUHpQJ4KvEeD/xDTT+wNiqCfS6DjY5Up6oGKRa9eBExtXnbkPnM6wt0lqmc
	 OKs7h1OSHPZnCGD/3jiC8muDuRNlXpGqVXD12Su2p5cs1p2Qecewl0MUWR8E+U+/Su
	 bOMMoxel78V256hu5uGy1MBB3qMGM3LlJEnfIOv3h+NGwPlE/652T0d87OGi+/YsY5
	 qZ1v5sfrWNKjtpx2V0AJIC6FhE3EIhQME243LMEd4N5KqY+E9i6Pax2v/gRO8nZ9kA
	 roAEXmO69p6m87/hRWkfUgMft+3lvOSu4+xUsx+MlTZrPSPJcrwP00qCS6ONTleT3D
	 LSgA+i5A4pWqA==
Message-ID: <sashiko-outbox-257113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next 2/7] RDMA/core: Allow work requests to trigger
 Completion Actions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Margolin" <mrgolin@amazon.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261208163818.18476-3-mrgolin@amazon.com>
References: <20261208163818.18476-1-mrgolin@amazon.com>
 <20261208163818.18476-3-mrgolin@amazon.com>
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
Date: Tue, 08 Dec 2026 16:56:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/core: COMP_CNTR_CREATE still requires qp_attach_comp_action
--

commit 82ad604a81a8feb6863d489c3c5e44dc06dfd324
Author: Michael Margolin <mrgolin@amazon.com>

RDMA/core: Allow work requests to trigger Completion Actions

This commit adds the UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE method and
comp_action_wr_trigger_enable driver op so work requests on QPs of a PD can
trigger completion actions, and exposes work-request trigger capabilities
through UVERBS_METHOD_QUERY_COMP_ACTION_CAPS.

> diff --git a/drivers/infiniband/core/uverbs_std_types_comp_action.c b/dri=
vers/infiniband/core/uverbs_std_types_comp_action.c
> index 1c97e785f533b..26f73845ed61d 100644
> --- a/drivers/infiniband/core/uverbs_std_types_comp_action.c
> +++ b/drivers/infiniband/core/uverbs_std_types_comp_action.c

[ ... ]

> @@ -121,6 +123,32 @@ static int UVERBS_HANDLER(UVERBS_METHOD_COMP_CNTR_RE=
AD)(struct uverbs_attr_bundl
>  	return uverbs_copy_to(attrs, UVERBS_ATTR_COMP_CNTR_READ_RESP_VALUE, &va=
lue, sizeof(value));
>  }
> =20
> +static int UVERBS_HANDLER(UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE)(
> +	struct uverbs_attr_bundle *attrs)
> +{
> +	struct ib_comp_action *ca =3D
> +		uverbs_attr_get_obj(attrs, UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_H=
ANDLE);
> +	struct ib_pd *pd =3D
> +		uverbs_attr_get_obj(attrs, UVERBS_ATTR_COMP_ACTION_WR_TRIGGER_ENABLE_P=
D_HANDLE);
> +	int ret;
> +
> +	if (!ca->device->ops.comp_action_wr_trigger_enable)
> +		return -EOPNOTSUPP;

[Severity: Low]
Should UVERBS_METHOD_COMP_CNTR_CREATE stop unconditionally requiring
qp_attach_comp_action now that work requests can trigger completion counter=
s?

Right now it still rejects counter creation whenever qp_attach_comp_action =
is
NULL:

drivers/infiniband/core/uverbs_std_types_comp_action.c:UVERBS_HANDLER(UVERB=
S_METHOD_COMP_CNTR_CREATE)() {
    ...
	if (!ib_dev->ops.create_comp_cntr ||
	    !ib_dev->ops.destroy_comp_action ||
	    !ib_dev->ops.qp_attach_comp_action)
		return -EOPNOTSUPP;
    ...
}

A driver that implements create_comp_cntr, destroy_comp_action, and
comp_action_wr_trigger_enable without qp_attach_comp_action would fail every
counter creation with -EOPNOTSUPP, making work-request-triggered counters
unusable.

Both UVERBS_METHOD_QP_ATTACH_COMP_ACTION and
UVERBS_METHOD_COMP_ACTION_WR_TRIGGER_ENABLE already check their own op
pointers, so requiring at least one of the two (or dropping the trigger op
check from creation) would avoid blocking such drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208163818.1847=
6-1-mrgolin@amazon.com?part=3D2
