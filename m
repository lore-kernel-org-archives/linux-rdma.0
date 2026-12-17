Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528774;
	b=sHFpjQo9BksrcEoK21/AXxq92QvA7nP8g7altgrDy3ZG7iM7rrGwGE10u0aVxcx3DIMX
	 RHi7D/WHeGrk5LRuzdxISXsEXrYganJjxz7Uym12ah30krRVuF6b2/2aB4ElFi5+yDhcg
	 /BQLiZQ3Aa4xN+CFG7JSReEp7CIgoUpQDjjS6YRZNzcfggHobXc59dQ10zEW0fOcmeAQr
	 /F2n7Fg3TxW2mrfAC2A0yCMl+bPaUExpZAeHjtizMKoHCxfyT7BWT1aRP9+2inNZYZYTa
	 P6hVh/5LeC6dAlJXsZkNQUGHCpCTV3w9JvHFEm1fWgWgXb1xpXORrHYYIk7RbLPNOoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yn9Csul2Xk35u4RL1MR8EPSiTSyUHZwaCbVDDTCrc/s=;
	b=C9/6MWnh/C/pbCpSpoLLyieOp78mbzKPNn6ItJk85nmH9mUp4dMBuzNMeAh9VdYqtXdK
	 +emSVeTTNDHCWb1f/qteh7xMhHgVL5ew0FQMXM4ZuXc5n1fR6htvOO9Cyb/UpZmaEkor/
	 qtksv6XHvCt/2xfLCy2Tao4i273jnh7H5DOKRvvFzP1asf/57Pjd5Tk0VnAzOcLUFjLtJ
	 gNJIf2kLy3to+jnx+fPPt+Pji2WrFV+ImaFldrGBXk/IOdX0hue4pEGUZA3JnVOTiHeKK
	 iHe0XutBVo6LveUqSwyeFPhOwg3qm6FswkBtbk997ngbQmC20DfSZTDVbypn3xxU2Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHRC0+d+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512B1606A323
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 17:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHRC0+d+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE7FB1F000D9;
	Thu, 17 Dec 2026 17:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528773;
	bh=yn9Csul2Xk35u4RL1MR8EPSiTSyUHZwaCbVDDTCrc/s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IHRC0+d+SSSunVA059AMn13ERgbxlV8k9+zRn+B+QUfjgmxToXJHp/mk2c3nopLvK
	 lC+SYt3MFo1nHrrBQdg3s+5N+iVew6hJ5i2xdmGGZNzgbNu3dejo1ILloPzre79/Ym
	 xNpYkHKY4wAo1sCfozLin1tXHgEW+6T7Bo+8luwrbwoxt4Nr2b/d+fvMp79hJsTduZ
	 xrkJY+nto9WS9aiGINTSpTUd/wjw9f358SsDYZ41Iej0gzCP3iXHORQqA122EXQW6Y
	 4Ivol9l3LobbVCbvEI3jCa2VtZEqzLImS5mGV7hgK2SU7rE1RDuNxkHfLNeee+tVng
	 /lmBNDLP9Z1iA==
Message-ID: <sashiko-outbox-275780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] tun: reject ARPHRD_INFINIBAND in TUNSETLINK
Reply-To: sashiko-reviews@lists.linux.dev
To: Phronus <3036798239@qq.com>
Cc: linux-rdma <linux-rdma@vger.kernel.org>
In-Reply-To: <tencent_EB9E40BE5760B835F40FE3B864216C91C40A@qq.com>
References: <tencent_EB9E40BE5760B835F40FE3B864216C91C40A@qq.com>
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
Date: Thu, 17 Dec 2026 17:32:53 +0000

> TUNSETLINK allows setting the link type of a TUN device to
> ARPHRD_INFINIBAND.  The IPoIB rtnetlink handler treats any net_device
> with that type as an IPoIB device and calls ipoib_priv(), which casts
> the device private data to struct rdma_netdev and dereferences
> clnt_priv.
>=20
> For a TUN device, the private data is struct tun_struct whose first
> member is the tfiles array.  The queue pointer is either NULL after the
> queue is detached with TUNSETQUEUE(IFF_DETACH_QUEUE), or points to a
> struct tun_file whose contents are not a valid struct ipoib_dev_priv.
> Creating an "ipoib" link with the TUN device as parent therefore causes
> a NULL pointer dereference in ipoib_new_child_link().
>=20
> TUN devices cannot function as IPoIB devices.  Reject ARPHRD_INFINIBAND
> in TUNSETLINK like the other incompatible link types.
>=20
> Fixes: ff4cc3ac93e1 ("[TUNTAP]: Allow setting the linktype of the tap dev=
ice from userspace")
> Signed-off-by: Phronus <3036798239@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_EB9E40BE576=
0B835F40FE3B864216C91C40A@qq.com?part=3D1
