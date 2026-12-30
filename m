Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614897;
	b=2FAAQMBRZDN7wm3POIk6FVKeqw8jEo+lbZoQ/jnyyv5CfUg6atBN8pBNJL9yo3aeO8Yq
	 OVYEVnHQLMQFKf/TxK1s+/cY6AWU3FkshTbx4avZTUwzMULkvctuvibHpAhVI9lbkcExX
	 MFN0g0En9qC/1wAW+kcr+LZ9rFQgE+at9VyIa7EHk4tieEZqnfKbP403fpUM5nFsxikJh
	 JnC2dHah4RN1kQK4jx8CuJ4VdSHPl7aR5bmOMBo05ZyyGwbAL9GysW7dZZnhjm7HgRya5
	 7CELMfprFwn9vnNpdW/tfXy0jGxT+yMylb5GDieeDIYbQbu+xELV2tuthmJh9+UL0uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614897;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w1dIUYDkRloKAZ0fc/sb7O8ru0h2i5fmSYhlFG5Hbn4=;
	b=JgLAFk6Esm7JdojbGOOWutVM3DeMvvOGlBEB9a24sw5U0zBnuMiHEsmt2u/wvltwPvSl
	 VE7vluoL8MJdT1iyt5PV+ORI+FQ+osw9/FUGNFAUAvd7NCKLcP1QK67LUvuEAW1gSynfG
	 YZvXjs03UXFzPj2xtrUmH/uMvOWMI0vROlWUSGFsc3F5gwo/159fwLtiSkuIqJ+mCEOZ0
	 5UGoSFtHNp0IibWBhus1os5riVSpUxD9rp/GMAD/MgEKJL7M5h6o3HySyG+inT+ZPBWuT
	 oJWuyrdctB8fZwd2mI870MXF0/sZzks8kGhkAI270NHwEgdO5uxy2Gn2TUcrvLWmJ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDulvLUu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7847606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 07:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDulvLUu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 346C71F000D9;
	Wed, 30 Dec 2026 07:14:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614897;
	bh=w1dIUYDkRloKAZ0fc/sb7O8ru0h2i5fmSYhlFG5Hbn4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DDulvLUuCJZc3+5h0KW5MSKfByJIu4Rn4d79qz/Hf6MJ/GItFBDJ3AeXqDfzdvoh/
	 5Ns7rVry8jrxHj126HqawUrCI1kiWIM4B6fbIjmsyEuPSwhhY0NqLJflS3cAXEAVw+
	 NuNW1SdFgoP9kmw/6HlXtrUvKHTHxQSPSrXQrClYEC9LaCnJkcMkVO7AQWcPlh3gtF
	 A0dHTLQzdtkAf0Ttr2RoalKMiVTD6mB20CRH/0lRIXwTJM+wT2o638x2vj/quf7wUP
	 gDWjhuqy0NrK0kweGeP86uBQmhS8L1pbGk67wIYIHHsR/nd3RM+06rFEkzbLKajfTP
	 RiAJ5aR56Nkag==
Message-ID: <sashiko-outbox-292414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/mad: Reserve hi_tid with XA_ZERO_ENTRY before
 registering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261230070504.2571168-1-zihengw03@163.com>
References: <20261230070504.2571168-1-zihengw03@163.com>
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
Date: Wed, 30 Dec 2026 07:14:56 +0000

> ib_register_mad_agent() publishes mad_agent_priv in ib_mad_clients via
> xa_alloc_cyclic() before registering mad_reg_req under
> port_priv->reg_lock. If add_nonoui_reg_req() or add_oui_reg_req()
> fails, error6 calls xa_erase() and frees mad_agent_priv immediately
> without waiting for existing references or an RCU grace period.
>=20
> A concurrent response MAD with a matching hi_tid can look up that entry
> in find_mad_agent() under rcu_read_lock(). It then bumps the refcount
> from 1 to 2 and dereferences freed memory in ib_mad_complete_recv()
> (use-after-free).
>=20
> Reserve the hi_tid slot with XA_ZERO_ENTRY so xa_load() returns NULL
> until registration succeeds. Publish mad_agent_priv via xa_store()
> after dropping port_priv->reg_lock. The slot already exists, so
> xa_store() with gfp 0 cannot fail.
>=20
> Found by LLM-assisted static analysis.
> Compile-tested only on x86_64; not tested on real hardware.
>=20
> Fixes: 9a41e38a467c ("IB/mad: Use IDR for agent IDs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230070504.2571=
168-1-zihengw03@163.com?part=3D1
