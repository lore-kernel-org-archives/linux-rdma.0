Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419276;
	b=GXliESY5r1i0aOjRqgxMuK8MX4ctNunqSG8u5cp2bcTNiCiV0hMrsUyGiIuNYO2WER58
	 idrRGnZ+tUjfT93bink1sSwaMarWJe/LwIn6K7pVyrHb2A79yinXkT1uLiyQtgvaN4NMx
	 DATT8v0fUJ9HAvDeK05x3IaoIUmxOUjQRqhDkRqJLmBWqxpL/suIEx+Gu4iWmjE6bXA1v
	 1QbIMFRjdh19WPY25DJue2laxFgA6/L3ofWrLFfDpdYv9voYlBZCY2pY0xuZRvDJsAO+x
	 Brep3QYYiA66vAhhqK9eBKvzvYrUd3uR8uw+OaTnBAJ4RnCwGoTU8s2kX7dMHsloHYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=164aukVb1fh21vZtCBCyht9XW4dyzdXxnlsIFEAL6og=;
	b=OuTjxuUPUZ2ZuL3QW1n53zLznYJJ1f3mOEPbheUH58TT3VQZpmOcBRRIIBqR+tRveKzf
	 1rs/Hxgegr9Nog1pz/MbJaDymUE3yvdckRPrljCI2WIldLEk6HvISORpjNv4DJ5fccjYg
	 BX48q/Ptd6xWdQrk28fWVIwywtaDJ4VwYLPogm7FNfJl/4/y4CmvGClE+xmxWeDg8Scc6
	 DByreHbE4uTI63VH4+WwKcD+PkM+ocP3KguB0PYAq2j/oUO+reKrrDm/Zs0gN5KFKu+Mc
	 lrulQWK8TXwgf3PLqj9O/bjJC1Hdte00+cHRnuFme/GlWhBCFRb2UIr+FI72vXmHsWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alIiAKrB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A189606A320
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 11:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alIiAKrB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 181541F00936;
	Wed, 16 Dec 2026 11:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419276;
	bh=164aukVb1fh21vZtCBCyht9XW4dyzdXxnlsIFEAL6og=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=alIiAKrBV4cJj5iJDzbSfpeFEOyGr6Kh+f5FpgvAqR006sl1iHvbQFgVt+ZDP0ice
	 C96CJcVgjtBVitq7tgUskmtaH33VbHKQ6naQR8j/MarmwqdkR2awU7Ty0XlwYoHukL
	 84T8Xr1/W71Vvn35oVopoWhzpTKOMM+9vjbtIC4QzziV26PGBhFHhc5QE3Q+JWArIr
	 yJeQu8yM8uESZwVYpPtDbhub+m/kAI0i0dsj4JEhY8IPyOCbvnGjCTS2jiAdjz73XT
	 d/y7w7GggURxIxkZgf2gw9qmzKXNUO2DvzpGYIL2jIKafmCPapBqxCxJllDADQVEaj
	 7doSCEXFY5Ztw==
Message-ID: <sashiko-outbox-272850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/core: keep the GID table alive for GID
 entry references
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261216105522.79998-2-mjambigi@linux.ibm.com>
References: <20261216105522.79998-2-mjambigi@linux.ibm.com>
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
Date: Wed, 16 Dec 2026 11:07:55 +0000

> free_gid_work() re-derives the GID table from
> device->port_data[port].cache.gid. A client can hold a GID attribute
> reference (rdma_get_gid_attr()/rdma_hold_gid_attr()) past device
> unregistration; release_gid_table() warns about the entry and frees the
> table, and gid_table_release_one() then clears cache.gid. When the
> client later drops its reference, the delayed free_gid_work() runs
> without a table and dereferences NULL in mutex_lock(), panicking the
> kernel.
>=20
> Give the table a reference count, store it in the GID entry and take a
> reference for every entry. release_gid_table() drops the owner reference
> and the table is freed when the last entry is freed, after the table
> lock is dropped in the work path. The release-time leak scan runs under
> table->lock so it cannot race a concurrent entry free, and the work uses
> entry->table instead of looking it up through port_data. The dev_dbg()
> in the free path is dropped: it dereferences the device, which may
> already be freed when the delayed free runs.
>=20
> Found by code inspection; reproduced by holding a GID attribute
> reference across device removal: the release reports the GID entry ref
> leak and the delayed free oopses in mutex_lock().
>=20
> Fixes: b150c3862d21 ("IB/core: Introduce GID entry reference counts")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216105522.7999=
8-2-mjambigi@linux.ibm.com?part=3D1
