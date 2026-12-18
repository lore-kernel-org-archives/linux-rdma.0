Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602476;
	b=d/RzTpnJYWM9PNTQaQIRS0I624I5PGHEeSe6StsrC72XKSBJM0pFLwORah28bgNUrmnc
	 TydMy4pPfF7Y8Xw76vNCfv8GEvPaSx3VrnFGwaazBgdlppM0i8lAAWLa4BvknwBcOpcHZ
	 XLZ1O83gzQZ+ZPW32jBEzkFTe1c9LIjHI6qhW7pmw+ycXEjThlsC6GK0TJjpZUYyi2K0O
	 0j09fuxbmEhMXj2hHoeVjDXlyI+qmlYLmH6eICxzwr0vZxWIv+GPbOnmSPtBshHNQKoE0
	 Qn9BXXwtdoX5wzFd6xo2mGWK8/94DZ4RGAHDnqP3dAhpZDsJjgunu5KpUTcgGsjdvaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iCOifIOHsu9Lt6xgt2VPP7NNWECfErVrMcoIdR43N6A=;
	b=bduXNg2XIqg2RaVGfSdsHX3ypFOqLqHVnXCcN/OSKKmvwU3OBuVjwgN9a2F1FnRqlLEB
	 BOsBxtgvaTgbFf3gtPHWVETZGU8y1ACL4tIRg7+sSuO99CiFUIS8YmQTkZFbP424o7dN8
	 ljFZXQjfKftT+uOcRohzEcjRSv7ohRHO/KbEAWJ5Y8Zt4hXvFJStE70n1oBPoS2X+tG32
	 lHXqlO6ZkGt9tuHtSMbZQHvI43b94SjulelgFn6/7MS/ru/HmBGhlVMLB0LYYfx7WEliZ
	 XaRFr10UaxICmF2VLZIEuVOZV2HQwBuSXcqtUfFI5jBkxzdgaOXqvfFYlTQ0ZwYah2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZkaV30a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96DA606A32D;
	Fri, 18 Dec 2026 14:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZkaV30a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394101F000DB;
	Fri, 18 Dec 2026 14:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602476;
	bh=iCOifIOHsu9Lt6xgt2VPP7NNWECfErVrMcoIdR43N6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nZkaV30aNhPgqbNY0zWotEg9IiqKlB3AYNdcTpro6n+sJMgP5zAYfIjbsK+2U/V53
	 lXB601Kw+Kq4pmuUaW2UhqKdwwycigbT/PANIeoH4Vt8BTeb/iejQo4a8FCfgoyfPW
	 IgO9EYy61+etmDE4f1Z5+RulkmRYrbp1GmB8Y9s8+g5WuQN7qJGBcnSYDLyts2sd0P
	 5hP6QdUMUiBaAwCadpSVU6jMSfQCM/PIHkVjsS+4CO7cmCOlJ2Ji9fpusMXzYTBift
	 43Wwokm8KUoABN1x7WKOLdGytNogku2hY3xtW+XtHui66Xp0DAASfFsj9N8FAOjtJg
	 PxhJbhFDDjuMg==
Message-ID: <sashiko-outbox-277831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: Keep rx_page_size when reopening
 channels
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: bpf@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <87h5gcovkv.fsf@all.your.base.are.belong.to.us>
References: <20261216114211.1482684-1-bjorn@kernel.org>
 <179751066351.3147.2428024595471394487@kernel.org>
 <87h5gcovkv.fsf@all.your.base.are.belong.to.us>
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
Date: Fri, 18 Dec 2026 14:01:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/mlx5e: commit message is missing mandatory Signed-off-by
  trailer
- [Medium] net/mlx5e: commit subject and body contradict diff due to
  unstripped reply
--

commit ce18a1212e992f157b26c2154c96ac38d447659b
Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

> net/mlx5e: Keep rx_page_size when reopening channels
>
> netdev-bot+sashiko@kernel.org writes:

[ ... ]

> --8<--
> From: =3D?UTF-8?q?Bj=3DC3=3DB6rn=3D20T=3DC3=3DB6pel?=3D <bjorn@kernel.org>
> Subject: [PATCH net] net/mlx5e: Refuse port timestamps and HTB offload wi=
th a
>  memory provider

[Severity: Medium]
The commit subject and leading text are an unstripped mailing-list reply
describing a different patch (modifying mlx5e_open_channels() to preserve
rx_page_size), while the diff implements the patch below the --8<--
scissors line (adding mlx5e_mp_bound() and -EBUSY checks for HTB and PTP).

The reply above the scissors line and the embedded From/Subject headers
should be stripped so the commit subject and changelog match the diff.

[ ... ]

> Fixes: b2588ea40ec9 ("net/mlx5e: Implement queue mgmt ops and single chan=
nel swap")

[Severity: High]
This commit is missing a mandatory Signed-off-by trailer, which is
required under Documentation/process/submitting-patches.rst before the
patch can be applied.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/87h5gcovkv.fsf@all.=
your.base.are.belong.to.us?part=3D1
