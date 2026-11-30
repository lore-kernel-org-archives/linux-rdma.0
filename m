Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032285;
	b=ULS/ogKVmW9isofyAlovbtWoD5fziYQkcmRjkz7AToZLVVWxgZpNLA17w2xNcIrejinJ
	 001Ud0NuoDxwLPAhCUVSqGW7NPJmQQoGECYGXX4K8BnQmshNDxg6WwWFwj8uTVXS0k9ZV
	 4hnriWIHeji1kXondNSjnqDfgxDHE4WxwCpH4qrtx8+x6vEosvD3UonGvdyixkL0/xVJ+
	 Lil9xir6KU1eym30cizcQZQMkaXgyJ7AUsLui2rm+HKJ5rRXnUJBGtDKE9J7driX/WaRL
	 D6oZl7YHipw/+sBjdEdX/H8foIJ5wG/KoX/ijBvGKOx1ifb4g2BkjBHUYfu/2VRKZzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FyCiBWVC8ZHemOyl7q0JkkN+8i5M6qbUyr9zLnxLnXU=;
	b=k+Veu3wz42kumw3Rk0jtwRdiD6XOZRMCLEGWgbny2hBRdEQouXjNYf2yJfVKuRju6IBr
	 ZjlpseOGB0kOLJ3IxTgXJ7VPog2IR9whFRqw6GRj6M7bjL5oY+RKYi5n8y7Y85dEr4QYI
	 r5jKVDvQc+6WoXbDy0GYUgNhE9CbAyM723J4aZxPklf1ftaNWDfGdUBENdsU8x0Ax6mWT
	 nIOEKvhmBvbRS2PZb+7finn5zwpVQ5toh2nmt/HNsJ3462Tils1wXPn7Z5K1OzjpK9DhI
	 vdqcgtDUV4Pu4J9SeC+dy9mGv+K/5z8pGlWsosSLyeXuKlty8qtEw8ZnkHX9LbuI9nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dh2NqPMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269DA606A33E
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 09:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dh2NqPMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33C8C1F00898;
	Mon, 30 Nov 2026 09:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796032284;
	bh=FyCiBWVC8ZHemOyl7q0JkkN+8i5M6qbUyr9zLnxLnXU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dh2NqPMQRPhSe/Ku5xP4GpY6ccAaEYXv/BY/fRFxpyiEzzmJLX1FOv8QEUkUMPt0Z
	 rMVEHvYY+BWd5uAVxaUrKM5V8CBMIJsSvC/AkrX03iKEHqG8Gkv0B0R54dTSmzWlnw
	 6KqrvM7WMhwROSiNiunZrb7ieFwukSCBQS+xVxZxJIHfkrEJPaeF7hB1dEXpgysrX8
	 e/9avPOcJWDTldG1EBGzRYI72p0r+yRcSsa/Oxa9rDSHrPJD5WC6UkFFpaaziMwIeH
	 zokMnQxWkgI+fRXyJOKPIK3gCt4Zc5g2e4v60vhY1+0wXULoumcumJhbR2YTEIl8Zf
	 lr0FSuM3ulafQ==
Message-ID: <sashiko-outbox-240814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next v2 0/4] RDMA/bnxt_re: CQ and QP updates for app
 allocated queues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Selvin Xavier" <selvin.xavier@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261130145344.322857-1-selvin.xavier@broadcom.com>
References: <20261130145344.322857-1-selvin.xavier@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 09:51:23 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1-3: no issues found.
- Patch 4 ("RDMA/bnxt_re: Allow user library to request STATIC W..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130145344.3228=
57-1-selvin.xavier@broadcom.com
