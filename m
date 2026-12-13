Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154086;
	b=ufOm4F0uK9G1db/e9gL8B/cXf3HI4DGapwJbtK911reOFQvAlnt1ChNI3c9K0hnIS/gg
	 xRjVgbsFdPCBziwjDNfQNT6YeLTQomLECVG2J9xTA6Pq/KOtzpk5KeZh8WQtafQmH/t2h
	 dK+PI5YvFEpte0Ks0kZe/DuyEq1rRyBB4yejg9vt2AxE/+gAYAmMOMFt9Y/0iyyYGVRXX
	 jgMJSwK5vdAmM6vPxjq4z5Utz2oQ81db4CKTJJb0YCeMLUFwxdJu/gulqtGZ9/nKZ8NJD
	 zrBSgr/P4djlIw9PbO0SGYRTgSICtWUuYi9VfalaTSaBrZiUMz2HvH4yU0bw8DA2UlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i9/cDzypc7/B4tZd55Gqd7pdEa5GQgNToGG4o259duE=;
	b=Xb5NgwT9cvFuMvLEEJkieKkC0Y/AiQ07qltGbppNut019uHzPbpczWweHJuNrNF+JjNo
	 cA97I512XEv3nsvr3HTkhqqxOAQvpEuvIGvFThUknwWHVmORFS+62Zy8cuT/ZqMZXDjWe
	 T30NMvjp/dE92EDyPxbpmKJE1c0mp4wdzAWo0v8zvVz/zHoh85646SkFApAobpywlYejb
	 8W4tgET8t3vgZZ4IACrh87JWpa0K5lQRPoID64rcW6c52kQaun/fh1CTypMG8t/Ub/kYG
	 F3p1/+d3wrn9oLDzFrz7xqNOaBULGAweq83AEYNGJ26fxIBqGnSl9hS/YI35iKkScAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg0Y4YeH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938BD606A31D
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 09:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg0Y4YeH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2442C1F00936;
	Sun, 13 Dec 2026 09:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154086;
	bh=i9/cDzypc7/B4tZd55Gqd7pdEa5GQgNToGG4o259duE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kg0Y4YeHWB+JxEe+wSd2Us5c51aHQt64+EQaaGw5NeuSq07lVQqtkAQMLzObNaIUn
	 Ss3WPQUcKK8Mud6mvKu4rU2rxBHI5v/D9VBoeRzI5YXqPrExOLU60nieRiKxBG75cu
	 Xp8d5m9ff+HFiFIU5NQ7XsX8f5PJYfxcnaJ3jPbH2mBtXu6+DDlgin2GmQbcnzsc95
	 jqtLyKnfJpdKLGJKK+phtZLm3HjXZfirVAerUsCq654ISyKgeZzMUkYaHN8WBOF0BX
	 Qr69qeZ60adDt8VI7jDM6BnU4uFTEky+i/qzbyIhPKzcmnsjICjSDw0iJxABHYsQD2
	 XqvevvvZZoqww==
Message-ID: <sashiko-outbox-266556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: SHAMPO, Reset gso_size of packets the
 flow dissector rejects
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261213092125.3923433-1-tariqt@nvidia.com>
References: <20261213092125.3923433-1-tariqt@nvidia.com>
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
Date: Sun, 13 Dec 2026 09:28:05 +0000

> With HW GRO on, the RX handler sets gso_size on the skb of every new
> session. Since commit 083dbb54c480 ("net/mlx5e: SHAMPO, Disable
> gso_size for non GRO packets"), mlx5e_shampo_flush_skb() clears it
> again for sessions that end with a single packet.
>=20
> mlx5e_shampo_complete_rx_cqe() has a second path that passes the first
> packet of a session up: when skb_flow_dissect_flow_keys() fails on it.
> This happens for every ethertype the flow dissector does not know, such
> as LLDP or PPPoE discovery, and for malformed IP headers. That path
> calls napi_gro_receive() directly, so the skb keeps a non-zero gso_size
> with a zero gso_type. When such a packet is forwarded, for example by a
> bridge, validate_xmit_skb() tries to segment it, skb_mac_gso_segment()
> fails with -EPROTONOSUPPORT and the packet is dropped. This is the
> problem that the commit above fixed on the flush path.
>=20
> Pass the packet up through mlx5e_shampo_flush_skb() on this path too.
> It also rounds the truesize of the last fragment up to the stride
> size, which this path skipped.
>=20
> The drop was reproduced on ConnectX-7 with PPPoE discovery frames
> bridged from a port with HW GRO on, and this patch was verified to fix
> it.
>=20
> Fixes: 92552d3abd32 ("net/mlx5e: HW_GRO cqe handler implementation")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213092125.3923=
433-1-tariqt@nvidia.com?part=3D1
