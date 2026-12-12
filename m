Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057926;
	b=fwDaOcyYtSVTz4kZn16zF4YLsvSq5LOYiPLFHvxD1kGsCEsZUGgd0Z4hxPRgDUS/lONb
	 ZsDLuSniq5KKUZTO8eIBgQ5Rwa33KMPR7V7ewHxafrQSn7GRG+caC4BBV2CSCiC/YBiAY
	 Z8h8FXQOp8kVgR9VokTamcl1icOrJS6iTDhPyRObYECECP1Z0HWjHZwdI1hE4B0i9y2O6
	 IGvrjwGgKVGmMNZucv5xy/0bgsnoyGydXQkVk8EdxZX5Cv/jtlgK4V96CzyMF6VGj9S/H
	 Ky9TXFvDtaOKN2/57K8tIARyayrtCy+ke4+t6CCwV3Bgnma7Xv32Rfu3GZaV/2qLU2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ypTWY+3cFnb4vqTmWow0h0hNwIOq8UeuEYW+o2x4+8c=;
	b=z3zrkKEQizYapItZ93q0uE29b4/YGK2+AZIdd1ljtmwCRkuVif/w8hH74k9V/jc1ffM5
	 oe0q06IziIowsPh3A9BKxmGA31JDGcDcplZXthToYBsWHPyXH5BcxFeuZWmha95NJXHYT
	 /MW2Ni9HIw2f7Qzb1bMH9/wJ62eqs3EnB+pBzxP9nZKyilq9jHRTtuXjzvZI+/D2zNp1f
	 qokeumVPN43MJKufhzuGEl27F1W82iXTvLcPOtobTZk0k4v9lQaM0esFNbt+gABn9RUi8
	 VhNTX+Vx+0QRmmSiFkqelTybjSfJZbsuluC0ziEgNnOGDrzOm/yEEc9j3nryw7ZKhUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4j4Cdj4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297E8606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 06:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y4j4Cdj4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921631F00936;
	Sat, 12 Dec 2026 06:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057925;
	bh=ypTWY+3cFnb4vqTmWow0h0hNwIOq8UeuEYW+o2x4+8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y4j4Cdj4GXxxv5yMeSOkEj2DW93NcIo4r4UMwXbAHXtVC7R66vAyqAjROCzS8NzUT
	 5I4jza2ftyu3Lzvigob3GYn9k1WyVnr5ekJleBnvxcd5pb6PZReZRJ3p4T1jm5V4AU
	 4/a6PHphjeEWEbjPcudwciI6cghsbVvcFsJDw3iQfx3TM+XNplbD8QRxRQQPlEvdUa
	 x/V8QyiOxx7lhfHcYTPiqM5mP7oYj5CXeM0aF9+WPD32XwhR5t3irra9XBHX4QsERy
	 ffnBWNg/skiAiPfXSCYLj1f/qoSRoO2ouNXoz/FGk0QxFpJWqRytYC6CJb+W0WNK2H
	 n30sIifY7y5bQ==
Message-ID: <sashiko-outbox-265132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dickson Wu" <dickson.wu@certik.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com>
References: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com>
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
Date: Sat, 12 Dec 2026 06:45:25 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("xprtrdma: Fix ep kref imbalance on ADDR_CHANGE"): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-rdma-bond-=
61-v1-0-8ef750bfa8b9@certik.com
