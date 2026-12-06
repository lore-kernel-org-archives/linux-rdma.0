Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578395;
	b=ilQTI+S6Tv8hmVSZ3T6sgP6xNa4E3YGzCI0/wF0BBbWZSTJXvlzVl6g896RNpMGObMEo
	 M1wyhbmttTSP0Nal8EVGQGeIkaY6Rjpk7CtGRQimnog4XSwwzwH381AdndPbOSa+ggzvg
	 DUNqZUjlv7LELnQrNmi0LqjrKu4oOBSxmcjDN0gjDN/ynAXc2suiRnam3L2ICHD68BRMw
	 ngAubL6Vsump6LiCEvw7EJVQSS8/vHnAPqU5eW3zWJULrBnZq3uTmzv3R06kbbsEQwOJs
	 77agM/zlm1p8yv5UmJmOPv2z9KFhHKkswq6BZoGpKiG1jppwgKXINnmJAfuJLCMzM/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578395;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=98kYDSeyZlX8BQXpZxANgjU6HCs6jCmPU5XAqkTS+AE=;
	b=yuorNPcNiGMFsdDCQw1SpNC6waL2ANR7c+EgpCVoKYi9/KCGKLfKvm5FFOEX4pMV4C5v
	 z35dfKZL3yVyJxVrLOoJRCyPFPOKs+XCct0C55bXG0CDWcHYKy5ERVBSNgmDWdYj+NO+h
	 9zaXZrdoeT/Quwqk5xWE+qiq9Ms3YowjmYPMZCP65WhjU/0S5Iz2G7LGn9Ftzo4vuqO5b
	 t5OGUZ0xfOEQpXxGDhQ839AmBXnbGx/A64JbapU9q64cJIFv0aBkysgkIs/GEpJN20Qvu
	 8TnLUSwzsxqnn6fHtpV0UefAaOLJ8Uk8cURLcUs8CcE+en+PDiIFlX3Jnd1I0+UejIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr2Qvmbj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6043606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 17:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr2Qvmbj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 434121F0093B;
	Sun,  6 Dec 2026 17:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578395;
	bh=98kYDSeyZlX8BQXpZxANgjU6HCs6jCmPU5XAqkTS+AE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nr2QvmbjVe83na+EmTOMR75wxR38Ho2k4aZyW+buxUubp8keM/FwcG970PLm/5Lpf
	 MZI7OTdk1Jse4y2bCgcqCsHmOe0UR35Z/uhjRuGNXoQu0UEUqzpfJp8R1W6iOR03vL
	 gzDyLzZwZ2nMLI951P6ycfBGiH14cv30rp5nN1IMslcPIt/gAlbOZLC/kvP+ZXL9Ey
	 fYywUyIEULjJ+3TcOWkiKht5eqzCGKsz//tvEBb9DAmZsti0gk/kyF0l6msHxvbqh9
	 M5eO361zSfVPSYTEBsQkeyvj9di19918ACrWIr0ny599j6REJ+6Cbxj5TQ2KRkM5Qo
	 0/j9EBl8tm2Ww==
Message-ID: <sashiko-outbox-252664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] IB/usnic: Wait for qp_grp kobject release on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261206172233.3911444-1-irogers@google.com>
References: <20261206172233.3911444-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:33:14 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> struct usnic_ib_qp_grp embeds a struct kobject whose usnic_ib_qpn_type
> lacked a .release callback. During teardown usnic_ib_destroy_qp() calls
> usnic_ib_sysfs_qpn_remove() -> kobject_put(&qp_grp->kobj) and RDMA core
> immediately frees qp_grp without waiting for final kobject cleanup,
> causing a use-after-free if a sysfs reference is held or under
> CONFIG_DEBUG_KOBJECT_RELEASE=3Dy. In addition, if kobject_init_and_add()
> failed in usnic_ib_sysfs_qpn_add(), qp_grp->kobj was not put and
> usnic_ib_sysfs_qpn_remove() would later put it unconditionally.
>=20
> Add a completion-based release callback to usnic_ib_qpn_type, put and
> wait on kobject_init_and_add() failure, and guard
> usnic_ib_sysfs_qpn_remove() with state_in_sysfs before calling
> kobject_del(), kobject_put(), and wait_for_completion(). Although
> usnic_ib_qp_grp_destroy() holds the vf->lock mutex, neither
> context_show() nor summary_show() acquires vf->lock, so waiting for
> release cannot deadlock.
>=20
> Fixes: e3cf00d0a87f ("IB/usnic: Add Cisco VIC low-level hardware driver")
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206172233.3911=
444-1-irogers@google.com?part=3D1
