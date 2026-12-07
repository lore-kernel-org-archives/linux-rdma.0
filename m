Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663730;
	b=BAR3RBdxDTWDgNHXa+HFzD6FrTu4d25+XxjV93raEtiJ8lxl7s5hniz2wrU2QugtvDEZ
	 +YRkMMKbDONVSBrplKZi/JvaM88gLJH5PRxAKt2rGIPwHzEDsQDwzOs7LBbCg0aR2rJv2
	 xAFHKu0vWNmA2CMl4n0UoAG1nD+9roV4gysgCr+56vqIjnS2SnhmLxMZkhzO758Xxy4MH
	 htUdzLpDKkMQmH/PQIH+fyScg1u0yfckcElrWN9iBB9KMa3LHf6TNN8xbG3EXSVWtLjyi
	 2G5WZt+koxddAGcvNjGeAUur2ID+H5utqC1Xy/NwKC9kzCIWGTx0yrO4qDQimftY9wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CcdOwpGexakgR05COvBH3s0ZO46+bQVHwV1Js9RTttc=;
	b=adBHdMBfKvBSM9rihEoNZ/+fc/z7ZOehAhz5jIjSUoqEpxSPE+ThEHmtR1g7bgBrm9Jo
	 FcWn/1WcjISz4bHjqt75ydmYbbAmSegw71vyb3aGHHZc163jNoBlKtyjB5HEXE+5QG14Y
	 RVTFZN2G1nHNDWu1+r0mPIfauqeipMWCEEhw9wtaAcjRZX25DC5RWB0hSJm9MC+cYr0cl
	 llrfivXfx7ZcKG34NqJTiXEymxcGTLEIUYCCiWKUkuUbO8z5BOj13r2vS4I+HDUyX7Vb6
	 spEz4ESIjccS+280EctFgwnRRbM2w4hhF/R3HeBzm7uhAouIGKjrAJFOVgjOn7yfAaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwpbbdIC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7214C606A336
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 17:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LwpbbdIC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20BAD1F0093B;
	Mon,  7 Dec 2026 17:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663730;
	bh=CcdOwpGexakgR05COvBH3s0ZO46+bQVHwV1Js9RTttc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LwpbbdICJwn/6ny6XaMOBA5qwd5D9rnOfdFfEOVepZel8fJBKwUdhKzxUh4/tnWOr
	 D/Lx14oZDwjIhTJ0A8CqsXVtVyLGLEuy808B5W+qT5i+3wptA/ePfqskAzjM18Qf98
	 +1Be68pom0Fl5ajo71kKwlGWVzJM23HDeDqATYsL9QS5J/nPc6iRCaHeIQ6MFFU1cj
	 0nW5ZetJnbW0qs6lr21HVbnFWEzqQvjxz0jnF6CzPwgaIId/4oo0DA1gRf7icBzdYj
	 ZQFi+o0cKYuW1yhiy4km/oQs5AcW3WUZYYNFmFhnqDUDHu0AIjnWU5NelKwf5QqVy9
	 io9vVGMM0Ae8A==
Message-ID: <sashiko-outbox-254571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 0/3] net: keep the TCP fixed-ID flags on the
 header they describe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261206165742.2696132-1-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:15:29 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("xfrm: unclone the header before the offload path set..."): 1
  potential issue (1 Low)
- Patch 3 ("selftests: net: check TCP IP IDs across tunnels afte..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206165742.2696=
132-1-julius@bairaktaris.de
