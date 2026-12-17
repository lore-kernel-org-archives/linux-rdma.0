Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549043;
	b=db1t0AZGRr0XijxWZ2yS+eYEMUOC5ilSmZ7Fce16L+DoGKFp3Cd7Dx/SmzUwf5BtA/4e
	 thlqp4RA37F7qnLMuCDkO54Pmx6veWz0avc/9D2ANI7XPX5v0cUxaDBC7mtPgxaSfg4j8
	 ENUAtxMStZBsU1Hbw6a5fE4U6petcGL4pZGww12z++g1gLZ7Q+EsHyBvg7PkBXsqHHKK0
	 z1ntUdFSUugy6JMlIu4hPCOrTTSiDGPTkS8lPGrYhEfwF0QUUUbWS1+WTCl4oUHe034GC
	 /pm0DDgcq4n5cBChd4bScJYOfp6eV0NxTDZj2hjJmDx90vUt0uclf99nq04q7uHFiCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cl3MG50quNzqMZ2mSZIEoMQIuDoBlqcHcCHskWnGuN4=;
	b=PrZxAkBePc9Ew6t51e8FubxMxT/hT4NMir1BF400YDIXl6vOwhl6ZxK6Hv9k4mgyFEHc
	 HBrDu62NZNRSgtWxD760j2GthZSHidxSFNH0OeuiyRHBXg81/pQAJrPyy3KWqxX0QgHtW
	 a4RN9EGZv7SxFBYJ0K1hP1wC/KWxWoJdSbChTFcpNcdT4mjDjrJLdwP1bWk4uUNhGECzD
	 ZsLT5y5n+SB/tQp8rt0lNOnUEeTcRc5z9PondG90YNcQdmgoD+YKPM2pvT8Qo+apXZsUR
	 /QDCTRrE/X8ZdYadsFCE7cgg0qiR2Ukvv1Z+KMznPX1Q+3GhnDfv09qrUNb9AucRdPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdS4sa6W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93E2606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 23:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdS4sa6W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 744C41F000D9;
	Thu, 17 Dec 2026 23:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549043;
	bh=cl3MG50quNzqMZ2mSZIEoMQIuDoBlqcHcCHskWnGuN4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gdS4sa6W7NJZpelzGwT3ojOIbqWuVFZB3IeGXVgbCfS1NMeCbvE3E/wNbC/JMQTqG
	 lLL34S27iUGIhAOsZpjALrRLOhdcC6r4Os9yrC0p6izZfLaDykBoe+H8EOb19fiDrm
	 qAKjXJHTgrez0nD3b8FEbJPViYNCktEM0YGQHXFkhpdT9ypymcSGxL9qR6tNBTmzGD
	 TNuQ7mfvHNiY8WA+eL5RaXLkce6QGwiS7257EUwRD2eYbnND/ZSmp1jCFBJwbzFcBA
	 gn3zNAOk3tLPtW2bAd5ky1pKCfvytF2CLKiaBF14McN+i8qd3takUIFTSsviFKlVj7
	 vUVAKC4Jc0Dtw==
Message-ID: <sashiko-outbox-276364@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] RDMA/irdma: Skip hardware teardown when PCI
 function is unreachable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217225428.2470806-1-rathodpriyank@google.com>
References: <20261217225428.2470806-1-rathodpriyank@google.com>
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
Date: Thu, 17 Dec 2026 23:10:43 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217225428.2470=
806-1-rathodpriyank@google.com
