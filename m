Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466454;
	b=LRs4/u5dig5UCncKNurylFi/1jZV8Y2eENQEeqtxc0Q+IP3nJnWcJnyTDolGHXk1qlCf
	 iPIycVB5SyDbVH+MFokpNDQ0dQ/Oh3GGCfXNY10aiHILB++qv4wNcGgW5NGzpNQuefbgn
	 UrKGBbCH92Y5sxAcQWl5Vdaq+SZChu7mOq1ZxbsaHpk9zfLgyv+pQ1Ovn6tPWgyAmM9Lc
	 LaWcf4DWqFe0PuUh8EKO326mq0Zuui624+XPQ+iTCREfzjxw0qHjCa9DGg15Gw39t6TkP
	 5jISwWwbKb0ekYoCLMU43Le6RqnyYxwxizi2Z13yNr6Wf5cxC3nbE6tyyTXJk4N9orA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NySu8aQWMpE5ShPfheNhEAXGKBOyNmWjTpGy9wxCY1w=;
	b=BDIAUbvCYTp390d6x12a4XIPuGLmEmdWpxo48oyLnvqPBLqZWUtNne6t3GDNjJGmimBz
	 lUALDCrIAmZz9Or2KbBJCyVZOvf5IVuWmm+wUeXx+rJYJCK+B4gAwvzi04RmkCqdGcZP2
	 Ir56HK7W5EL5fadYiXaCnVmMGNpa3lZXNSEdSyrHJo+RSO/twkOKWSfER5aHuQQjbRirO
	 aqZxqnF6EpXBxIKsyJciy0Hf6qbjl0uAHVvGhpacFAwYFXGK9BHk8ZNPvEU1LMLRok0tb
	 S7GZX8bxGcDGFFq0Vt1f+WnwFAQABp8G0tv5NRe+sCzFbMGilKS3ngygwjYi4GbpnFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdX3s+Ml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6D7606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 14:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdX3s+Ml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12D941F000D9;
	Mon, 28 Dec 2026 14:00:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798466454;
	bh=NySu8aQWMpE5ShPfheNhEAXGKBOyNmWjTpGy9wxCY1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HdX3s+MlMA2/IPFo14C7AJykuxyH8COCK1DL9Vts+qh3A/5XF2Q+bRYb+nJHYsCiW
	 C3Nbn/y3/mqnW+iENq5vzzgN9FqRlweweAuhtKZAOCiJSrIGI3PFDY1r8K+cKehsEv
	 KPzfAvxHBldyshqLiFMxoTc46CTDV+RaMXu5kdeDICX3CHj03VUNOiylaAWABebMpp
	 f0l/MMJXa+3Wu0IP01Z25FSCWpZM/Rp+Acslya+lUduMEDAks1PxHfAfcjfLqCZTbn
	 zVD24XLWGpKTzcPRzbAjMnGtPNlT+8J0d3F5Ed2ndzsjv/F2J5+UlDXoIirBbEu5H6
	 wCmjIKKS4haMg==
Message-ID: <sashiko-outbox-290505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: Tie esw & accel blocking refs to a tc
 flow's lifetime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228134858.1161490-1-tariqt@nvidia.com>
References: <20261228134858.1161490-1-tariqt@nvidia.com>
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
Date: Mon, 28 Dec 2026 14:00:53 +0000

> From: Cosmin Ratiu <cratiu@nvidia.com>
>=20
> TC flow creation acquires an eswitch user reference and, where required,
> an accel-blocking reference in mdev->offload_block. mlx5e_delete_flower()
> releases these, but bulk cleanup through mlx5e_tc_nic_cleanup() and
> _mlx5e_tc_del_flow() doesn't.
>=20
> When bulk cleanup runs during suspend, the core device survives with
> stale esw user and block counters, which can prevent subsequent eswitch
> mode changes and IPsec offload.
>=20
> Normal deletion releases the references too early as well: The delete
> callback drops its flow reference, but asynchronous users may keep the
> flow and its hardware resources alive. Dropping the exclusion references
> at that point permits a mode change or conflicting IPsec offload while
> [ ... ]
> Fixes: 7dc84de98bab ("net/mlx5: E-Switch, Protect changing mode while add=
ing rules")
> Fixes: c8e350e62fc5 ("net/mlx5e: Make TC and IPsec offloads mutually excl=
usive on a netdev")
> Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
> Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228134858.1161=
490-1-tariqt@nvidia.com?part=3D1
