Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675781;
	b=BZLKH0OwexsL0Rbox7DT2k3jxTKWmzhlW5/Nl/sUrJ2yFlVb+yPsXwq6K/Vu8WOE+hUe
	 9PY9G7TBi9lQ9onBjSfC9dbQ/ujVu9MEzWruHgJGniIW5NKJMWELuyhJU1RXKFVx4DKYS
	 dXqQOJwa56NNvlGBM/NsDmgX6uARqeEvBh/EkiFQIktpjD5qE8IS714xXI5H+3T1HSice
	 Hmk+24cPcsl/iwGclGlYN4QgYZvwo+QuH+6+MAWwBZf6NZNTCq25uUSbx20pvODURndTo
	 3Lo8FJXe+NW1fREzS2fxHIs/qq6U6QdF+vapi6GHQOszyC4fz+Z4H31U9RvASSugCOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jPY6zyj1y+5PB1+ubWAfv8EEa+qChpqakC5hvHvu+IU=;
	b=Nd6o8SO5WdnpHO3hpC/7NbAi0l/V4TFzYh89Wq5ELWh1axi4QDW4wjHsmNhEa2cc4YXb
	 zzQD0JDVM9NImus/TJP/Z5gFLclNcE1UR6p2RYWo3AjMI3Ya5x3hEGsIzWZnXJ3y4Xgox
	 qnErEV6OK+BHvKN8ts49LQwey7ZtRASpNdZAhOcnnM5XX0T7TakQ0v/CN8GpXAdAn7RTe
	 ur6hZ/fj07+OMG4LgzKXeEAVx0GwuJPJnF623+bFr+aDkRH2B66LSutG9P0EuNztDs83V
	 /7M/iM2+ljQ/TJRuzsskhU+bM3C5UBRMzS/fJrJP8XgPlQCbt98Q8kNPXd4ffctfvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgQLjCEr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D80606A682
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 10:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgQLjCEr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 018D31F000D9;
	Sat, 19 Dec 2026 10:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797675781;
	bh=jPY6zyj1y+5PB1+ubWAfv8EEa+qChpqakC5hvHvu+IU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mgQLjCEreZQbsbIyKuMdwQ9NK132f3MadD9n1qM1kMQ+B0eIMuV9k6ebY2nlRqGgb
	 8r2K7G9FXc1mHLyV9QPw4y22au5dZGdFVaAl9n0nKVoiX77I4bL8JfYR9PcB4F+YVt
	 75w04VeC2Zh/+r/Me6e4+/O8W6mbUM/KrR2JSslL4h3zOC4+USVAULnh7FNv12mh2z
	 L37vwtwcTxlX3703XQyGmSwnx+kmJMXCwGG71eqaoRlaFxMfxH0UNd5iwxkG+6oHc+
	 9CYWw7v5RVPWEuNv6qs3OrpbteRqqNnpiEhDbeCpSxKzd9wsEdzK/y/pP74yYwsO1x
	 KWxmh+jRiYB7w==
Message-ID: <sashiko-outbox-279331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 0/3] net: keep the TCP fixed-ID flags on the
 header they describe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218102241.3268842-1-julius@bairaktaris.de>
References: <20261218102241.3268842-1-julius@bairaktaris.de>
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
Date: Sat, 19 Dec 2026 10:23:00 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("xfrm: make the head private before the output path w..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 2 ("net: keep the TCP fixed-ID flags on the header they..."): 3
  potential issues (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218102241.3268=
842-1-julius@bairaktaris.de
