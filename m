Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651121;
	b=F9tXnjaMJLXn7sASlVhtarLvwucbEu93LRZTFRXblwIuYoEKFF6oykRd3KphBMyr181u
	 vR9AMUSxEtjiYYaYhnyi+GytjJM5CkNvmSgSgZewHXkz23G3VGODURUInFCwshDM3UQH0
	 h7u9sWprqBqIUN0/8Mx/Sasl5BLnMT7WREQsr/I7zlPtJh/QHC0bH1WVGg2+NaAOqgoIR
	 y1LvlPOktj5TAAKBFKBFtczkSPmsdxcxSqmOBZ6eGFhfKtNcoGOe7AIxEY5pk/2A5+ymp
	 dh+GLhOSL0bdXxyHE6Jo7iRyy6nJhvBmiRzL3Y68d2GzrzY352VDqYd7gObMS9oGNBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vUCwipe/wYmBB0z/st5OboalIhOoQ2KukhTrNA+WN40=;
	b=KmBdrHahtSgKhAvmDeCMk8LwPqm0b+y7XjyIbj6337DhJyaYARQAi0dn94z2n07hNPIB
	 ZDshFFNYBziW/W05QWbPQIcf245Reve42/DkonQrXzJzUasx7PDdLFjd+R7UywFptyqjM
	 fosjItgrUQrkZupycbZ84827AzEUGNpPi4i7OnV6HQW0LsQMlEfmuOXBarELb+S+4Q01Z
	 jwMwwBGcNxPz8V7Sr6xnItDgob+yXBiBoSizVrO8lEE5nG4henAQZ55rG84a031z5E9OR
	 wYUTSDMNk9+t0yDGKcDlzl0UVnYx/U/y26Eln3Iu9jMQkdu5wN7euLid3nM1O//hl0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nizH64MW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00614606A31F
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 13:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nizH64MW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFEDF1F00A07;
	Mon,  7 Dec 2026 13:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651120;
	bh=vUCwipe/wYmBB0z/st5OboalIhOoQ2KukhTrNA+WN40=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nizH64MWyShT8I83mrORh94GtLevB3jfDWLKJ4WEk0sw58ioeKi9oPo/vohkVQaCQ
	 oAmAh9s06+ZZhMcAgsCylZDRITA8ygXdGOJ5uoZvCdtsumGFShD+yAWdFCIuQhQZyQ
	 Enx7FtDf1q6pbYibdVDo7LaAuO7Ukr3Z1854jdzXcHxFXoOwqAEybwx7wokUNrKGt1
	 wUS3JHtaerNsa7z2qT12jUuvWowH6aUFfYObnrUKldUUO02fD7N7pR1kUxbrcYVt/4
	 8ZUrQFQcc2kMJdSJW+L9/9HlMCiYIG8ArZuUN99BhqhlQx0KmAfc708DG7U4G/MYSz
	 ReBIZNFEEUkQw==
Message-ID: <sashiko-outbox-254166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next] RDMA/efa: Report 300Gbps link speed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tom Sela" <tomsela@amazon.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261207133616.12416-1-tomsela@amazon.com>
References: <20261207133616.12416-1-tomsela@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:45:19 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> Add a 12X EDR (12x25Gbps) mapping for 300Gbps links
>=20
> Reviewed-by: Michael Margolin <mrgolin@amazon.com>
> Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
> Signed-off-by: Tom Sela <tomsela@amazon.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207133616.1241=
6-1-tomsela@amazon.com?part=3D1
