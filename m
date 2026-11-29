Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954345;
	b=kbewCYRT9E7wfF45MM+FXLQCjIaEHLR9hOt4WDGUD7iFduCCs9wCV2pS8ofml4+7TSZ9
	 GQs9mfcrBcgi5L/CvjGMXtgqbcOA0JYShZopdCTu864AXoxpRFdoj2diZL7gAJbHNJulV
	 SuZkI4ENEd6Knx8kF9Azbw+u6EARZ2x9I7IAdOYMRrw/VFeGbWxhXh3tATmQsPBnGWKAZ
	 m5AF8u1MYl1N3yIbp1hJSiutG2WiM6G6kLbpwHjBawyXavvz4q45csjJNyQ/DyY2NRmSf
	 BF0dFKCbY/IZ/4+r0qpPZU28QBTWncxk19Ckjoph2kCk6yVyycYZ1wS5XDiHipYP3Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+OUvApSZhYxe5fdqkUNitVLOWLvRRWit+ZWVF18Idsc=;
	b=EYCwI0aYU4XPrcsl8XMuHbyk+QusHYxUi946hxlENlW4mtk08g9SfbHivNL0Mjoop2E6
	 OYmX3UBY1Pj1AIv+YE65sSdfa58VW5WuOvVzUX9z5GH5NtVlyi75WOgUmJJslF2tJAm+3
	 SpCWFAyONJeo6/lnI7vDyRTLky+/W6adI25bDeX2jEcTjAaycjnA8f1dlKnsO5tKYm6ye
	 eRzmoRsjO6dVoF7uipYscBNe9R2vhHP2frcETtYCGcB6IzvKpMrHh8gpkxorxBgShJOOS
	 qUFOwpUqu9bZIkoSwzedOGVItoRKBVdx0DCDZS4yYEE2yDFSKrWajgEGkuvRKZTsHwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsI3fS4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 709DC606A31C
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 12:12:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsI3fS4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038FA1F00896;
	Sun, 29 Nov 2026 12:12:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795954345;
	bh=+OUvApSZhYxe5fdqkUNitVLOWLvRRWit+ZWVF18Idsc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RsI3fS4HUH4b0OfokDnGY96hQCGyHFzLQBHYFYYf0B6vLGaNRCKvS7AA85PYo58iL
	 JxQcjLHD1JNPNNeA/IJP+P9NO1YDli9ohfnMd39Ehp48dtk7h1g9nkvkbiz5eMke7O
	 LmdHY2i6XVvZlY8EyMy5EAB7UC3bCzi3AnLhTJsS3LvNPOwoQ2+ENX65ZzElcOrZ0H
	 Jq+o9b/KyGPq2RNTzmc1wXTIQdBar655Xa0R26L1iIgf4uegCsw4qi3rXMtJ5gTOjp
	 sF0IZ6IsL0WiJNfApQcg9WGPWvxbuA9F5vWwGV6CjUwqs/ZdqN/iLYkc7Jx8gqiuSo
	 acvckxkz9tJew==
Message-ID: <sashiko-outbox-239578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V5 0/7] net/mlx5e: Prepare for PSP
 decapsulation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261129120331.1910180-1-tariqt@nvidia.com>
References: <20261129120331.1910180-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 12:12:24 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 7-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129120331.1910=
180-1-tariqt@nvidia.com
