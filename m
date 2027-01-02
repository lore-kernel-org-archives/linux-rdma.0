Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873386;
	b=wxXp140i1fgoJ1SJ5riGJDhQRmU82BUhKtvGr31oATaqxjF3XeVKCR5w9xs+DpKHBw6V
	 TmGHP27Yub4PdRjcaHGdS5zyxm1WGIV5sXXPoMRem5MHqwQIWjuJoOWOFfun3Y3Nrq94e
	 OWn7ckQDGyUzeMyz5vrbR2LtJkZSLDCDj0ymwEnuyT2uFvuFbQTbfK6nhYZQxi4XDcb0x
	 sezJ67C2WdNhHnfv/wPOeI7Yitedj+byISby5v62WP/ycDlzsg0L0N4GlQkt1Jwjefrln
	 /+2vp5N1mB3atAvXDXhPZsfPA742siYrBUY/AfnTljdWy6Sy2/mUZa99PkBM4apR1Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873386;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BGrXRqxkYy2lfm/xxa3h5X3YQqPNo+u9O1BmcpDUmlI=;
	b=xdv1K5MCDMEw30O/llTUQVEOg56rzV3NeUcj5qb2PdZNf4mPUv6OPZGmhmTS2T6vqNry
	 ZZRWV3p8NbhzfLakIlB8UcTXQAXe7QwP/sqE7QNpkhiZdZxlnVRvC24rpd79sDIvtx2eQ
	 zGbw3fezjFELd6lyofNJx66toswAA5w+QZamqWzZyipTB6XB0smIj1/iDxTNeWnGb780e
	 rVZH4auSYl1370QfT/vFeWxAoDC0YZ16YuLqKVQXmGKT/5jluecdeeObuiO1gEm0/T1AK
	 GUzHWzCBI6c2gQhVK4aJa5ZPMj3IOuaamcwcrw2h/fsGx4ZMeiybU98VReN2RXD+hOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUebR5Jt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D7F606A31F
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 07:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUebR5Jt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13B4D1F000C4;
	Sat,  2 Jan 2027 07:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798873386;
	bh=BGrXRqxkYy2lfm/xxa3h5X3YQqPNo+u9O1BmcpDUmlI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZUebR5JtQ/z8tHXgBIYxFOjklmLDQ1crzpnUBB9d48WnXAQHoBkxqrZp7pOJcNKLN
	 UXL0R0oyIctXWR5Y4QUMrw2VkB3NCU7zbk/X9eUDtnspKjy5don50FuPqDvElG7HTV
	 /OJ7XMV+CXk+/T2dDx8wuXi3Nu/P69mGSZj6Hh6a/POXLa8XS5cAyKv4bBSeO3PwlS
	 1s0hLIWKF/Ep5iUgj0IAPm4pdS7jr+3w0wsOPnnwPjxQCEEDqwxJlmatEe+SuBXowV
	 7z/ZLo3aiyRtV/VY37yy801rWh/mxP0whdem+OyL7smog4nzkyAb/ZwR9Cf+1fVh+w
	 1H19Ru9RI6BjA==
Message-ID: <sashiko-outbox-295228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/rxe: Serialize rxe_modify_qp with a
 per-QP mutex
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peiyang He" <peiyang_he@smail.nju.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <7AEBD68C77D6F923+20270102065040.2959362-1-peiyang_he@smail.nju.edu.cn>
References: <7AEBD68C77D6F923+20270102065040.2959362-1-peiyang_he@smail.nju.edu.cn>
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
Date: Sat, 02 Jan 2027 07:03:05 +0000

> ib_uverbs modify_qp() only acquires a shared read reference on the QP
> uobject via uobj_get_obj_read(), and the IB midlayer does not serialize
> calls to struct ib_device methods. Low-level drivers like rxe must
> provide all synchronization required when concurrent calls operate on
> the same object.
>=20
> In rxe, rxe_modify_qp() and rxe_qp_from_attr() only hold qp->state_lock
> briefly while checking and updating qp->attr.qp_state. Both
> rxe_qp_reset() and the IB_QP_MAX_DEST_RD_ATOMIC handling run *without*
> any mutual exclusion between concurrent rxe_modify_qp() callers.
>=20
> Commit 6f7014237405 ("RDMA/rxe: Fix responder UAF on
> IB_QP_MAX_DEST_RD_ATOMIC modify_qp") quiesces qp->recv_task around
> free_rd_atomic_resources() and alloc_rd_atomic_resources() to serialize
> against rxe_receiver(). However, rxe_disable_task() is not a mutex and
> [ ... ]
> Other RDMA drivers already serialize modify_qp() with a per-QP lock,
> for example mlx5 (qp->mutex), hns(hr_qp->mutex).
>=20
> Fixes: 8700e3e7c485 ("Soft RoCE driver")
> Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/7AEBD68C77D6F923+20=
270102065040.2959362-1-peiyang_he@smail.nju.edu.cn?part=3D1
