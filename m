Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099130;
	b=HCbdXZDDhb5jHiYR6WAucDoJEZLk45ACqWg6lt1/QalWu1y2wgaW3zL3x4XK9+qkCT8m
	 ohK96nXlqDMQxQq60rNWCcqeAPW7yx5/wcKgwi2tAnDzn9WWrH9mi8F3mQOeRPG/koW7f
	 kautu+Nvjt8bB76ADTviOZHMU7wZAdPhsGqF3ifN5d3JLSwAtEJ6micFtCvucgZ+ZpBl9
	 8wPmG/LU0hp6CoRvRKtcrk912geI2elWk/zJKos9wEyikvNOHbMbPwvWEEFPV3J0NHB48
	 dCjp1nnwy5smcXgo+SjWlcH1nJajnqn8iv+Qbmp4AzmGDLpNO0PZHlqjT7kdDXHnX3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TLf7wv26e0uM+bsb7dGf0q7+R0v6l7ORmxgM+4nuK4c=;
	b=hIiPzNXdjn1zLTyyaixdI0jONReG54wevSpf4s2qqEgeKsNtM8C+nDKoRF8m7DeJf01Z
	 kxFctMZFrafyDQcHLzSKeABgo5aNpNTx4AvuR//Ksagh6ibo/ZRywIl4J2RcSzScKryRL
	 llMMvLEAZPL+plLKQftx4EZPwrk6Ip7rbMyXrBkTFKQkZxUBOI/drkXWEusUMZ0QbhhHM
	 oycp/puMoTHgAIX313bT6jVBimzRPDqbQUHH3NZRzhkuBow4y0koD4+rJ+KCYmqQjhql8
	 kvhUJjyBw5W129ry6Mc/PLjbSwE2vYCK6fDhe9a4MSNjqFqd0KW9jnFGLXRlgaLz85A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffPcOV8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D7D606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 07:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ffPcOV8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A96C1F000D9;
	Thu, 24 Dec 2026 07:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798099130;
	bh=TLf7wv26e0uM+bsb7dGf0q7+R0v6l7ORmxgM+4nuK4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ffPcOV8OQGVPmeDQ+PeU7iv3tpysZsANrwG6CZFJhY1U0r4dUNVllXL9sqzzxWaNv
	 ZPgHw5VdB56lMAmzfU9RfuhV51SEpOruwJ2ySqyzAZjgFyWR3rENh/9VrXPZuzI0sf
	 17Getid5WjCQQo5tBZCiectUX5LloYgnh8KqUQsCouIlyb7s3l7ztLCMLU7vkqOvgf
	 t8JVb5KuK6MRapvsRk9Tfv3uHpDsJDLtNoXrQRvBeFhnu3zfsa2jg+3N4k+qvf8WsV
	 lUqBY4KkmH0cfgLxrJbJcRiSg9Wtua2tHG9JyZCZXHgYlB4bw9SKsQSXSXQZtMaXRy
	 enNNMAhUs12pg==
Message-ID: <sashiko-outbox-287040@kernel.org>
From: sashiko-bot@kernel.org
Subject: RE: [PATCH] cdx: Provide DMA parameters for CDX devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhiyue Qiu" <zhiyueqiu@microsoft.com>
Cc: =?utf-8?b?bGludXgtcmRtYUB2Z2VyLmtlcm5lbC5vcmc=?= <linux-rdma@vger.kernel.org>
In-Reply-To: <PH0PR21MB59182C254E2AB7DECC5CABAEBE26A@PH0PR21MB5918.namprd21.prod.outlook.com>
References: <DS4PR21MB59094C0E7A9382C7A00C3BC9BE542@DS4PR21MB5909.namprd21.prod.outlook.com>
 <PH0PR21MB59182C254E2AB7DECC5CABAEBE26A@PH0PR21MB5918.namprd21.prod.outlook.com>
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
Date: Thu, 24 Dec 2026 07:58:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] cdx: commit message contains mailing-list ping text and Outlook
  headers
--

commit 687eef65893cf8b5410903ae65daad68c3f29903
Author: Zhiyue Qiu <zhiyueqiu@microsoft.com>

> cdx: Provide DMA parameters for CDX devices
>
> Hi @Nipun, @Nikhil,
>
> Could you please review this patch
>
> MANA RDMA support on CDX is depending on it: https://lore.kernel.org/r/DS=
4PR21MB5909E155F5458922C753F630BE532@DS4PR21MB5909.namprd21.prod.outlook.com
>
> Thanks,
> Zhiyue
>
> -----Original Message-----
> From: Zhiyue Qiu
> Sent: Thursday, December 10, 2026 1:49 PM
> To: Gupta, Nipun <nipun.gupta@amd.com>; Agarwal, Nikhil <nikhil.agarwal@a=
md.com>; Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: Konstantin Taranov <kotaranov@microsoft.com>; Manish Awasthi <mawasth=
i@linux.microsoft.com>; linux-rdma@vger.kernel.org; linux-kernel@vger.kerne=
l.org
> Subject: [PATCH] cdx: Provide DMA parameters for CDX devices
>
> cdx_device_add() leaves dev->dma_parms unset. This prevents CDX drivers f=
rom setting DMA segment limits and causes ib_register_device() to warn when=
 a CDX endpoint is passed as the DMA device.
>
> Embed the DMA parameters in struct cdx_device and initialize the pointer =
before device_add(). This lets the MANA CDX driver set the maximum segment =
size used for RDMA memory registration.
>
> Signed-off-by: Zhiyue Qiu <zhiyueqiu@microsoft.com>

[Severity: Low]
The commit message includes the mailing-list ping text and Outlook
forwarded-message headers ahead of the actual changelog.  Should those be
stripped (or moved below the "---" cut line) so they do not end up in the
git history?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/PH0PR21MB59182C254E=
2AB7DECC5CABAEBE26A@PH0PR21MB5918.namprd21.prod.outlook.com?part=3D1
