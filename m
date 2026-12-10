Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895249;
	b=exJfhk9LZpT3UJ/pBUzwtv1qn0ZSwNeA3u8qJdDWfTXr0iHnsSN4nAkOeWcAtWxx+1eO
	 +/G0qlbADD2FC9paTu3+YogB9pwxcH2sJJ0aZUkfp7B+Emvmf4dEbdl/8Vl1CRM8Fz22P
	 SzHk3MJdkMM3dS0gAgs4vwG75IlOTivk8EkiF1hhB7C2QUPWdvvtpQ5Rqc4aHr/EP3vBR
	 ACFUoHqH5431z2W+fxY6fXS3GOan8225XYroM8aUeokiA4XXhxv2i5Dtx6XAlbGS7nMJN
	 +7cs1zQshJtb0QxkopdHLu9Vggn4gSJcp9qxTH4jCDReb9/fzp80dIglIRihpXt/v/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/aoIof4pg/mZE3XvhC511nsLcUEhr/Q5XcTjy6Qum4I=;
	b=bS7vser3ctJsqk6CPvOID6Rh1zE6HblViFmZeOZGm5DnE5HRLWe4gleY1BvHhU2y35zH
	 VphHz0xDWAbfXL+aMOZ1tnw2F7yi1huTKPMRiqXEsAOlONGMqe7JGnF5mNQoZgh0I+vGX
	 3B4SaizkCcBP2pQ1TiFqzgGIcw4wT09lAcpMHkOi6jgUYc5XH+n2YHSMbqTA/gHpYwJg4
	 Bq8d++FTcPr/iSEfQkkZCsLShRZIKCi7IDOpR+EpEAdoz2hat549Su8eRFt+7r38t0xWH
	 0hFL7kC4myMxOXX9eg5mxedvM1m4o9Rej6q8gErS5zHXF/SqWJEU2x62//Hf9nhOwYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmAaelRa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB76D606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 09:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmAaelRa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F2191F00A04;
	Thu, 10 Dec 2026 09:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895249;
	bh=/aoIof4pg/mZE3XvhC511nsLcUEhr/Q5XcTjy6Qum4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GmAaelRaLgczylDXbWl8/EEqaDHBIUuExBiEkThni96BhioyR8m9yqo6HWsWuFEU7
	 C8MTdatZpIZKkBHIrcP7mB+q/Xp/6bloZIP8fNInqp3v7SJBG2XjGoTm7YbbPRcgFQ
	 Lb+V0An/EC9CsXEeR86LDLeLl4ruIWT42Kn9uvSdvlybWzWrL/IYjRjI9aXZ2HWOAq
	 mixCZbDO9+JtS5itf7M0HtrD62W8Gi1sHBXjmF5PelkmGd6HjLa9maZmIAwJ2Bq5jA
	 Vn67V4SeTqcVgxL4ZWhVVaLuUQuSp5R9kdYohJE3J2+3IXGSnKH0dvIAGgRIfO568v
	 C8e83XjVtA3Fw==
Message-ID: <sashiko-outbox-260679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V2] net/mlx5e: Drain old TX SQs before activating
 new channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261210091312.2494124-1-tariqt@nvidia.com>
References: <20261210091312.2494124-1-tariqt@nvidia.com>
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
Date: Thu, 10 Dec 2026 09:34:08 +0000

> On devices with tis_tir_td_order, the old channels are closed only
> after the new ones are activated. A flow's WQEs still pending on an old
> SQ can then execute after its newer ones on a new SQ, reordering its
> packets and corrupting kTLS TX records.
>=20
> Drain the old TX SQs before activating the new channels. On timeout,
> close the old channels first, as before the deferred closure.
>=20
> An error CQE or a PTP timestamp mismatch seen on a deactivated SQ does
> not queue health work, which would deadlock against a channels switch
> under the devlink lock.
>=20
> Post the NOP of the SQ deactivation only if WQEs are pending. It is
> there to ring a last doorbell for them, and the drain would count the
> CQE it requests on every channels switch, also with no traffic.
>=20
> Since commit bfc41dd2f61c ("net/mlx5e: ring the tx doorbell when an
> accel offload drops a packet"), mlx5e_xmit() leaves no deferred
> doorbell or open MPWQE session behind when it drops an skb, so an SQ
> with no WQEs pending has nothing left to submit. The NOP is kept for
> pending WQEs because IPoIB can still end a batch without calling the
> driver's xmit.
>=20
> Reproduced on ConnectX-6 Dx by switching the number of channels under
> kTLS TX traffic.
>=20
> Fixes: 3b88a535a8e1 ("net/mlx5e: Defer channels closure to reduce interfa=
ce down time")
> Reported-by: Rishikesh Jethwani <rjethwani@everpuredata.com>
> Closes: https://lore.kernel.org/netdev/CAKaoeS1hj9XuM7ojLBCjGA=3DEXc2M-b+=
eRjC2Sk=3D8L_8XYeJ18w@mail.gmail.com/
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210091312.2494=
124-1-tariqt@nvidia.com?part=3D1
